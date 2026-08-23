# API Change Request: Listener Rate & Reviews (Admin Edit)

**Feature:** Admin portal shows listener rate and ventor reviews, and allows staff to edit cached metrics and individual review text/stars.  
**Requested by:** Admin portal (`venting_portal`) — UI is ready.  
**Target project:** Venting API / backend service (shared PostgreSQL).

---

## Summary

| Layer | Change |
|-------|--------|
| Database | Uses existing `listener_profiles` + `session_ratings` — no migration |
| Admin API | New/extended endpoints for PATCH listener metrics, list ratings, PATCH rating |
| List API | Include `rate_per_minute`, `rating_count` on listener list |

---

## 1. Database (existing)

**`listener_profiles`** — cached discovery fields:

| Column | Type | Notes |
|--------|------|-------|
| `rate_per_minute` | NUMERIC(8,2) | Per-minute session rate |
| `rating_avg` | NUMERIC(3,2) | Cached average (portal sends `rating`) |
| `rating_count` | INT | Cached review count |

**`session_ratings`** — individual ventor reviews:

| Column | Type | Notes |
|--------|------|-------|
| `id` | UUID | PK |
| `session_id` | UUID | UQ FK |
| `ventor_id` | UUID | FK |
| `listener_id` | UUID | FK |
| `stars` | SMALLINT | 1–5 |
| `review` | TEXT | Optional review body |
| `created_at` | TIMESTAMPTZ | |

---

## 2. Admin API changes

### 2.1 `GET /v1/admin/listeners` (A21) — extend list item

Ensure list items include (portal now reads these):

| Field | Type | Notes |
|-------|------|-------|
| `rate_per_minute` | number | |
| `rating` | number | Maps to `rating_avg` |
| `rating_count` | integer | |

---

### 2.2 `PATCH /v1/admin/listeners/{listenerId}` — **NEW**

Update cached listener metrics (admin override).

**Permission:** `users:write`

**Body (partial):**

```json
{
  "rate_per_minute": 1.25,
  "rating": 4.8,
  "rating_count": 42
}
```

| Field | Validation |
|-------|------------|
| `rate_per_minute` | ≥ 0 |
| `rating` | 0 – 5 |
| `rating_count` | ≥ 0 integer |

**Response:** full listener detail (same shape as `GET /v1/admin/listeners/{id}`).

**Notes:**
- Write audit log entry (`listener.metrics_update`)
- Optionally recalculate `rating_breakdown` JSONB if you maintain it
- Does not modify individual `session_ratings` rows

---

### 2.3 `GET /v1/admin/listeners/{listenerId}/ratings` — **NEW**

Paginated ventor reviews for a listener.

**Permission:** `users:read`

**Query:** `page`, `page_size` (default 20)

**Response:**

```json
{
  "items": [
    {
      "id": "...",
      "session_id": "...",
      "ventor_id": "...",
      "listener_id": "...",
      "stars": 5,
      "review": "Very supportive listener.",
      "tip_amount": 5.0,
      "created_at": "2026-02-10T14:30:00Z"
    }
  ],
  "total": 42,
  "page": 1,
  "page_size": 20
}
```

Sort by `created_at DESC`.

**Alternative:** extend existing `GET /v1/admin/ratings` with `listener_id` query param instead of a nested route — portal uses the nested route above.

---

### 2.4 `PATCH /v1/admin/ratings/{ratingId}` — **NEW**

Edit an individual ventor review (moderation / correction).

**Permission:** `users:write` (or dedicated `ratings:write`)

**Body (partial):**

```json
{
  "stars": 4,
  "review": "Updated review text"
}
```

| Field | Validation |
|-------|------------|
| `stars` | 1 – 5 |
| `review` | string \| null (null clears text) |

**Response:** updated `SessionRating` object.

**Side effects (recommended):**
- Recompute `listener_profiles.rating_avg` and `rating_count` from `session_ratings`
- Write audit log (`rating.update`)

---

## 3. Admin portal integration (already implemented)

**Users → Listeners tab**
- **Rate** column (`$X.XX/min`)
- **Rating** column (`4.8 · 12 reviews`)

**User dossier (listener)**
- **Rate & reviews** card with:
  - Rate, average rating, review count
  - **Edit rate & rating** button → `PATCH /v1/admin/listeners/{id}`
  - List of ventor reviews with per-row **Edit** → `PATCH /v1/admin/ratings/{id}`

---

## 4. Testing checklist

- [ ] List listeners returns `rate_per_minute`, `rating`, `rating_count`
- [ ] PATCH listener metrics persists and returns updated detail
- [ ] GET listener ratings returns paginated reviews for that listener only
- [ ] PATCH rating updates stars/review text
- [ ] After PATCH rating, listener cached `rating_avg` / `rating_count` stay consistent
- [ ] Validation errors for out-of-range stars or negative rate
- [ ] Audit logs written for admin edits

---

## 5. Related docs to update

- Admin endpoints A21, A23, A39
- Add A27b `PATCH /v1/admin/listeners/{id}`, A27c ratings sub-resource, A39b `PATCH /v1/admin/ratings/{id}`

---

*Generated for handoff from `venting_portal` — listener rate & reviews edit feature.*
