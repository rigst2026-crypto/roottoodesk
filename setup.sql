create table if not exists staff (email text primary key);
create table if not exists records (
  id uuid primary key, name text not null, company text, phone text,
  service text not null, status text not null, start_date date, due_date date,
  fee numeric, handled_by text, notes text, created_at timestamptz not null default now()
);
alter table records
  add column if not exists email text,
  add column if not exists address text,
  add column if not exists gstin text,
  add column if not exists pan text,
  add column if not exists paid text not null default 'Unpaid';

alter table staff enable row level security;
alter table records enable row level security;

drop policy if exists "see own row" on staff;
create policy "see own row" on staff for select to authenticated
  using (lower(email) = lower(auth.jwt()->>'email'));
drop policy if exists "staff only" on records;
create policy "staff only" on records for all to authenticated
  using (exists (select 1 from staff where lower(email) = lower(auth.jwt()->>'email')))
  with check (exists (select 1 from staff where lower(email) = lower(auth.jwt()->>'email')));

grant select on staff to authenticated;
grant select, insert, update, delete on records to authenticated;

insert into staff values ('hr@roottooinnovation.com') on conflict do nothing;

-- Check: only "see own row" and "staff only" should be listed
select tablename, policyname, roles from pg_policies where tablename in ('staff','records');
