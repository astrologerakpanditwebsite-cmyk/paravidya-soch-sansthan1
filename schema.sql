begin;
create table public.consultations (
 id uuid default gen_random_uuid() primary key,
 user_id uuid not null default auth.uid() references auth.users on delete cascade,
 created_at timestamptz default now() not null,
 full_name text not null check(length(trim(full_name)) between 1 and 100),
 phone text check(phone is null or phone ~ '^[+]?[0-9]{7,15}$'),
 email text not null default (auth.jwt()->>'email'),
 dob date check(dob between '1900-01-01' and current_date),
 birth_time time, birth_place text check(length(birth_place)<=120),
 topic integer not null check(topic between 0 and 5),
 service integer not null check(service between 0 and 2),
 language text not null check(language in ('en','hi')),
 question text not null check(length(trim(question)) between 1 and 1000),
 consent boolean not null check(consent),
 status text default 'requested' not null check(status in ('requested','confirmed','completed','cancelled')),
 check(service<>1 or phone is not null)
);
alter table public.consultations enable row level security;
revoke all on public.consultations from anon,authenticated,public;
grant select,delete on public.consultations to authenticated;
grant insert(full_name,phone,dob,birth_time,birth_place,topic,service,language,question,consent) on public.consultations to authenticated;
create policy own_read on public.consultations for select to authenticated using ((select auth.uid())=user_id);
create policy own_insert on public.consultations for insert to authenticated with check ((select auth.uid())=user_id);
create policy own_remove on public.consultations for delete to authenticated using ((select auth.uid())=user_id);
create index on public.consultations(user_id);
commit;
