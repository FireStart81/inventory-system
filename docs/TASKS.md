# Tasks & Sprints

## Sprint 1 — DB + Product CRUD (core engine)
**Goal**: Products exist in the database; storekeeper can add, edit, delete, and view them without a login wall.
- [ ] Run migration SQL (products, reorder_lists, reorder_list_items, import_batches, seed data)
- [ ] Products list page: table with description, unit, min qty, current qty, status badge (OK / Low Stock)
- [ ] Add Product form (all fields, validation, persists to DB)
- [ ] Edit Product inline or modal (saves to DB, UI updates)
- [ ] Delete Product with confirmation dialog (hard delete, row removed)
- [ ] Loading, empty, error, and partial states on products table
- [ ] Seed rows visible on first load (no login required)

**Definition of Done**: Open the app anonymously → see seeded products → add a new product → it appears in the list → edit it → change persists after page refresh → delete it → row is gone.

---

## Sprint 2 — Reorder List Generation ✅ v1 functional milestone
**Goal**: Core engine works end-to-end: generate a list, view it, purchasing officer can read it.
- [ ] `generate_reorder_list` Edge Function: queries products where current_qty ≤ min_order_qty, inserts reorder_lists + reorder_list_items rows
- [ ] **Generate Reorder List** button on dashboard (calls Edge Function, navigates to new list)
- [ ] Reorder Lists index page: shows all lists with date, item count, status
- [ ] Reorder List detail page: shows all line items with product description, unit, snapshot qtys
- [ ] Status badge: Open / Acknowledged / Closed; Purchasing Officer can mark Acknowledged
- [ ] Empty state: "No products are below minimum order quantity" when nothing qualifies
- [ ] Error state: Edge Function failure shows user-facing message

**Definition of Done**: Storekeeper clicks Generate → list created with correct items → navigate to list → Purchasing Officer view matches → mark Acknowledged → status updates → empty state shown when all stock is adequate.

---

## Sprint 3 — Excel Import
**Goal**: Storekeeper can bulk-import products from a .xlsx file.
- [ ] Upload Excel UI (drag-and-drop + file picker)
- [ ] Client-side parse with `xlsx`; map columns to product fields (handle synonym headers)
- [ ] Preview table: show parsed rows before committing, highlight warnings (blank units, non-numeric qty)
- [ ] Confirm import → bulk insert into `products`, record `import_batches` row
- [ ] Import summary: X rows imported, Y rows skipped (with reasons)
- [ ] Error state: unreadable file, zero valid rows

**Definition of Done**: Upload the sample .xlsx → preview shows correct rows → confirm → products appear in the main table → import_batches record exists with correct row_count.

---

## Sprint 4 — Lock It Down (Auth + RLS)
**Goal**: Only authorised personnel can write data; roles enforced at DB level.
- [ ] Enable Supabase Auth (email/password invite-only)
- [ ] Assign `role` (storekeeper / purchasing_officer) in user_metadata at invite
- [ ] Replace v1 permissive RLS policies with owner-scoped + role-scoped policies
- [ ] Next.js middleware: redirect unauthenticated users attempting writes to /login
- [ ] Login page (not the homepage — homepage still shows demo data)
- [ ] Role-conditional UI: Storekeeper sees Add/Edit/Delete/Generate; Purchasing Officer sees lists only
- [ ] Verify no service-role key exposed in frontend bundle

**Definition of Done**: Unauthenticated POST to products returns 403. Storekeeper logs in → full CRUD. Purchasing Officer logs in → no Add/Edit/Delete buttons visible or functional.

---

## Gantt (sprint landing)
| Task area | S1 | S2 | S3 | S4 |
|---|---|---|---|---|
| DB schema + seed | ✅ | | | |
| Product CRUD | ✅ | | | |
| Reorder list engine | | ✅ | | |
| Excel import | | | ✅ | |
| Auth + RLS lock-down | | | | ✅ |