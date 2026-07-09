# Intelligence Layer

## v1 — Rule-Based Only
No AI in v1. The reorder trigger is a hard rule: `current_qty <= min_order_qty`. This is the ground truth and must work reliably before any smart layer is added.

## Messy Inputs to Handle
- Excel files with inconsistent column names or extra header rows → normalise on import (map common synonyms: "Qty", "Quantity", "Current Stock")
- Blank unit cells → default to "pcs", flag for review
- Non-numeric qty values → skip row, report in import summary

## Auto-Structure Schema (import normalisation)
```json
{
  "description": "Cutting Disc 115mm",
  "unit": "pcs",
  "min_order_qty": 50,
  "current_qty": 12,
  "_import_warnings": ["unit was blank, defaulted to pcs"]
}
```

## Events to Track
- Product created / updated / deleted
- Reorder list generated (how many items triggered)
- Excel import completed (row count, error count)

## Later — AI Features
- **Suggested reorder qty**: based on average consumption rate (stored as `suggested_qty`, `source: 'ai'`, `confidence: 0–1`, `review_status: 'unreviewed'`)
- **Anomaly alert**: flags products with suspiciously large qty drops
- Storekeeper reviews and accepts/overrides AI suggestion before the list is finalised