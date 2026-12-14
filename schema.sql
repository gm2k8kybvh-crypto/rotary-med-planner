-- Run once in a new project. No real military data without approval.
create table public.profiles(id uuid primary key references auth.users(id) on delete cascade, display_name text not null, role text not null default 'member' check(role in ('member','admin')));
create table public.planning(user_id uuid references public.profiles(id) on delete cascade, day date not null, kind text not null, status text not null, primary key(user_id,day,kind), check(kind='availability' and status in ('BVC','112','C','R','FMN','OPS','AMS','RM','unknown')));
create function public.is_member() returns boolean language sql stable security definer set search_path='' as $$select exists(select 1 from public.profiles where id=auth.uid())$$;
create function public.is_admin() returns boolean language sql stable security definer set search_path='' as $$select exists(select 1 from public.profiles where id=auth.uid() and role='admin')$$;
revoke all on function public.is_member() from public; revoke all on function public.is_admin() from public;
grant execute on function public.is_member(),public.is_admin() to authenticated;
alter table public.profiles enable row level security; alter table public.planning enable row level security;
create policy profile_read on public.profiles for select to authenticated using(public.is_member());
create policy planning_read on public.planning for select to authenticated using(public.is_member());
create policy planning_insert on public.planning for insert to authenticated with check(public.is_admin() or (public.is_member() and user_id=auth.uid() and kind='availability'));
create policy planning_update on public.planning for update to authenticated using(public.is_admin() or (public.is_member() and user_id=auth.uid() and kind='availability')) with check(public.is_admin() or (public.is_member() and user_id=auth.uid() and kind='availability'));
alter publication supabase_realtime add table public.planning;
