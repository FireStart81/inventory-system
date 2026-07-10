# PRD — Inventory System

## Problem
The production storeroom has no digital record of consumable usage. Stock levels drift from physical reality, reorders are missed or duplicated, and there is no clear handoff between the storekeeper and the purchasing officer.

## Target Users
- **Storekeeper** — records product issues, triggers reorder lists, confirms deliveries.
- **Purchasing Officer** — views reorder list, raises purchase orders, marks items as ordered.

## Core Objects
| Object | Purpose |
|---|---|
| Supplier | Companies that supply consumables |
| Consumable | A stocked product with description, unit, min stock qty, current qty |
| Usage Log | Record of who took what and how many; decrements current qty |
| Reorder Item | Auto-generated line when current qty ≤ min stock qty; tracks ordered/delivered status |
| Audit Log | Immutable record of every state-changing action |

## MVP Must-Haves (v1)
- [ ] Supplier CRUD (name, contact, email, phone)
- [ ] Consumable CRUD (description, unit, min stock qty, current qty, supplier)
- [ ] Usage log form — requester name, product, qty taken → current qty decrements
- [ ] Reorder list auto-generated from consumables where current qty ≤ min stock qty
- [ ] Purchasing officer marks reorder item → **ordered**
- [ ] Storekeeper marks ordered item → **delivered**, enters received qty → current qty increments
- [ ] Role-based login (storekeeper / purchasing officer)

## Non-Goals (v1)
- Barcode / QR scanning
- Supplier self-service portal
- Multi-warehouse / multi-location
- Predictive reorder suggestions
- Mobile app

## Definition of Done
**Pass:** A storekeeper logs that Faizal took 3 boxes of Nitrile Gloves; current qty drops below min stock; the reorder list shows the item as *pending*; the purchasing officer marks it *ordered*; the storekeeper marks it *delivered* with received qty; current qty updates — all persisted in the database and visible on refresh without any seed-only workaround.
