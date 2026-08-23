# API Change Request: Catalog Category Images

**Feature:** Every catalog category (languages, comfort areas, life experiences, boundaries) must have an image. Admins upload PNG, JPG, or JPEG files from the portal.  
**Requested by:** Admin portal (`venting_portal`) — portal UI is ready and sends multipart uploads.  
**Target project:** Venting API / backend service (shared PostgreSQL + object storage).

---

## Summary

Add a required `image_url` to all four lookup catalog tables and accept image file uploads on admin catalog upsert endpoints. The mobile app should receive `image_url` when loading catalogs for listener registration and profile editing.

| Layer | Change |
|-------|--------|
| Database | Add `image_url` column to 4 lookup tables |
| Object storage | Store uploaded images; return public/signed URL |
| Admin API | Multipart `PUT` upsert with `image` file field |
| Mobile API | Include `image_url` in catalog payloads consumed by the app |

**Affected catalog types**

| DB table | Admin list path | Admin upsert path |
|----------|-----------------|-------------------|
| `languages` | `GET /v1/admin/catalog/languages` | `PUT /v1/admin/catalog/languages/{id}` |
| `comfort_areas` | `GET /v1/admin/catalog/comfort-areas` | `PUT /v1/admin/catalog/comfort-areas/{id}` |
| `life_experiences` | `GET /v1/admin/catalog/life-experiences` | `PUT /v1/admin/catalog/life-experiences/{id}` |
| `boundaries` | `GET /v1/admin/catalog/boundaries` | `PUT /v1/admin/catalog/boundaries/{id}` |

---

## 1. Database migration

Add to **each** of the four lookup tables:

```sql
ALTER TABLE languages       ADD COLUMN image_url TEXT NULL;
ALTER TABLE comfort_areas   ADD COLUMN image_url TEXT NULL;
ALTER TABLE life_experiences ADD COLUMN image_url TEXT NULL;
ALTER TABLE boundaries      ADD COLUMN image_url TEXT NULL;
```

**Backfill / rollout**

1. Deploy column as nullable first.
2. Backfill existing seed rows with placeholder images or require admins to upload via portal.
3. After backfill, enforce `NOT NULL` (or reject upsert without image on create).

```sql
-- After backfill:
ALTER TABLE languages       ALTER COLUMN image_url SET NOT NULL;
ALTER TABLE comfort_areas   ALTER COLUMN image_url SET NOT NULL;
ALTER TABLE life_experiences ALTER COLUMN image_url SET NOT NULL;
ALTER TABLE boundaries      ALTER COLUMN image_url SET NOT NULL;
```

---

## 2. Object storage

Follow the same pattern used for ventor avatars / listener ID documents:

- Upload file to S3/GCS (or equivalent)
- Persist HTTPS URL in `image_url`
- Suggested key pattern: `catalog/{type}/{id}/{uuid}.{ext}`  
  Example: `catalog/comfort_areas/anxiety_stress/a1b2c3d4.png`

**Allowed MIME types / extensions**

| Extension | MIME type |
|-----------|-----------|
| `.png` | `image/png` |
| `.jpg` | `image/jpeg` |
| `.jpeg` | `image/jpeg` |

Reject all other types with `400 validation_error`.

**Recommended limits**

| Rule | Value |
|------|-------|
| Max file size | 2 MB |
| Min dimensions | 64×64 px (optional) |
| Max dimensions | 512×512 px (optional, resize server-side) |

---

## 3. Admin API changes

Permission unchanged: `catalogs:write` for upsert; read uses existing catalog read access.

### 3.1 `GET /v1/admin/catalog/{type}`

Add to each list item:

| Field | Type | Required | Notes |
|-------|------|----------|-------|
| `image_url` | `string` | yes* | HTTPS URL to the category image |

\* Nullable only during migration; required once rollout is complete.

**Example item**

```json
{
  "id": "anxiety_stress",
  "name_en": "Anxiety & stress",
  "name_ar": "القلق والتوتر",
  "topic_group": "mental",
  "is_active": true,
  "image_url": "https://cdn.venting.app/catalog/comfort_areas/anxiety_stress/abc123.png"
}
```

