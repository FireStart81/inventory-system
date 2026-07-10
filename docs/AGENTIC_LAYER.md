# Agentic Layer

## v1 — No Autonomous Agents
All actions are manual. The system prepares structured data for human decisions.

## Risk Levels & Actions

### Low — Auto (no approval needed)
- Tag a reorder item as *pending* when qty threshold is crossed (pure DB rule, not an agent)
- Summarise usage log into a daily count per consumable

### Medium — Light Approval (one-click confirm)
- Draft a purchase order summary PDF from a reorder list *(later)*
- Auto-populate `qty_to_order` suggestion from usage-rate rule *(later)*

### High — Always Approval
- Send email/notification to purchasing officer when reorder list is generated *(later)*
- Bulk-update consumable quantities from an imported Excel file

### Critical — Human-Only (never automated)
- Delete a consumable or supplier record
- Correct a delivered quantity after the fact
- Any action that modifies `audit_logs`

## Named Tools (later sprints)
| Tool | Input | Output | Risk |
|---|---|---|---|
| `generate_reorder_summary` | reorder_item ids | formatted text list | Low |
| `draft_purchase_order` | reorder_item ids | PDF draft | Medium |
| `notify_purchasing_officer` | reorder list id | email sent | High |

## Audit Log Fields (every action)
`actor`, `action`, `object_type`, `object_id`, `before_state`, `after_state`, `created_at`

Agent inherits the authenticated user's role. No tool may exceed the actor's permission level.
