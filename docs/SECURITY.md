# Security

## Secret Handling
- Supabase service-role key: server-side only (Next.js server actions / API routes). Never in client bundles or `.env.local` committed to git.
- Supabase anon key: safe for client — exposed only after RLS is confirmed correct.
- All environment variables prefixed `SUPABASE_` (service) vs `NEXT_PUBLIC_SUPABASE_` (anon).

## Permission Model
| Role | Can Do |
|---|---|
| Storekeeper | Record usage, view consumables, mark reorder items delivered |
| Purchasing Officer | View reorder list, mark items ordered, view suppliers |
| Admin (future) | Full CRUD on all objects |

- Role stored in `profiles.role` (populated on signup, verified server-side).
- RLS policies at lock-down sprint: `auth.uid() = user_id` for writes; role check for sensitive status transitions.
- Status transitions (`ordered`, `delivered`) enforced in server actions — UI-only guards are not sufficient.

## Approved Tools Rule
- Only named tools listed in `AGENTIC_LAYER.md` may be invoked by any automated process.
- No `run_any`, `eval`, or dynamic SQL construction from user input.
- Every tool call is logged to `audit_logs` before execution and after result.

## Audit Principle
- `audit_logs` is insert-only. No application code path updates or deletes audit rows.
- Before/after state snapshots stored as JSONB for every write to `consumables`, `reorder_items`, and `usage_logs`.
- If a security or data-loss action is outside the builder's expertise, stop and involve a qualified engineer.
