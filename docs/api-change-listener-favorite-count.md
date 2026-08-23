# API Change Request: Listener Favorite Count (Admin)

**Feature:** Show how many ventors have favorited each listener in the admin portal.  
**Requested by:** Admin portal (`venting_portal`) — UI is ready and reads `favorite_count`.  
**Target project:** Venting API / backend service (shared PostgreSQL).

---

## Summary

Ventors save listeners to `ventor_favorites`. The admin portal needs a **count of distinct ventors** who favorited each listener, shown on:

1. **Users → Listeners** table (`Favorites` column)
2. **User dossier** for listener role (`Ventor favorites` row in Listener extras)

| Layer | Change |
|-------|--------|
| Database | No schema change — count from `ventor_favorites` |
| Admin API | Add `favorite_count` to listener list + detail responses |

---

## 1. Database (existing)

**Table:** `ventor_favorites`

| Column | Type | Notes |
|--------|------|-------|
| `ventor_id` | UUID | FK → `ventor_profiles` |
| `listener_id` | UUID | FK → `listener_profiles` |
| `created_at` | TIMESTAMPTZ | |
| | | **PK (`ventor_id`, `listener_id`)** |

**Count query:**

```sql
SELECT COUNT(*)::INT AS favorite_count
FROM ventor_favorites
WHERE listener_id = $1;
```

Optional index (if not already covered by PK):

```sql
CREATE INDEX IF NOT EXISTS idx_ventor_favorites_listener_id
  ON ventor_favorites (listener_id);
```

No denormalized column required unless you want to cache counts for performance at scale.

---

## 2. Admin API changes

### 2.1 `GET /v1/admin/listeners` (A21)

Add to each list item:

| Field | Type | Required | Notes |
|-------|------|----------|-------|
| `favorite_count` | `integer` | yes | Number of ventors who saved this listener |

**Example item:**

```json
{
  "id": "a1b2c3d4-e5f6-7890-abcd-ef1234567890",
  "email": "listener@example.com",
  "full_name": "Sara Ahmed",
  "avatar_url": "https://cdn.venting.app/avatars/...",
  "is_active": true,
  "is_online": false,
  "is_verified": true,
  "profile_status": "approved",
  "rating": 4.8,
  "session_count": 142,
  "favorite_count": 37,
  "created_at": "2025-06-01T10:00:00Z"
}
```

**Implementation tip:** use a correlated subquery or `LEFT JOIN` + `GROUP BY` on list endpoint to avoid N+1.

---

### 2.2 `GET /v1/admin/listeners/{listenerId}` (A23)

Add the same field to the full listener detail response:

| Field | Type | Required | Notes |
|-------|------|----------|-------|
| `favorite_count` | `integer` | yes | Distinct ventors who favorited this listener |

The portal maps this endpoint to `ListenerDetail` and displays it in the user dossier under **Ventor favorites**.

**Suggested additional fields** (if not already returned — portal now expects these on detail):

| Field | Type |
|-------|------|
| `rating_count` | `integer` |
| `rate_per_minute` | `number` |

---

### 2.3 Optional: favorites breakdown endpoint

Not required for MVP. If ops needs to see *which* ventors favorited a listener:

```http
GET /v1/admin/listeners/{listenerId}/favorites?page=1&page_size=20
```

**Response:**

```json
{
  "items": [
    {
      "ventor_id": "...",
      "ventor_email": "ventor@example.com",
      "ventor_nickname": "Alex",
      "favorited_at": "2026-01-15T12:00:00Z"
    }
  ],
  "total": 37,
  "page": 1,
  "page_size": 20
}
```

---

## 3. Business rules

| Scenario | Expected behavior |
|----------|-------------------|
| Ventor adds favorite | `favorite_count` increases by 1 for that listener |
| Ventor removes favorite | Count decreases by 1 |
| Ventor deleted / banned | Row removed from `ventor_favorites` (FK cascade or cleanup job) — count reflects remaining rows |
| Listener deactivated | Count still visible in admin (historical metric) |
| Same ventor re-favorites | PK prevents duplicate; count unchanged |

**Definition:** `favorite_count` = number of **distinct ventors** who currently have this listener in their favorites list.

---

## 4. Admin portal integration (already implemented)

The Flutter admin portal now:

- Shows **Favorites** column on Users → Listeners tab
- Loads `GET /v1/admin/listeners/{id}` for listener dossiers
- Shows **Ventor favorites** in a new **Listener extras** card (e.g. "Favorited by 37 ventors")
- Defaults to `0` when the API omits the field (until backend ships)

---

## 5. Testing checklist

- [ ] Listener with 0 favorites returns `favorite_count: 0`
- [ ] After ventor favorites listener via mobile API, admin count increases
- [ ] After ventor unfavorites, admin count decreases
- [ ] List endpoint returns `favorite_count` for every item
- [ ] Detail endpoint returns same count as manual SQL count
- [ ] No N+1 query regression on paginated listener list

---

## 6. Related docs to update (backend repo)

- Admin endpoints A21, A23 in `admin-portal-cms.md`
- OpenAPI / Postman collection if maintained

---

*Generated for handoff from `venting_portal` — listener favorite count feature.*
