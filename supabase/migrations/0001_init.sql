create table if not exists products (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  description text not null,
  unit text not null default 'pcs',
  min_order_qty numeric not null default 0,
  current_qty numeric not null default 0,
  created_at timestamptz not null default now()
);

alter table products enable row level security;
drop policy if exists "products_v1_read" on products;
create policy "products_v1_read" on products for select using (true);
drop policy if exists "products_v1_write" on products;
create policy "products_v1_write" on products for all using (true) with check (true);

create table if not exists reorder_lists (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  generated_by_name text,
  status text not null default 'open',
  created_at timestamptz not null default now()
);

alter table reorder_lists enable row level security;
drop policy if exists "reorder_lists_v1_read" on reorder_lists;
create policy "reorder_lists_v1_read" on reorder_lists for select using (true);
drop policy if exists "reorder_lists_v1_write" on reorder_lists;
create policy "reorder_lists_v1_write" on reorder_lists for all using (true) with check (true);

create table if not exists reorder_list_items (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  reorder_list_id uuid references reorder_lists(id) on delete cascade,
  product_id uuid references products(id) on delete set null,
  snapshot_current_qty numeric not null,
  snapshot_min_order_qty numeric not null,
  created_at timestamptz not null default now()
);

alter table reorder_list_items enable row level security;
drop policy if exists "reorder_list_items_v1_read" on reorder_list_items;
create policy "reorder_list_items_v1_read" on reorder_list_items for select using (true);
drop policy if exists "reorder_list_items_v1_write" on reorder_list_items;
create policy "reorder_list_items_v1_write" on reorder_list_items for all using (true) with check (true);

create table if not exists import_batches (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  filename text not null,
  row_count int not null default 0,
  created_at timestamptz not null default now()
);

alter table import_batches enable row level security;
drop policy if exists "import_batches_v1_read" on import_batches;
create policy "import_batches_v1_read" on import_batches for select using (true);
drop policy if exists "import_batches_v1_write" on import_batches;
create policy "import_batches_v1_write" on import_batches for all using (true) with check (true);

insert into products (description, unit, min_order_qty, current_qty) values
  ('Cutting Disc 115mm', 'pcs', 50, 12),
  ('Welding Wire 0.8mm', 'kg', 20, 8),
  ('Safety Gloves Size L', 'pair', 30, 45),
  ('Lubricating Oil 1L', 'bottle', 10, 10),
  ('Sandpaper 120 Grit', 'sheet', 100, 200),
  ('Cable Tie 200mm', 'bag', 5, 2);

insert into reorder_lists (generated_by_name, status) values
  ('Demo Storekeeper', 'open');

insert into reorder_list_items (reorder_list_id, product_id, snapshot_current_qty, snapshot_min_order_qty)
select
  rl.id,
  p.id,
  p.current_qty,
  p.min_order_qty
from reorder_lists rl, products p
where p.current_qty <= p.min_order_qty
limit 10;