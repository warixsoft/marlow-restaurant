-- Marlow: menu, tables, orders.

create extension if not exists "pgcrypto";

create table public.profiles (
  id uuid primary key references auth.users on delete cascade,
  full_name text not null,
  email text,
  role text not null default 'guest' check (role in ('guest', 'staff')),
  created_at timestamptz not null default now()
);

create table public.menu_items (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  section text not null,
  description text,
  price_cents integer not null,
  available boolean not null default true
);

create table public.reservations (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles (id) on delete cascade,
  party_size integer not null check (party_size between 1 and 12),
  reserved_for timestamptz not null,
  notes text,
  status text not null default 'booked' check (status in ('booked', 'seated', 'cancelled')),
  created_at timestamptz not null default now()
);

create table public.orders (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles (id) on delete cascade,
  status text not null default 'placed' check (status in ('placed', 'kitchen', 'ready', 'done', 'cancelled')),
  created_at timestamptz not null default now()
);

create table public.order_items (
  id uuid primary key default gen_random_uuid(),
  order_id uuid not null references public.orders (id) on delete cascade,
  item_id uuid not null references public.menu_items (id),
  qty integer not null default 1
);

alter table public.profiles enable row level security;
alter table public.menu_items enable row level security;
alter table public.reservations enable row level security;
alter table public.orders enable row level security;
alter table public.order_items enable row level security;

create or replace function public.is_staff()
returns boolean language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.profiles where id = auth.uid() and role = 'staff');
$$;

create policy "profiles self or staff" on public.profiles for select using (id = auth.uid() or public.is_staff());
create policy "profiles self update" on public.profiles for update using (id = auth.uid());
create policy "menu public" on public.menu_items for select using (true);
create policy "staff menu write" on public.menu_items for all using (public.is_staff()) with check (public.is_staff());
create policy "reservations self" on public.reservations for select using (user_id = auth.uid() or public.is_staff());
create policy "reservations insert self" on public.reservations for insert with check (user_id = auth.uid());
create policy "orders self" on public.orders for select using (user_id = auth.uid() or public.is_staff());
create policy "order items via order" on public.order_items for select
  using (exists (select 1 from public.orders o where o.id = order_id and (o.user_id = auth.uid() or public.is_staff())));

create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into public.profiles (id, full_name, email, role)
  values (
    new.id,
    coalesce(new.raw_user_meta_data->>'full_name', split_part(new.email, '@', 1)),
    new.email,
    coalesce(new.raw_user_meta_data->>'role', 'guest')
  );
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users
  for each row execute procedure public.handle_new_user();

create or replace function public.place_order(item_ids uuid[], qtys integer[])
returns uuid language plpgsql security definer set search_path = public as $$
declare
  uid uuid := auth.uid();
  oid uuid;
  i int;
begin
  if uid is null then raise exception 'Not signed in'; end if;
  if item_ids is null or array_length(item_ids, 1) is null then
    raise exception 'Empty order';
  end if;
  insert into public.orders (user_id) values (uid) returning id into oid;
  for i in 1 .. array_length(item_ids, 1) loop
    insert into public.order_items (order_id, item_id, qty) values (oid, item_ids[i], coalesce(qtys[i], 1));
  end loop;
  return oid;
end;
$$;

grant execute on function public.place_order(uuid[], integer[]) to authenticated;
grant execute on function public.is_staff() to authenticated;
