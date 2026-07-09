# Agentic Layer

## v1 — No Autonomous Actions
All writes in v1 are direct human actions. The "agent" is the rule engine inside `generate_reorder_list`.

## Risk Classification & Planned Actions

| Action | Risk | v1? | Approval needed |
|---|---|---|---|
| Generate reorder list | Low | ✅ | None — auto on button click |
| Update product qty | Low | ✅ | None |
| Mark reorder list as acknowledged | Low | ✅ | None |
| Import products from Excel | Medium | ✅ | User confirms row preview |
| Delete a product | High | ✅ | Confirmation dialog required |
| Send reorder list by email to supplier | High | ❌ Later | Human approval |
| Create a purchase order externally | Critical | ❌ Later | Human-only |

## Named Tools (Later)
- `generate_reorder_list` — Edge Function, already built in v1
- `send_reorder_email(list_id, supplier_email)` — later, requires explicit approval

## Audit Log Fields
Every meaningful action writes to Supabase `audit_logs` (later table): `id`, `actor_id`, `action`, `object_type`, `object_id`, `payload jsonb`, `created_at`.

## Secrets
All Supabase keys stay server-side (Edge Functions / env vars). Frontend uses the anon key only.