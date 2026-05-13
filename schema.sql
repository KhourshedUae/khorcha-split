-- ============================================================
--  Khorcha Split — Supabase Schema  (run this in SQL Editor)
-- ============================================================

-- Enable UUID extension
create extension if not exists "uuid-ossp";

-- Drop old tables if doing a fresh install
drop table if exists expense_payments    cascade;
drop table if exists expense_participants cascade;
drop table if exists expenses            cascade;
drop table if exists people              cascade;

-- ── People ──────────────────────────────────────────────────
create table people (
  id           text        primary key,
  name         text        not null,
  email        text        unique,          -- matches Supabase Auth user email
  active       boolean     not null default true,
  bank_details jsonb       default '{}',
  photo        text,                        -- base64 data URL
  created_at   timestamptz default now()
);

-- ── Expenses ────────────────────────────────────────────────
create table expenses (
  id           text           primary key,
  date         date           not null,
  meal_type    text           not null,
  total_amount numeric(10,2)  not null,
  note         text,
  created_at   timestamptz    default now()
);

-- ── Expense participants (who ate) ──────────────────────────
create table expense_participants (
  expense_id  text  references expenses(id) on delete cascade,
  person_id   text  references people(id)   on delete cascade,
  primary key (expense_id, person_id)
);

-- ── Expense payments (who paid how much) ────────────────────
create table expense_payments (
  id          uuid           default uuid_generate_v4() primary key,
  expense_id  text           references expenses(id) on delete cascade,
  person_id   text           references people(id)   on delete cascade,
  amount      numeric(10,2)  not null
);

-- ============================================================
--  Row Level Security — only signed-in users can read/write
-- ============================================================

alter table people               enable row level security;
alter table expenses             enable row level security;
alter table expense_participants enable row level security;
alter table expense_payments     enable row level security;

-- People
create policy "auth_people_select" on people for select to authenticated using (true);
create policy "auth_people_insert" on people for insert to authenticated with check (true);
create policy "auth_people_update" on people for update to authenticated using (true);
create policy "auth_people_delete" on people for delete to authenticated using (true);

-- Expenses
create policy "auth_expenses_select" on expenses for select to authenticated using (true);
create policy "auth_expenses_insert" on expenses for insert to authenticated with check (true);
create policy "auth_expenses_update" on expenses for update to authenticated using (true);
create policy "auth_expenses_delete" on expenses for delete to authenticated using (true);

-- Participants
create policy "auth_participants_select" on expense_participants for select to authenticated using (true);
create policy "auth_participants_insert" on expense_participants for insert to authenticated with check (true);
create policy "auth_participants_delete" on expense_participants for delete to authenticated using (true);

-- Payments
create policy "auth_payments_select" on expense_payments for select to authenticated using (true);
create policy "auth_payments_insert" on expense_payments for insert to authenticated with check (true);
create policy "auth_payments_delete" on expense_payments for delete to authenticated using (true);
