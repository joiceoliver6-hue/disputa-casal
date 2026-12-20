-- Disputa do casal: tabelas e regras de segurança
-- Cole tudo no Supabase em: SQL Editor → New query → Run

-- Um registro por jogador (p1 = rosa, p2 = azul)
create table if not exists public.jogadores (
  user_id  uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  slot     text not null unique check (slot in ('p1','p2')),
  nome     text not null default '',
  marcados integer[] not null default '{}',
  datas    jsonb not null default '{}',
  desde    bigint not null default 0
);

-- Configurações do casal: prazo final e prêmios de cada mês
create table if not exists public.config (
  id      integer primary key check (id = 1),
  prazo   text,
  premios jsonb not null default '{}'
);

alter table public.jogadores enable row level security;
alter table public.config    enable row level security;

-- Quem está logado vê os dois jogadores
create policy "ver jogadores" on public.jogadores
  for select to authenticated using (true);

-- Cada pessoa só cria e altera o PRÓPRIO registro
create policy "criar o proprio" on public.jogadores
  for insert to authenticated with check (user_id = auth.uid());
create policy "alterar o proprio" on public.jogadores
  for update to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());

-- Os dois podem ver e alterar o prazo e os prêmios
create policy "ver config" on public.config
  for select to authenticated using (true);
create policy "criar config" on public.config
  for insert to authenticated with check (id = 1);
create policy "alterar config" on public.config
  for update to authenticated using (id = 1) with check (id = 1);

-- Atualização em tempo real (o que um marca, o outro vê na hora)
alter publication supabase_realtime add table public.jogadores;
alter publication supabase_realtime add table public.config;
