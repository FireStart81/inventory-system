# Data Model

## suppliers
| Field | Type | Notes |
|---|---|---|
| id | uuid PK | gen_random_uuid() |
| user_id | uuid (nullable) | owner scope added at lock-down |
| name | text NOT NULL | |
| contact_person | text | |
| email | text | |
| phone | text | |
| created_at | timestamptz | default now() |

## consumables
| Field | Type | Notes |
|---|---|---|
| id | uuid PK | |
| user_id | uuid (nullable) | |
| description | text NOT NULL | |
| unit | text NOT NULL | e.g. Box, Roll, Piece |
| min_stock_qty | numeric NOT NULL | triggers reorder check |
| current_qty | numeric NOT NULL | decremented on usage, incremented on delivery |
| supplier_id | uuid FK → suppliers | nullable |
| created_at | timestamptz | |

## usage_logs
| Field | Type | Notes |
|---|---|---|
| id | uuid PK | |
| user_id | uuid (nullable) | |
| consumable_id | uuid FK → consumables | |
| requester_name | text NOT NULL | person who took the item |
| quantity_taken | numeric NOT NULL | |
| recorded_by | text | storekeeper name / id |
| notes | text | |
| created_at | timestamptz | |

## reorder_items
| Field | Type | Notes |
|---|---|---|
| id | uuid PK | |
| user_id | uuid (nullable) | |
| consumable_id | uuid FK → consumables | |
| supplier_id | uuid FK → suppliers | |
| qty_to_order | numeric NOT NULL | |
| status | text | pending / ordered / delivered |
| ordered_at | timestamptz | set when PO officer marks ordered |
| ordered_by | text | |
| delivered_at | timestamptz | set when storekeeper marks delivered |
| delivered_by | text | |
| received_qty | numeric | actual qty received |
| notes | text | |
| created_at | timestamptz | |

## audit_logs
| Field | Type | Notes |
|---|---|---|
| id | uuid PK | |
| user_id | uuid (nullable) | |
| actor | text | display name of person acting |
| action | text NOT NULL | e.g. usage_recorded, reorder_ordered, reorder_delivered |
| object_type | text NOT NULL | consumables / reorder_items / suppliers |
| object_id | uuid | |
| before_state | jsonb | snapshot before change |
| after_state | jsonb | snapshot after change |
| created_at | timestamptz | |

## RLS
- All tables: v1 open policies (select + all for anonymous) — replaced by `auth.uid() = user_id` at lock-down sprint.
- `audit_logs`: insert-only for app service role; no row updates or deletes ever permitted.
