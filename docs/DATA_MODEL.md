# Data Model

## products
| Field | Type | Notes |
|---|---|---|
| id | uuid PK | gen_random_uuid() |
| user_id | uuid nullable | owner scope (set at lock-down) |
| description | text not null | e.g. "Cutting Disc 115mm" |
| unit | text not null | e.g. "pcs", "box", "kg" |
| min_order_qty | numeric not null | reorder threshold |
| current_qty | numeric not null | live stock count |
| created_at | timestamptz | default now() |

## reorder_lists
| Field | Type | Notes |
|---|---|---|
| id | uuid PK | |
| user_id | uuid nullable | who generated it |
| generated_by_name | text | display name snapshot |
| status | text | 'open' \| 'acknowledged' \| 'closed' |
| created_at | timestamptz | |

## reorder_list_items
| Field | Type | Notes |
|---|---|---|
| id | uuid PK | |
| user_id | uuid nullable | |
| reorder_list_id | uuid FK → reorder_lists | |
| product_id | uuid FK → products | |
| snapshot_current_qty | numeric | qty at generation time |
| snapshot_min_order_qty | numeric | min qty at generation time |
| created_at | timestamptz | |

## import_batches
| Field | Type | Notes |
|---|---|---|
| id | uuid PK | |
| user_id | uuid nullable | |
| filename | text | original file name |
| row_count | int | rows successfully imported |
| created_at | timestamptz | |

## RLS
All tables: RLS enabled. v1 permissive policies (select/all for `true`). Lock-down sprint replaces with `auth.uid() = user_id`.

## No AI fields in v1
Reorder logic is rule-based. AI-suggested qty fields (value, source, confidence, review_status) are planned for the intelligence sprint.