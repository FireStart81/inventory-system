# PRD — Inventory System (Manufacturing Consumables)

## Problem
Storekeepers have no structured way to track consumable product stock levels or signal purchasing officers when items need replenishment. Replenishment decisions are ad-hoc and error-prone.

## Target Users
- **Storekeeper** — manages product catalog, updates quantities, triggers reorder lists
- **Purchasing Officer** — views and acts on generated reorder lists

## Core Objects
- **Product** — consumable item with description, unit, min order qty, current qty
- **Reorder List** — on-demand snapshot of all products at or below min order qty
- **Reorder List Item** — line item linking a product to a specific reorder list
- **Import Batch** — record of an Excel import event

## MVP Must-Haves (v1)
- [ ] Add a product manually (description, unit, min order qty, current qty)
- [ ] Edit / delete a product
- [ ] Import products from an Excel (.xlsx) file
- [ ] Products table view showing all items with stock-level status indicators
- [ ] Generate a Reorder List (captures all products where current qty ≤ min order qty at that moment)
- [ ] View generated Reorder Lists and their line items
- [ ] Role-based access: Storekeeper can manage products and generate lists; Purchasing Officer can view lists

## Non-Goals (v1)
- Supplier management
- Purchase order creation or sending
- Barcode / QR scanning
- Real-time stock deductions from production records
- Multi-warehouse / multi-location

## Success Criteria
A storekeeper keys in five products (two below min qty), clicks **Generate Reorder List**, and the system produces a dated list containing exactly those two products. A purchasing officer logs in and sees the same list with correct quantities — no extra setup required.