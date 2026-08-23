# API Change Request: Reward Offer Expiration

**Feature:** Reward offers should support an optional expiration date.  
**Requested by:** Admin portal (`venting_portal`) — portal UI is ready and sends `expires_at`.  
**Target project:** Venting API / backend service (shared PostgreSQL).

---

## Summary

Add an optional `expires_at` timestamp to `reward_offers`. After this time, an offer must not be redeemable in the mobile app. The admin portal must be able to set, update, and clear the expiration when managing offers.

| Layer | Change |
|-------|--------|
| Database | New nullable column on `reward_offers` |
| Admin API | Include `expires_at` on list/create/update |
| Mobile API | Include `expires_at` on offers; block redeem when expired |
| Business logic | Filter or mark expired offers; handle active redemptions |

---

## 1. Database migration

**Table:** `reward_offers`

```sql
ALTER TABLE reward_offers
  ADD COLUMN expires_at TIMESTAMPTZ NULL;

COMMENT ON COLUMN reward_offers.expires_at IS
  'When set, offer cannot be redeemed after this instant (UTC). NULL = no expiration.';
```

**Notes:**
- No backfill required — existing rows stay `NULL` (never expire).
- No index needed unless you add scheduled jobs or list filters by expiration.

---

## 2. Admin API changes

Permission unchanged: `rewards:write` for mutations; read uses existing rewards read access.

### 2.1 `GET /v1/admin/reward-offers`

Add to each item in the paginated response:

| Field | Type | Required | Notes |
|-------|------|----------|-------|
| `expires_at` | `string` (ISO 8601 UTC) \| `null` | yes | End of offer validity |

**Example item:**

```json
{
  "id": "a1b2c3d4-e5f6-7890-abcd-ef1234567890",
  "code": "summer_20",
  "kind": "percent_off",
  "points_cost": 500,
  "percent_off": 20,
  "free_minutes": null,
  "min_tier": null,
  "max_tier": null,
  "is_welcome_gift": false,
  "is_active": true,
  "expires_at": "2026-12-31T23:59:59Z",
  "created_at": "2026-01-15T10:00:00Z"
}
```

**Optional (recommended):** query param `include_expired=true|false` (default `true`) so admins can hide expired catalog entries in list views.

---

### 2.2 `POST /v1/admin/reward-offers`

Accept optional body field:

| Field | Type | Required | Validation |
|-------|------|----------|------------|
| `expires_at` | `string` (ISO 8601) \| `null` | no | If present, must be a valid UTC timestamp. Recommend rejecting dates more than ~1 minute in the past on create (configurable). |

**Example body:**

```json
{
  "code": "summer_20",
  "kind": "percent_off",
  "points_cost": 500,
  "percent_off": 20,
  "is_welcome_gift": false,
  "is_active": true,
  "expires_at": "2026-12-31T23:59:59Z"
}
```

Omit or send `null` for no expiration.

---

### 2.3 `PATCH /v1/admin/reward-offers/{id}`

Support partial update:

| Field | Type | Behavior |
|-------|------|----------|
| `expires_at` | `string` \| `null` | Set or replace expiration |
| `expires_at: null` | — | Clear expiration (offer never expires) |

Portal sends `expires_at` as ISO 8601 UTC only when the admin sets or changes the date; sends explicit `null` when clearing an existing expiration.

**Validation:**
- Reject invalid datetime format → `400 validation_error`
- Optionally warn (not block) if new `expires_at` is in the past when extending a campaign

---

## 3. Mobile / ventor API changes

### 3.1 `GET /v1/ventors/me/rewards` (#63)

Add `expires_at` to each offer in the `offers` array:

```json
{
  "points": 1200,
  "completed_sessions": 8,
  "active_offer_id": null,
  "welcome_gift_claimed": true,
  "offers": [
    {
      "id": "...",
      "kind": "percent_off",
      "points_cost": 500,
      "percent_off": 20,
      "audience": { "min_tier": null, "max_tier": null },
      "is_welcome_gift": false,
      "expires_at": "2026-12-31T23:59:59Z"
    }
  ],
  "earn_rules": { "...": "..." }
}
```

