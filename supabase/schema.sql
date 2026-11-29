-- Aplicado en el proyecto Supabase "DB-pos-grado-pirovano" el 29/11/2026.
create table if not exists public.progresso (
  user_id uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  status jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.progresso enable row level security;
revoke all on public.progresso from anon;
grant select, insert, update, delete on public.progresso to authenticated;
create policy "ver su progreso" on public.progresso for select to authenticated using ((select auth.uid()) = user_id);
create policy "crear su progreso" on public.progresso for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "editar su progreso" on public.progresso for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "borrar su progreso" on public.progresso for delete to authenticated using ((select auth.uid()) = user_id);

-- Función creada por la opción "Enable RLS automatically": no tiene que ser llamable por la API.
revoke execute on function public.rls_auto_enable() from public, anon, authenticated;
