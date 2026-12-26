create table staff (email text primary key);
alter table staff enable row level security;
create policy "see own row" on staff for select to authenticated
  using (lower(email) = lower(auth.jwt()->>'email'));

create table records (
  id uuid primary key, name text not null, company text, phone text,
  service text not null, status text not null, start_date date, due_date date,
  fee numeric, handled_by text, notes text, created_at timestamptz not null default now()
);
alter table records enable row level security;
create policy "staff only" on records for all to authenticated
  using (exists (select 1 from staff where lower(email) = lower(auth.jwt()->>'email')))
  with check (exists (select 1 from staff where lower(email) = lower(auth.jwt()->>'email')));

grant select on staff to authenticated;
grant select, insert, update, delete on records to authenticated;

-- Add each team member here:
insert into staff values ('hr@roottooinnovation.com');
