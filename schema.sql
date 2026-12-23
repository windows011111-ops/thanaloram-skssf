create table registrations(
 id bigint generated always as identity primary key,
 reg_id text generated always as ('TH-'||lpad(id::text,4,'0')) stored,
 full_name text not null check(length(trim(full_name)) between 1 and 60),
 whatsapp_number text not null check(whatsapp_number ~ '^\+91[6-9][0-9]{9}$'),
 membership_number text not null check(membership_number ~ '^[A-Za-z0-9/-]{1,30}$'),
 organization_role text not null check(organization_role in ('President','Vice President','General Secretary','Working Secretary','Joint Secretary','Treasurer')),
 created_at timestamptz not null default now());
create unique index on registrations(upper(membership_number));
create table admins(user_id uuid primary key references auth.users);
alter table registrations enable row level security;
alter table admins enable row level security;
create function is_admin() returns boolean language sql security definer set search_path=public as
$$ select exists(select 1 from admins where user_id=auth.uid()) $$;
create policy r on registrations for select to authenticated using(is_admin());
create policy d on registrations for delete to authenticated using(is_admin());
-- public can only register through this function (max 30 per minute overall)
create function register(p_name text,p_phone text,p_member text,p_role text) returns text
language plpgsql security definer set search_path=public as $$
declare r text; begin
 if (select count(*) from registrations where created_at>now()-interval '1 minute')>=30 then raise 'busy'; end if;
 insert into registrations(full_name,whatsapp_number,membership_number,organization_role)
 values(trim(p_name),p_phone,p_member,p_role) returning reg_id into r;
 return r; end $$;