**Server behavior (choose one and document for mobile team):**

| Option | Behavior |
|--------|----------|
| **A (recommended)** | Exclude expired offers from `offers` unless the ventor already holds that offer as `active_offer_id` |
| B | Include all offers but add `"is_expired": true` so the app can grey them out |

Compare `expires_at` against server UTC `now()`. Treat `expires_at IS NULL` as never expiring.

---

### 3.2 `POST /v1/ventors/me/rewards/redeem` (#64)

Before deducting points and creating a `reward_trade`:

1. Load offer by `offer_id`
2. Fail if `is_active = false`
3. Fail if `expires_at IS NOT NULL AND expires_at <= now()` 

**Suggested error:**

```json
{
  "error": {
    "code": "offer_expired",
    "message": "This reward offer has expired."
  }
}
```

HTTP status: `409 Conflict` or `422 Unprocessable Entity` (match existing validation error pattern).

---

### 3.3 `GET /v1/ventors/me/rewards/trades` (#65)

No schema change required. Historical trades remain valid even if the underlying offer has since expired.

---

### 3.4 Session booking `POST /v1/sessions` (#42)

When applying `reward_offer_id` at booking time, re-validate that the referenced offer is not expired (same rule as redeem). This covers ventors who redeemed before expiry but book a session after expiry.

---

## 4. Business rules

| Scenario | Expected behavior |
|----------|-------------------|
| `expires_at` is `NULL` | Offer behaves as today — no time limit |
| Offer expires while listed | Hidden from mobile catalog (option A) or marked expired (option B) |
| Ventor redeemed before expiry | `active_reward_offer_id` / `active_offer_id` stays valid until consumed on a session (existing behavior). **Clarify product intent:** should the *benefit* expire at `expires_at` even if already redeemed? |
| Welcome gift with expiration | Same rules; welcome gift flag does not bypass expiration |
| Admin deactivates vs expires | `is_active = false` = manual off; `expires_at <= now()` = time-based off. Both block redeem |
| Streak / home dashboard reward references | If `streak.reward_offer_id` points to an expired offer, return `null` or the next valid offer — align with product |

**Product decision needed:** After a ventor redeems an offer, does the *stored benefit* expire at `expires_at`, or only the ability to *newly redeem*? Document the chosen rule in API responses and mobile copy.

---

## 5. Admin portal integration (already implemented)

The Flutter admin portal now:

- Shows **Expires** column on the offers table (`Never` when null)
- Shows an **Expired** flag chip when `expires_at <= now()`
- Create/edit dialog with date picker (end of selected day, 23:59:59 local → sent as UTC ISO 8601)
- Sends `expires_at` on create and PATCH; sends `expires_at: null` when clearing

**Portal will work fully once the backend ships the changes above.** Until then, list/create/update may ignore or reject the new field.

---

## 6. Testing checklist

- [ ] Migration applies cleanly; existing offers have `expires_at = NULL`
- [ ] Admin create with `expires_at` persists and returns on GET
- [ ] Admin PATCH can set, change, and clear `expires_at`
- [ ] Mobile rewards list omits (or marks) expired offers
- [ ] Redeem returns `offer_expired` when past `expires_at`
- [ ] Redeem succeeds when `expires_at` is null or in the future
- [ ] Session booking rejects expired `reward_offer_id`
- [ ] Timezone: all comparisons use UTC; API always returns ISO 8601 with `Z` or offset

---

## 7. Related docs to update (backend repo)

- `reward_offers` table definition
- Admin endpoints A53–A55
- Mobile endpoints #63–#64
- OpenAPI / Postman collection if maintained

---

*Generated for handoff from `venting_portal` — reward expiration feature.*
