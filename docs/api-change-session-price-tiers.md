# API Change Request: Session Price Tier Management

**Feature:** Admin portal can add, edit, and delete listener session price tiers with delete protection when listeners are assigned.  
**Requested by:** Admin portal (`venting_portal`) — Config → Session prices tab.  
**Target project:** Venting API / backend service.

---

## Summary

| Endpoint | Change |
|----------|--------|
| `GET /v1/admin/earnings/tiers` (A47) | Include `listener_count` per tier |
| `PUT /v1/admin/config/earnings-tiers` (A75) | Reject delete of tiers with assigned listeners |

Session price tiers map to `listener_profiles.current_tier` and drive cached `rate_per_minute` used when ventors book sessions.

---

## Tier shape

Each tier entry (key = tier id slug, e.g. `starter`):

| Field | Type | Notes |
|-------|------|-------|
| `rate_per_minute` | number | Required — session price rate |
| `label` | string | Optional display label for admin UI |
| `listener_count` | integer | **Read-only** — listeners with `current_tier = id` |

**Example GET response:**

```json
{
  "tiers": {
    "starter": {
      "rate_per_minute": 0.50,
      "label": "Starter",
      "listener_count": 128
    },
    "rising": {
      "rate_per_minute": 0.75,
      "label": "Rising",
      "listener_count": 42
    }
  }
}
```

`listener_count` must **not** be persisted from PUT body — compute on read.

---

## `GET /v1/admin/earnings/tiers` (A47)

Portal now loads tiers from this endpoint (not raw config KV).

Add per-tier:

```sql
SELECT current_tier, COUNT(*)
FROM listener_profiles
GROUP BY current_tier;
```

Merge counts into each tier object as `listener_count` (default `0`).

---

## `PUT /v1/admin/config/earnings-tiers` (A75)

Portal sends the full tier map after add/edit/delete:

```json
{
  "starter": { "rate_per_minute": 0.55, "label": "Starter" },
  "rising": { "rate_per_minute": 0.80, "label": "Rising" }
}
```

### Delete protection (required)

When a tier id present in the stored config is **missing** from the PUT body (delete):

1. Count listeners with `listener_profiles.current_tier = <tier_id>`
2. If count > 0 → **409 Conflict**

```json
{
  "error": {
    "code": "tier_has_listeners",
    "message": "Cannot delete tier \"starter\": 128 listeners are assigned."
  }
}
```

Portal shows this message in a snackbar (also blocks client-side when `listener_count > 0`).

### After successful update

- Persist to `app_config_kv` key `earnings_tiers`
- Optionally refresh cached `listener_profiles.rate_per_minute` for listeners on each tier

---

## Admin portal integration (already implemented)

| Action | UI | API |
|--------|-----|-----|
| List tiers | Config → Session prices table | `GET /v1/admin/earnings/tiers` |
| Add tier | Add tier dialog | `PUT /v1/admin/config/earnings-tiers` |
| Edit rate/label | Edit dialog | `PUT /v1/admin/config/earnings-tiers` |
| Delete tier | Delete with confirm | `PUT` with tier removed; blocked if `listener_count > 0` |

---

## Testing checklist

- [ ] GET returns all tiers with accurate `listener_count`
- [ ] PUT updates `rate_per_minute` and optional `label`
- [ ] PUT removing a tier with assigned listeners returns 409
- [ ] PUT removing an unused tier succeeds
- [ ] New custom tier ids (not in enum) are accepted
- [ ] Mobile booking uses updated rates after tier change

---

*Generated for handoff from `venting_portal` — session price tier management.*
