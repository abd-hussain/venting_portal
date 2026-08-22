# Venting Admin Portal

Flutter **Web** CMS for internal staff — ops, support, finance, content, and super-admins. Manage the Venting mobile product: users, listener approvals, sessions, safety, payouts, catalogs, config, and analytics.

| | |
|---|---|
| **Client** | Flutter Web (desktop-first; tablet OK) |
| **Platform** | Web only (`chrome` / `web-server`) |
| **Backend** | Same API service as mobile — admin routes under `/v1/admin/*` |
| **Database** | Shared PostgreSQL (43 mobile tables + 12 admin tables) |
| **Auth** | Separate `admin_users` + admin JWT (never mobile ventor/listener tokens) |

---

## Documentation map

| Doc | What it covers |
|-----|----------------|
| [`docs/admin-portal-cms.md`](docs/admin-portal-cms.md) | **Primary CMS spec** — modules, admin APIs (~100), RBAC, screens, GA4, phases |
| [`docs/database-schema.md`](docs/database-schema.md) | Mobile **43** tables (PostgreSQL) |
| [`docs/api-endpoints.md`](docs/api-endpoints.md) | Mobile **73** REST contracts |
| [`docs/api-usage-guide.md`](docs/api-usage-guide.md) | Where the **mobile app** calls each API |

> Portal engineers live in **admin-portal-cms.md**. Mobile contracts are companions so you know what the app and DB already do — do **not** call `/v1/auth/*` mobile register from the portal.

---

## Architecture

```mermaid
flowchart LR
  subgraph clients
    Mobile[Venting Mobile]
    Portal[Flutter Web CMS]
  end
  subgraph api
    PublicAPI["/v1/* mobile"]
    AdminAPI["/v1/admin/*"]
  end
  subgraph data
    PG[(PostgreSQL 55 tables)]
    GA[GA4 / BigQuery]
  end
  Mobile --> PublicAPI
  Portal --> AdminAPI
  PublicAPI --> PG
  AdminAPI --> PG
  Portal --> GA
```

| Layer | Responsibility |
|-------|----------------|
| Flutter Web | Screens, charts, ID-doc preview, role-gated nav |
| Admin API | RBAC, pagination, bulk actions, audit writes |
| Shared DB | All mobile tables + admin-only tables |
| GA4 | Portal page views / funnels; money & queues come from SQL |

**Security baseline**

- Admin JWT: separate issuer/audience from mobile
- MFA required for `super_admin` and `finance` (later phase)
- Mutating admin actions write `admin_audit_logs`
- PII (ID docs, IBANs) masked unless role has the right permission

---

## Cheat sheet

| Item | Count |
|------|------:|
| Mobile REST APIs | **73** |
| Admin / CMS REST APIs | **≈ 100** (MVP ~45) |
| Mobile DB tables | **43** |
| New CMS tables | **12** |
| **Total DB tables** | **55** |
| Portal modules / main screens | **~18** |
| Staff roles | **6** |
| Product API surface | **~173** (73 + ~100) |

---

## Portal modules

| Module | What staff do |
|--------|----------------|
| Dashboard | KPIs, charts, alerts |
| Listener review | Approve / reject profiles & identity docs |
| Users | Search ventors/listeners; suspend, ban, force logout |
| Sessions | Inspect bookings; cancel / refund edge cases |
| Reports & safety | Triage reports; warn / suspend / ban |
| Earnings & payouts | Approve / reject payouts; wallet adjustments |
| Catalogs | Languages, comfort areas, experiences, boundaries |
| Rewards & promo | Offers and promo codes |
| Training | Modules and force-complete |
| Achievements | Catalog (+ optional grant) |
| Notifications | System broadcast pushes |
| App config | Feature flags, tier rates, support links |
| CMS content | Help articles, banners, legal notes |
| Admins & roles | Invite staff, RBAC |
| Audit log | Who changed what |
| Analytics | GA4 embed + product funnels |

