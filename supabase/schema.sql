-- THINGS · banco online (Supabase)
-- Cole tudo no SQL Editor do seu projeto Supabase e clique em "Run".
-- Guarda só apelidos e pontos. Não salve nome completo nem dados pessoais.

create table if not exists public.placares (
  id          bigint generated always as identity primary key,
  created_at  timestamptz not null default now(),
  sessao      text    not null check (char_length(sessao) <= 64),
  jogador     text    not null check (char_length(jogador) between 1 and 40),
  pontos      integer not null check (pontos between 0 and 10000)
);

create table if not exists public.kalebao_hall (
  id          bigint generated always as identity primary key,
  created_at  timestamptz not null default now(),
  jogador     text    not null check (char_length(jogador) between 1 and 40),
  premio      integer not null check (premio between 0 and 1000000),
  acertos     integer not null check (acertos between 0 and 16)
);

-- Segurança (RLS): o site pode LER e INSERIR, mas nunca editar nem apagar.
alter table public.placares     enable row level security;
alter table public.kalebao_hall enable row level security;

drop policy if exists "ler placares"     on public.placares;
drop policy if exists "inserir placares" on public.placares;
drop policy if exists "ler hall"         on public.kalebao_hall;
drop policy if exists "inserir hall"     on public.kalebao_hall;

create policy "ler placares"     on public.placares     for select to anon using (true);
create policy "inserir placares" on public.placares     for insert to anon with check (true);
create policy "ler hall"         on public.kalebao_hall for select to anon using (true);
create policy "inserir hall"     on public.kalebao_hall for insert to anon with check (true);

grant select, insert on public.placares, public.kalebao_hall to anon;
