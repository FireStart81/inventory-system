# Test Plan

## v1 Success Scenario (manual)

### Setup
Open app in browser (no login). Confirm `/consumables` shows seeded products.

### Step 1 — Record Usage
1. Go to `/usage/new`.
2. Select **Nitrile Gloves (M)**, enter requester = "Faizal", qty = 2.
3. Submit.
4. **Pass:** Usage log row appears in DB; `current_qty` for Nitrile Gloves decrements by 2.

### Step 2 — Reorder List Generated
1. Go to `/reorder`.
2. **Pass:** Nitrile Gloves appears with status **pending** (current qty ≤ min stock qty).
3. **Pass:** A consumable above min stock does NOT appear.

### Step 3 — Mark Ordered
1. Click **Mark Ordered** on the Nitrile Gloves reorder item.
2. **Pass:** Status changes to **ordered**; `ordered_at` timestamp set; audit log row written.

### Step 4 — Mark Delivered
1. Click **Mark Delivered**, enter received qty = 20.
2. **Pass:** Status changes to **delivered**; `delivered_at` set; `consumable.current_qty` increments by 20; audit log row written.
3. Refresh page — all values persist.

---

## Edge & Error Cases

| Scenario | Expected Result |
|---|---|
| Submit usage form with qty = 0 | Validation error: "Quantity must be greater than 0" |
| Submit usage form with no requester name | Validation error: "Requester name is required" |
| Consumable qty already above min stock | Does NOT appear on reorder list |
| Mark Delivered with received_qty blank | Validation error: "Received quantity is required" |
| Duplicate active reorder item | Second insert blocked — only one pending/ordered row per consumable |
| Network error on form submit | Error banner shown; form data retained; no partial write |
| `/consumables` with no rows in DB | Empty state shown with "Add your first consumable" CTA |
| `/reorder` with no items below min stock | Empty state: "All stock levels are healthy" |
