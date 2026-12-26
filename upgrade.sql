alter table records
  add column if not exists email text,
  add column if not exists address text,
  add column if not exists gstin text,
  add column if not exists pan text,
  add column if not exists paid text not null default 'Unpaid';
