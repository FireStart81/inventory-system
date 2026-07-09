# Architecture

## Stack
- **Frontend**: Next.js 14 (App Router) on Vercel
- **Backend / DB**: Supabase (Postgres + Auth + Storage)
- **Excel parsing**: `xlsx` npm package (client-side parse → server insert)

## Now vs Later
**Now**: Product CRUD, Excel import, reorder list generation, role-gated views, seed data visible without login.
**Later**: Supplier linking, PO drafting, stock movement log, barcode input, email notifications.

## Key User Action — Generate Reorder List
1. Storekeeper clicks **Generate Reorder List** on the dashboard.
2. Frontend calls a Supabase Edge Function `generate_reorder_list`.
3. Function queries all `products` where `current_qty <= min_order_qty`.
4. Creates one `reorder_lists` row (timestamp, generated_by) and inserts a `reorder_list_items` row for each qualifying product (snapshot of qty values).
5. Returns the new list ID; frontend navigates to the list detail page.
6. Purchasing officer opens the list — reads from `reorder_list_items` joined with `products`.

## Layer Plan
1. **Data layer first** — schema, constraints, RLS policies, seed rows.
2. **App logic** — CRUD pages, Excel import, list generation Edge Function.
3. **Smart features later** — AI-suggested reorder quantities, anomaly alerts.

## Core Without AI
The reorder trigger is a deterministic rule (`current_qty <= min_order_qty`). No AI is needed for the system to function correctly.