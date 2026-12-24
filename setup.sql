create table public.admins(user_id uuid primary key references auth.users on delete cascade);
alter table public.admins enable row level security;
create function public.is_admin() returns boolean language sql security definer stable
set search_path='' as $$ select exists(select 1 from public.admins where user_id=auth.uid()) $$;

create table public.products(
 id bigint generated always as identity primary key,
 name text not null check(length(trim(name)) between 1 and 80),
 description text not null default '' check(length(description)<=300),
 category text not null check(category in('Tea','Coffee','Specials','Snacks')),
 price numeric(8,2) not null check(price>=0),
 image_url text,
 created_at timestamptz not null default now());
alter table public.products enable row level security;
create policy "anyone reads" on public.products for select using(true);
create policy "admins write" on public.products for all to authenticated
 using(public.is_admin()) with check(public.is_admin());

insert into storage.buckets(id,name,public,file_size_limit,allowed_mime_types)
values('menu','menu',true,3145728,array['image/jpeg','image/png','image/webp']);
create policy "admins manage images" on storage.objects for all to authenticated
 using(bucket_id='menu' and public.is_admin()) with check(bucket_id='menu' and public.is_admin());

insert into public.products(category,name,description,price) values
('Tea','Masala Chai','Traditional spiced tea with rich aroma.',8),
('Coffee','Iced Coffee','Chilled coffee with smooth taste.',12),
('Coffee','Cappuccino','Classic coffee with creamy froth.',14),
('Coffee','Chocolate','Rich and indulgent chocolate drink.',16),
('Tea','Lemon Tea','Refreshing tea with zesty lemon.',10),
('Specials','Red Velvet','A unique blend of velvet flavour.',18),
('Snacks','French Fries','Crispy golden fries.',12),
('Snacks','Chicken Bites','Crispy chicken bites.',18);
