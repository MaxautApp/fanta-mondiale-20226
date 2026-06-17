-- ============================================================
--  Fanta Mondiale 2026 — schema del database (Supabase / PostgreSQL)
--  Copia TUTTO questo testo e incollalo nel "SQL Editor" di Supabase,
--  poi premi "Run". Crea le 3 tabelle e i permessi necessari.
-- ============================================================

-- 1) PARTECIPANTI: nome + PIN di 4 cifre (impostato al primo accesso)
create table if not exists players (
  name text primary key,
  pin  text
);

-- 2) PARTITE
create table if not exists matches (
  id        uuid primary key default gen_random_uuid(),
  home      text not null,
  away      text not null,
  kickoff   timestamptz,        -- calcio d'inizio: a quest'ora i pronostici si bloccano
  fh        int,                -- gol finali casa
  fa        int,                -- gol finali trasferta
  settled   boolean not null default false,
  created_at timestamptz not null default now()
);

-- 3) PRONOSTICI: uno per (partita, partecipante)
create table if not exists predictions (
  match_id   uuid not null references matches(id) on delete cascade,
  player     text not null,
  h          int,
  a          int,
  updated_at timestamptz not null default now(),
  primary key (match_id, player)
);

-- 4) VINCITORE MONDIALE: la squadra che ogni partecipante indica come campione
create table if not exists champion_picks (
  player     text primary key,
  team       text,
  updated_at timestamptz not null default now()
);

-- 5) IMPOSTAZIONI: valori globali del torneo (es. la squadra campione effettiva)
create table if not exists settings (
  key   text primary key,
  value text
);

-- ------------------------------------------------------------
--  Permessi (Row Level Security).
--  È un gioco privato fra amici raggiungibile solo da chi ha il link:
--  consentiamo lettura/scrittura con la chiave pubblica "anon".
--  (La protezione "fine" è il PIN gestito dall'app.)
-- ------------------------------------------------------------
alter table players        enable row level security;
alter table matches        enable row level security;
alter table predictions    enable row level security;
alter table champion_picks enable row level security;
alter table settings       enable row level security;

-- una sola policy permissiva per tabella (lettura + scrittura)
drop policy if exists p_players     on players;
drop policy if exists p_matches     on matches;
drop policy if exists p_predictions on predictions;
drop policy if exists p_champion    on champion_picks;
drop policy if exists p_settings    on settings;

create policy p_players     on players        for all using (true) with check (true);
create policy p_matches     on matches        for all using (true) with check (true);
create policy p_predictions on predictions    for all using (true) with check (true);
create policy p_champion    on champion_picks for all using (true) with check (true);
create policy p_settings    on settings       for all using (true) with check (true);

-- abilita gli aggiornamenti in tempo reale (Realtime)
-- (blocco sicuro da rieseguire: aggiunge le tabelle solo se mancano)
do $$
declare t text;
begin
  foreach t in array array['matches','predictions','players','champion_picks','settings'] loop
    if not exists (select 1 from pg_publication_tables where pubname = 'supabase_realtime' and schemaname = 'public' and tablename = t) then
      execute format('alter publication supabase_realtime add table %I', t);
    end if;
  end loop;
end $$;
