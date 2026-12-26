create table if not exists invoices (
  id uuid primary key default gen_random_uuid(),
  number text not null unique check (char_length(number) <= 16),
  invoice_date date not null, data jsonb not null,
  cancelled boolean not null default false,
  created_at timestamptz not null default now()
);
alter table invoices enable row level security;
drop policy if exists "staff only" on invoices;
create policy "staff only" on invoices for all to authenticated
  using (exists (select 1 from staff where lower(email) = lower(auth.jwt()->>'email')))
  with check (exists (select 1 from staff where lower(email) = lower(auth.jwt()->>'email')));
revoke all on invoices from anon, authenticated;
grant select, insert on invoices to authenticated;
grant update (cancelled) on invoices to authenticated;