Suggested routes: `/login`, `/`, `/reviews`, `/users`, `/sessions`, `/reports`, `/payouts`, `/catalogs`, `/rewards`, `/promos`, `/training`, `/achievements`, `/notifications`, `/config`, `/cms/*`, `/staff`, `/audit`, `/analytics` — full map in the [CMS spec](docs/admin-portal-cms.md#8-flutter-web-portal--screen-map).

---

## Roles (RBAC)

| Role | Typical access |
|------|----------------|
| `super_admin` | Everything |
| `ops` | Approvals, users, sessions, reports |
| `support` | Users read, notes, limited suspend |
| `finance` | Payouts, wallet adjustments |
| `content` | Catalogs, CMS, training |
| `analyst` | Dashboard + analytics (read-only) |

Permission examples: `users:read`, `listeners:approve`, `payouts:approve`, `wallet:adjust`, `cms:write`, `admins:manage`, `audit:read`, `analytics:read`. Full matrix in the [CMS spec](docs/admin-portal-cms.md#10-rbac-matrix-who-can-do-what).

---

## Getting started

**Requirements:** Flutter stable (SDK ^3.11), Chrome.

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run -d chrome
```

**VS Code / Cursor:** use launch config **venting_portal (Chrome)**. Recommended extensions are listed in `.vscode/extensions.json`.

**Release build:**

```bash
flutter build web --release -t lib/main_prod.dart
# Output: build/web/
```

**Environment**

| Flag | Default | Purpose |
|------|---------|---------|
| `BASE_URL` | `https://venting-3a5ebaed4621.herokuapp.com` | Admin API host |

Live API docs: [Swagger UI](https://venting-3a5ebaed4621.herokuapp.com/docs#/).

```bash
# Default — Heroku API
flutter run -d chrome

# Local backend
flutter run -d chrome --dart-define=BASE_URL=http://localhost:8000
```

### Deploy to Heroku (portal web app)

The portal is a **separate** Heroku app from the API. It serves Flutter web via Docker + nginx and calls `https://venting-3a5ebaed4621.herokuapp.com/v1/admin/*`.

| Piece | Value |
|-------|--------|
| Portal app (default) | `venting-admin-portal` |
| API | `https://venting-3a5ebaed4621.herokuapp.com` |
| Stack | `container` (`heroku.yml` + `Dockerfile`) |

**One-time / deploy**

```bash
heroku login
chmod +x scripts/deploy_heroku.sh
./scripts/deploy_heroku.sh
# or: APP_NAME=my-portal ./scripts/deploy_heroku.sh
```

Manual equivalent:

```bash
heroku create venting-admin-portal --stack container
heroku git:remote -a venting-admin-portal
git push heroku HEAD:main
heroku open
```

Portal URL: `https://venting-admin-portal-eb68031dc511.herokuapp.com`  
(also: `https://venting-admin-portal.herokuapp.com` if DNS alias is active)

### Custom domain (`admin.venting.app`)

Point the product domain at the Heroku portal app (HTTPS via Heroku ACM):

```bash
# Add domain to the portal app
heroku domains:add admin.venting.app -a venting-admin-portal

# Note the DNS target Heroku prints (e.g. venting-admin-portal-….herokuapp.com
# or a *.herokudns.com CNAME). Then at your DNS provider:
#   CNAME  admin  →  <heroku-dns-target>
# Wait for DNS, then enable HTTPS:
heroku certs:auto:enable -a venting-admin-portal
# or rely on Automatic Certificate Management after the domain verifies:
heroku domains -a venting-admin-portal
```

Favicon / PWA icons are already in `web/` — once the custom domain resolves, the portal feels productized at `https://admin.venting.app`.

**Looker Studio on `/analytics`:** expose `looker_studio_url` from A97 (alongside `measurement_id`), or leave empty and use the DebugView checklist on that page to verify §9.4 events (`admin_login`, `review_approve` / `review_reject`, `payout_decide`, `user_moderate`, `config_update`, `broadcast_sent`).

To point at a different API, change the `BASE_URL` build-arg in [`Dockerfile`](Dockerfile) (default is already the Heroku API) and redeploy. CORS on the API already allows browser origins (`cors_origins=["*"]`).

### Authentication (live Admin API)

Portal auth uses **A1–A4** only (`/v1/admin/auth/*`) — never mobile `/v1/auth/*`.

| Step | Endpoint |
|------|----------|
| Login | `POST /v1/admin/auth/login` |
| Refresh | `POST /v1/admin/auth/refresh` |
| Logout | `POST /v1/admin/auth/logout` |
| Current admin | `GET /v1/admin/auth/me` |

Tokens are stored locally; cold start restores the session via `/me` (or refresh on 401). Dio attaches `Authorization: Bearer {accessToken}` and refreshes once on 401.

### Demo login

Credentials match the backend demo seed:

| Email | Password | Role |
|-------|----------|------|
| `super@venting.app` | `Admin123!` | super_admin |
| `ops@venting.app` | `Admin123!` | ops |
| `support@venting.app` | `Admin123!` | support |
| `finance@venting.app` | `Admin123!` | finance |
| `content@venting.app` | `Admin123!` | content |

---

## Project layout

```
lib/
  main.dart / main_dev.dart / main_prod.dart
  config/           # AppConfig, DevConfig, ProdConfig
  di/               # GetIt
  theme/            # Venting brand colors + Material theme
  utils/            # GoRouter, routes, bloc observer
  domain/           # entities, repositories, services, in-memory store
  presentation/
    portal_app.dart
    auth/login/     # Login screen + bloc (shipped)
    dashboard/      # Post-login placeholder
docs/               # Specs (CMS, APIs, schema, usage)
web/                # Flutter web host + favicon
Dockerfile          # Multi-stage Flutter web → nginx
heroku.yml          # Heroku container stack
scripts/deploy_heroku.sh
```

Stack mirrors the Zalleon panel patterns: **Bloc**, **GetIt**, **GoRouter**, **fpdart**, **freezed**, **shared_preferences**.

---

## Implementation phases

| Phase | Scope |
|-------|--------|
| **P0 — MVP** | Auth, dashboard, listener queue approve/reject, user search, reports, audit |
| **P1** | Payouts, wallet adjust, session refund, moderation, notes |
| **P2** | Catalogs, rewards, promo, training, achievements |
| **P3** | Feature flags, config, CMS pages/banners, GA embed |
| **P4** | MFA, exports, BigQuery, advanced funnels |

---

## Guardrails

- Do **not** use mobile ventor/listener JWTs in the portal
- Do **not** call mobile `/v1/auth/*` for customer account creation from the CMS
- Do **not** store ID document bytes in the DB — object-storage URLs + short-lived signed GET
- Do **not** show full IBAN / PayPal to non-finance roles
- Do **not** delete financial rows — reverse with ledger adjustments
- Do **not** treat GA as source of truth for payouts or approvals

---

## Critical workflows (ops)

1. **Approve listener** — `/reviews` → queue → dossier + identity → approve/reject → audit + notify  
2. **Triage report** — reports queue → warn/suspend/ban → close with note  
3. **Approve payout** — pending payouts → verify wallet → approve/reject with bank ref  
4. **Ship promo** — create code in CMS; mobile validates via `POST /v1/promo/validate`

Details: [CMS critical workflows](docs/admin-portal-cms.md#11-critical-admin-workflows).

---

## Related products

| Repo / area | Role |
|-------------|------|
| `venting_mobile_app` | Customer app (ventor + listener) |
| `venting_backend` | Shared API: `/v1/*` + `/v1/admin/*` |
| `venting_portal` (this repo) | Staff CMS |
