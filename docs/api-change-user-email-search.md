# API Change Request: Search Users by Email (Not ID)

**Feature:** Admin portal search for users, ventors, and listeners must filter by **email address**, not user UUID.  
**Requested by:** Admin portal (`venting_portal`) — all three tabs now send an `email` query parameter.  
**Target project:** Venting API / backend service.

---

## Summary

| Endpoint | Change |
|----------|--------|
| `GET /v1/admin/users` (A12) | Accept `email` query param; search `users.email` only |
| `GET /v1/admin/ventors` (A19) | Accept `email` query param; search `users.email` only |
| `GET /v1/admin/listeners` (A21) | Accept `email` query param; search `users.email` only |

**Portal no longer sends `q` for user directory search** — it sends `email` explicitly.

---

## Query parameter

| Param | Type | Required | Behavior |
|-------|------|----------|----------|
| `email` | string | no | Case-insensitive partial match on `users.email` |

**Examples:**

```http
GET /v1/admin/users?email=sara@example.com&page=1&page_size=20
GET /v1/admin/ventors?email=ventor@&page=1
GET /v1/admin/listeners?email=listener@example&profile_status=approved
```

**SQL pattern (illustrative):**

```sql
WHERE users.email ILIKE '%' || $email || '%'
```

---

## Per endpoint

### `GET /v1/admin/users` (A12)

Existing filters unchanged: `role`, `is_active`, `page`, `page_size`.

Add / document:

| Param | Notes |
|-------|-------|
| `email` | Filter by email substring |

Do **not** match on `users.id`, nickname, or name when `email` is provided.

**Deprecation:** If `q` was previously supported for generic search, either remove ID matching or treat `q` as alias for `email` only.

---

### `GET /v1/admin/ventors` (A19)

| Param | Notes |
|-------|-------|
| `email` | Join `ventor_profiles` → `users`; filter `users.email ILIKE …` |

Do **not** search by ventor nickname or UUID when using this param.

---

### `GET /v1/admin/listeners` (A21)

| Param | Notes |
|-------|-------|
| `email` | Join `listener_profiles` → `users`; filter `users.email ILIKE …` |
| `profile_status` | Existing filter — combinable with `email` |

Do **not** search by listener name or UUID when using this param.

---

## Admin portal integration (already implemented)

| Tab | Search field | API call |
|-----|--------------|----------|
| Users | Search by email | `GET /v1/admin/users?email=…` |
| Ventors | Search by email | `GET /v1/admin/ventors?email=…` |
| Listeners | Search by email | `GET /v1/admin/listeners?email=…` |

Search runs when the user clicks **Search** or presses Enter (not on every keystroke).

---

## Testing checklist

- [ ] Partial email returns matching users (`sara` matches `sara@example.com`)
- [ ] Search is case-insensitive
- [ ] UUID pasted into search returns no results (unless it happens to match email text)
- [ ] Ventor tab does not match nickname when searching by email
- [ ] Listener tab combines `email` + `profile_status` correctly
- [ ] Empty `email` param returns unfiltered paginated list

---

*Generated for handoff from `venting_portal` — email search feature.*
