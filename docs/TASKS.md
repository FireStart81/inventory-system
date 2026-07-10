# Tasks & Sprints

## Sprint 1 — Database & Core Catalogue *(demo-first)*
**Goal:** App loads with real data, no login required. Suppliers and consumables are fully manageable.

- [ ] Run migration SQL (all tables, v1 open RLS, seed data)
- [ ] `/suppliers` page: list with create / edit / delete (name, contact, email, phone)
- [ ] `/consumables` page: list with create / edit / delete (description, unit, min stock qty, current qty, supplier)
- [ ] All 5 UI states on every list: loading skeleton, empty state with CTA, partial data, error banner, ready
- [ ] Every form persists to Supabase and UI updates without full refresh
- [ ] No dead buttons — every action has a visible result

**Definition of Done:** A fresh browser opening `/consumables` shows 8 seeded products; a new product can be added, edited, and deleted; supplier dropdown is populated; all persisted to DB.

---

## Sprint 2 — Usage Recording & Reorder Engine ⭐ *v1 functional milestone*
**Goal:** Core workflow works end-to-end: usage → qty decrement → reorder list → ordered → delivered.

- [ ] `/usage/new` form: select consumable, enter requester name, qty taken, notes
- [ ] Server action: write `usage_log` row + decrement `consumable.current_qty` atomically
- [ ] Server action: after every usage save, check `current_qty ≤ min_stock_qty` → insert `reorder_item` if none active
- [ ] `/reorder` page: list all reorder items with status badges (pending / ordered / delivered)
- [ ] Purchasing officer **Mark Ordered** button: sets `ordered_at`, status → ordered; writes audit log
- [ ] Storekeeper **Mark Delivered** button + received qty input: sets `delivered_at`, increments `current_qty`; writes audit log
- [ ] Usage history table on each consumable detail page (last 20 entries)
- [ ] Empty / error / loading states on reorder list

**Definition of Done:** Full PRD success scenario passes manual test plan without any seed-only workaround.

---

## Sprint 3 — Lock It Down *(auth & permissions)*
**Goal:** Only authorised personnel can log in; data is owner/role-scoped.

- [ ] Supabase Auth: email/password signup + login pages (`/login`)
- [ ] `profiles` table: `user_id`, `full_name`, `role` (storekeeper | purchasing_officer)
- [ ] Replace v1 open RLS policies with `auth.uid() = user_id` write policies
- [ ] Role-based UI: hide **Mark Ordered** from storekeepers; hide **Mark Delivered** from purchasing officers
- [ ] Server-side role check on status-transition actions (not UI-only)
- [ ] Seed demo credentials: storekeeper@demo.com / purchaser@demo.com
- [ ] Redirect unauthenticated users to `/login`; post-login redirect to home

**Definition of Done:** Logging in as storekeeper@demo.com shows no **Mark Ordered** button; logging in as purchaser@demo.com shows no **Mark Delivered** button; direct API call to mark-delivered as purchaser is rejected by RLS.

---

## Sprint 4 — Excel Import & Dashboard
**Goal:** Bulk onboarding and at-a-glance visibility.

- [ ] Excel (.xlsx) import for consumables: upload → parse → preview table → confirm → bulk insert
- [ ] Column mapping: description, unit, min_stock_qty, current_qty, supplier_name
- [ ] Dashboard `/` summary cards: total consumables, items below min stock, pending orders, delivered this month
- [ ] Audit log viewer `/audit`: last 50 entries, actor + action + timestamp
- [ ] Copy review pass on all page headings, button labels, and empty states

**Definition of Done:** Uploading a 10-row sample Excel file results in 10 consumable rows in DB visible on `/consumables`; dashboard cards show correct counts.

---

## Gantt (sprint → feature)
```
Sprint 1  |  Supplier CRUD | Consumable CRUD | Seed data | UI states
Sprint 2  |  Usage log | Qty decrement | Reorder engine | Ordered/Delivered flow ← v1 ✅
Sprint 3  |  Auth login | Role RLS | Permission UI guards
Sprint 4  |  Excel import | Dashboard cards | Audit viewer
```
