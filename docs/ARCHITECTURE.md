# Architecture

## Stack
- **Frontend:** Next.js 14 (App Router, TypeScript)
- **Database & Auth:** Supabase (Postgres, RLS, Auth)
- **Hosting:** Vercel

## What to Build Now vs Later
| Now | Later |
|---|---|
| Supplier & consumable CRUD | Excel import |
| Usage log + qty decrement | Barcode scan |
| Auto reorder list | Dashboard summary cards |
| Ordered / Delivered status flow | Notification emails |
| Role-based login (lock-down sprint) | Predictive reorder AI |

## Key User Action — Step by Step
1. Storekeeper opens **Record Usage** form, selects product, enters requester name + qty.
2. App writes a `usage_log` row; a Supabase function decrements `consumables.current_qty`.
3. If `current_qty ≤ min_stock_qty`, an `reorder_items` row is inserted (status: *pending*) — checked on every usage save and on manual demand.
4. Purchasing officer opens **Reorder List**, sees pending item, clicks **Mark Ordered** — sets `ordered_at`, status → *ordered*.
5. Storekeeper opens **Reorder List**, sees ordered item, clicks **Mark Delivered**, enters `received_qty` — sets `delivered_at`, status → *delivered*, increments `current_qty`.
6. Every state change appends a row to `audit_logs`.

## Layer Plan
1. **Data layer** — tables, constraints, RLS policies (enforced in Postgres, not just UI)
2. **App logic** — Next.js server actions handle qty arithmetic and reorder-check server-side
3. **Smart features** (later) — usage-rate scoring, predicted stockout date, AI draft purchase descriptions

## Core Without AI
All qty tracking, reorder detection, and status transitions are pure SQL / server logic. No AI dependency at runtime.
