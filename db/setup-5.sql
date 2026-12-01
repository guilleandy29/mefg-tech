-- =====================================================================
-- MEFG.TECH · Parte 5: "Más vendidos" automático
-- Pegar TODO este archivo en Supabase → SQL Editor → New query → Run.
-- No borra nada. Se puede volver a ejecutar.
--
-- Cada juego suma puntos y la sección del inicio se ordena sola:
--   · 1 punto por cada clic en "Comprar por WhatsApp" (lo cuenta la web)
--   · 5 puntos por cada venta que se registre desde el panel
-- =====================================================================

alter table public.products
  add column if not exists clicks integer not null default 0,
  add column if not exists sales  integer not null default 0;

-- La web (sin iniciar sesión) solo puede sumar 1 clic a un juego visible; no puede tocar nada más
create or replace function public.register_click(pid bigint)
returns void
language sql
security definer
set search_path = public
as $$
  update public.products set clicks = clicks + 1 where id = pid and active;
$$;

-- Solo los administradores pueden sumar o restar ventas (n = 1 o -1)
create or replace function public.add_sale(pid bigint, n integer default 1)
returns integer
language plpgsql
security definer
set search_path = public
as $$
declare total integer;
begin
  if not public.is_admin() then
    raise exception 'Solo los administradores pueden registrar ventas';
  end if;
  update public.products set sales = greatest(0, sales + n) where id = pid returning sales into total;
  return total;
end;
$$;

revoke all on function public.register_click(bigint) from public;
revoke all on function public.add_sale(bigint, integer) from public;
grant execute on function public.register_click(bigint) to anon, authenticated;
grant execute on function public.add_sale(bigint, integer) to authenticated;
