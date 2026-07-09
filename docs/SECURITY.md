# Security

## Secret Handling
- `SUPABASE_SERVICE_ROLE_KEY` — server-side only (Edge Functions, never in frontend bundle)
- `NEXT_PUBLIC_SUPABASE_ANON_KEY` — public, read-only, safe for frontend
- No secrets in `.env.local` committed to repo; use Vercel env vars

## Permission Model (v1 → Lock-down)
| Role | Can do |
|---|---|
| Anonymous (demo) | Read all products and lists (v1 permissive RLS) |
| Storekeeper | Create/edit/delete products, generate reorder lists, import Excel |
| Purchasing Officer | View reorder lists, mark acknowledged |

Role is stored in Supabase `user_metadata.role` set at invite time. Enforce in both RLS policies and Next.js middleware.

## Lock-down Sprint
Replace all v1 permissive policies with `auth.uid() = user_id` (or role-check) policies. Add middleware to block unauthenticated writes. Run before any real stock data is entered.

## Approved-Tools Rule
Edge Functions call only named, scoped DB operations. No `eval`, no `run_any`, no dynamic SQL from user input. All user-supplied strings are parameterised.

## Audit Principle
Every state-changing action (product write, list generation, import) logs actor, timestamp, and before/after payload. Logs are append-only. Deletion of logs is human-only and requires a second admin confirmation.