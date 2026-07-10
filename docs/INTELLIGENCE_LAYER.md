# Intelligence Layer

## v1 — Rule-Based Only (no AI)
All logic is deterministic and runs in Postgres / server actions.

### Reorder Trigger Rule
```
IF consumable.current_qty <= consumable.min_stock_qty
  AND no reorder_item with status IN ('pending','ordered') exists for this consumable
THEN insert reorder_item(status='pending', qty_to_order = min_stock_qty * 2)
```

### Events to Track (for future scoring)
| Event | Fields |
|---|---|
| usage_recorded | consumable_id, qty_taken, created_at |
| reorder_triggered | consumable_id, current_qty, min_stock_qty |
| delivered | consumable_id, received_qty, days_since_ordered |

## Later — Scored Intelligence
- **Stockout risk score** per consumable: `avg_daily_usage × days_until_restock` → numeric 0–100
- **AI-suggested order qty**: based on trailing 30-day usage rate
- For any AI-generated field store: `value`, `source` (model + version), `confidence` (0.0–1.0), `review_status` (unreviewed / accepted / overridden)

### Example AI field (future consumables table extension)
```json
{
  "suggested_order_qty": 25,
  "suggested_order_qty_source": "gpt-4o usage-rate-v1",
  "suggested_order_qty_confidence": 0.82,
  "suggested_order_qty_review_status": "unreviewed"
}
```

## What Gets Ranked (later)
- Consumables by stockout urgency (current qty / avg daily usage)
- Suppliers by average delivery days