---

### 3.2 `PUT /v1/admin/catalog/{type}/{id}`

Support **both** JSON-only (metadata update, keep existing image) and **multipart** (metadata + new image).

#### JSON-only (no image change)

```http
PUT /v1/admin/catalog/comfort-areas/anxiety_stress
Content-Type: application/json

{
  "name_en": "Anxiety & stress",
  "name_ar": "القلق والتوتر",
  "topic_group": "mental",
  "is_active": true
}
```

Existing `image_url` is preserved.

#### Multipart (upload or replace image)

```http
PUT /v1/admin/catalog/comfort-areas/anxiety_stress
Content-Type: multipart/form-data

name_en: Anxiety & stress
name_ar: القلق والتوتر
topic_group: mental
is_active: true
image: (binary file — PNG, JPG, or JPEG)
```

**Portal behavior today**

- **Create:** always sends multipart with `image` (image is required in UI).
- **Edit without new file:** sends JSON-only; backend keeps current `image_url`.
- **Edit with new file:** sends multipart with `image`.

**Validation**

| Case | HTTP | Error code |
|------|------|------------|
| Create without `image` | `400` | `image_required` |
| Unsupported file type | `400` | `invalid_image_type` |
| File too large | `400` | `file_too_large` |
| Invalid id slug | `400` | `validation_error` |

**Response:** return the full updated catalog item including `image_url`.

---

## 4. Mobile / public API changes

Wherever the mobile app loads catalog lookups (listener registration steps, profile edit pickers, ventor interest selection), include `image_url` on each item.

If catalogs are embedded in a bootstrap/config endpoint, add the field there too.

**Example comfort area in mobile payload**

```json
{
  "id": "anxiety_stress",
  "name_en": "Anxiety & stress",
  "name_ar": "القلق والتوتر",
  "topic_group": "mental",
  "image_url": "https://cdn.venting.app/catalog/comfort_areas/anxiety_stress/abc123.png"
}
```

**Mobile UI:** display the image alongside the label in category pickers. Hide or grey out items where `is_active = false` (existing behavior).

---

## 5. Business rules

| Scenario | Expected behavior |
|----------|-------------------|
| New catalog item | Must include an image on first save |
| Edit metadata only | `image_url` unchanged |
| Replace image | New upload overwrites storage object; `image_url` updated |
| Inactive item | Keeps `image_url`; hidden from mobile picks |
| Delete image | Not supported — image is always required |
| Languages | Same rules (flag/icon image per language) |

---

## 6. Admin portal integration (already implemented)

The Flutter admin portal now:

- Requires an image when creating a catalog item
- Requires an image on edit if the item has no existing `image_url` (legacy rows)
- File picker restricted to **PNG, JPG, JPEG**
- Shows image preview in create/edit dialog
- Shows thumbnail column in catalogs table; warning icon when `image_url` is missing
- Sends multipart `PUT` when a new image is selected; JSON-only when editing text without changing the image

**Portal will work fully once the backend accepts multipart uploads and returns `image_url`.** Until then, saves may fail or images will not persist.

---

## 7. Testing checklist

- [ ] Migration adds `image_url` to all four tables
- [ ] Multipart PUT stores PNG/JPG/JPEG and returns URL
- [ ] JSON-only PUT updates names without clearing `image_url`
- [ ] Create without image returns `400 image_required`
- [ ] Invalid file type returns `400 invalid_image_type`
- [ ] GET list returns `image_url` for every item
- [ ] Mobile catalog endpoints include `image_url`
- [ ] CDN URLs are publicly readable (or signed URLs work in mobile WebView/Image widgets)

---

## 8. Related docs to update (backend repo)

- `languages`, `comfort_areas`, `life_experiences`, `boundaries` table definitions
- Admin endpoints A48–A52
- Mobile catalog/bootstrap endpoints used during listener registration
- OpenAPI / Postman collection if maintained

---

*Generated for handoff from `venting_portal` — catalog category images feature.*
