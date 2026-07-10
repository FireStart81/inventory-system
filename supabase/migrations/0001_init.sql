create table if not exists suppliers (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  name text not null,
  contact_person text,
  email text,
  phone text,
  created_at timestamptz not null default now()
);

alter table suppliers enable row level security;
drop policy if exists "suppliers_v1_read" on suppliers;
create policy "suppliers_v1_read" on suppliers for select using (true);
drop policy if exists "suppliers_v1_write" on suppliers;
create policy "suppliers_v1_write" on suppliers for all using (true) with check (true);

create table if not exists consumables (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  description text not null,
  unit text not null,
  min_stock_qty numeric not null default 0,
  current_qty numeric not null default 0,
  supplier_id uuid references suppliers(id) on delete set null,
  created_at timestamptz not null default now()
);

alter table consumables enable row level security;
drop policy if exists "consumables_v1_read" on consumables;
create policy "consumables_v1_read" on consumables for select using (true);
drop policy if exists "consumables_v1_write" on consumables;
create policy "consumables_v1_write" on consumables for all using (true) with check (true);

create table if not exists usage_logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  consumable_id uuid references consumables(id) on delete cascade,
  requester_name text not null,
  quantity_taken numeric not null,
  recorded_by text,
  notes text,
  created_at timestamptz not null default now()
);

alter table usage_logs enable row level security;
drop policy if exists "usage_logs_v1_read" on usage_logs;
create policy "usage_logs_v1_read" on usage_logs for select using (true);
drop policy if exists "usage_logs_v1_write" on usage_logs;
create policy "usage_logs_v1_write" on usage_logs for all using (true) with check (true);

create table if not exists reorder_items (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  consumable_id uuid references consumables(id) on delete cascade,
  supplier_id uuid references suppliers(id) on delete set null,
  qty_to_order numeric not null,
  status text not null default 'pending',
  ordered_at timestamptz,
  ordered_by text,
  delivered_at timestamptz,
  delivered_by text,
  received_qty numeric,
  notes text,
  created_at timestamptz not null default now()
);

alter table reorder_items enable row level security;
drop policy if exists "reorder_items_v1_read" on reorder_items;
create policy "reorder_items_v1_read" on reorder_items for select using (true);
drop policy if exists "reorder_items_v1_write" on reorder_items;
create policy "reorder_items_v1_write" on reorder_items for all using (true) with check (true);

create table if not exists audit_logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  actor text,
  action text not null,
  object_type text not null,
  object_id uuid,
  before_state jsonb,
  after_state jsonb,
  created_at timestamptz not null default now()
);

alter table audit_logs enable row level security;
drop policy if exists "audit_logs_v1_read" on audit_logs;
create policy "audit_logs_v1_read" on audit_logs for select using (true);
drop policy if exists "audit_logs_v1_write" on audit_logs;
create policy "audit_logs_v1_write" on audit_logs for all using (true) with check (true);

insert into suppliers (id, name, contact_person, email, phone) values
  ('a1000000-0000-0000-0000-000000000001', 'FastSupply Co.', 'Ahmad Razif', 'ahmad@fastsupply.com', '+60-12-345-6789'),
  ('a1000000-0000-0000-0000-000000000002', 'ProTech Materials', 'Siti Norzahirah', 'siti@protech.com', '+60-11-987-6543'),
  ('a1000000-0000-0000-0000-000000000003', 'GlobalParts Sdn Bhd', 'David Lim', 'david@globalparts.com', '+60-3-8888-2222'),
  ('a1000000-0000-0000-0000-000000000004', 'UniChem Supply', 'Rajan Pillai', 'rajan@unichem.com', '+60-7-777-5555')
on conflict (id) do nothing;

insert into consumables (id, description, unit, min_stock_qty, current_qty, supplier_id) values
  ('b1000000-0000-0000-0000-000000000001', 'Nitrile Gloves (M)', 'Box', 10, 4, 'a1000000-0000-0000-0000-000000000001'),
  ('b1000000-0000-0000-0000-000000000002', 'WD-40 Lubricant 400ml', 'Can', 5, 2, 'a1000000-0000-0000-0000-000000000002'),
  ('b1000000-0000-0000-0000-000000000003', 'Masking Tape 48mm', 'Roll', 20, 35, 'a1000000-0000-0000-0000-000000000003'),
  ('b1000000-0000-0000-0000-000000000004', 'Cutting Blade 18mm', 'Pack', 8, 3, 'a1000000-0000-0000-0000-000000000002'),
  ('b1000000-0000-0000-0000-000000000005', 'Isopropyl Alcohol 1L', 'Bottle', 6, 6, 'a1000000-0000-0000-0000-000000000004'),
  ('b1000000-0000-0000-0000-000000000006', 'Cable Ties 200mm', 'Pack', 15, 8, 'a1000000-0000-0000-0000-000000000003'),
  ('b1000000-0000-0000-0000-000000000007', 'Safety Glasses', 'Pair', 10, 12, 'a1000000-0000-0000-0000-000000000001'),
  ('b1000000-0000-0000-0000-000000000008', 'Marker Pen Black', 'Piece', 12, 5, 'a1000000-0000-0000-0000-000000000003')
on conflict (id) do nothing;

insert into usage_logs (consumable_id, requester_name, quantity_taken, recorded_by, notes) values
  ('b1000000-0000-0000-0000-000000000001', 'Faizal Hamid', 2, 'Storekeeper Demo', 'Production Line A'),
  ('b1000000-0000-0000-0000-000000000002', 'Kumar Selvam', 1, 'Storekeeper Demo', 'Maintenance request'),
  ('b1000000-0000-0000-0000-000000000006', 'Lee Wei Xian', 3, 'Storekeeper Demo', 'Assembly dept'),
  ('b1000000-0000-0000-0000-000000000004', 'Faizal Hamid', 2, 'Storekeeper Demo', 'Cutting station'),
  ('b1000000-0000-0000-0000-000000000008', 'Norzahirah Bt Ali', 4, 'Storekeeper Demo', 'QC labelling')
on conflict do nothing;

insert into reorder_items (consumable_id, supplier_id, qty_to_order, status, ordered_at, ordered_by) values
  ('b1000000-0000-0000-0000-000000000001', 'a1000000-0000-0000-0000-000000000001', 20, 'ordered', now() - interval '2 days', 'Purchasing Officer Demo'),
  ('b1000000-0000-0000-0000-000000000002', 'a1000000-0000-0000-0000-000000000002', 10, 'pending', null, null),
  ('b1000000-0000-0000-0000-000000000004', 'a1000000-0000-0000-0000-000000000002', 15, 'pending', null, null)
on conflict do nothing;