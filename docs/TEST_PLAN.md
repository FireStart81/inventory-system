# Test Plan

## Core Success Scenario (manual)
1. Open app without logging in → products table loads with seed data (no login wall).
2. Click **Add Product** → fill in: "Welding Wire 0.8mm", unit "kg", min order qty 20, current qty 8 → Save.
3. New row appears in table with **Low Stock** badge (8 ≤ 20).
4. Add a second product: "Safety Gloves L", unit "pair", min 50, current 60 → **OK** badge.
5. Click **Generate Reorder List** → system creates a list → navigates to list detail.
6. List contains exactly "Welding Wire 0.8mm" (current 8, min 20). "Safety Gloves L" is absent.
7. Navigate to Reorder Lists index → new list appears with today's date and item count 1.
8. Click **Mark Acknowledged** → status changes to Acknowledged.

## Empty States
- Products table with no rows → shows "No products yet. Add your first product."
- Generate Reorder List when all stock is adequate → shows "All products are adequately stocked. No reorder needed."
- Reorder Lists page with no lists → shows "No reorder lists have been generated yet."

## Error Cases
- Submit Add Product with blank description → inline validation error, no DB write.
- Submit with non-numeric qty → field error shown.
- Upload an Excel file with no recognisable columns → import shows "Could not read file. Ensure columns include Description, Unit, Min Order Qty, and Current Qty."
- Upload a non-Excel file (.pdf) → "Unsupported file type" error.
- Edge Function timeout on Generate → user sees "Failed to generate list. Please try again." No partial list created.

## Permission Checks (Sprint 4)
- Unauthenticated direct POST `/api/products` → 403.
- Purchasing Officer session → Add Product button absent from DOM.
- Storekeeper session → full CRUD available.