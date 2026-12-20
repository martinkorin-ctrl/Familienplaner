-- Familienplaner: Datenbankschema für Supabase
-- Einfügen im Supabase Dashboard unter SQL Editor, dann "Run".

-- Basis
create table personen (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users(id) on delete set null,
  name text not null,
  rolle text not null default 'elternteil' check (rolle in ('elternteil', 'kind')),
  farbe text default '#4f8cff',
  erstellt_am timestamptz default now()
);

create table kategorien (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  bereich text,
  farbe text default '#888888'
);

-- Planung
create table termine (
  id uuid primary key default gen_random_uuid(),
  titel text not null,
  start timestamptz not null,
  ende timestamptz,
  ganztaegig boolean default false,
  wiederholung text,
  ort text,
  kategorie_id uuid references kategorien(id) on delete set null,
  teilnehmer uuid[] default '{}',
  erstellt_am timestamptz default now()
);

create table aufgaben (
  id uuid primary key default gen_random_uuid(),
  titel text not null,
  faellig_am date,
  zugewiesen_an uuid references personen(id) on delete set null,
  status text not null default 'offen' check (status in ('offen', 'erledigt')),
  kategorie_id uuid references kategorien(id) on delete set null,
  wiederholung text,
  erstellt_am timestamptz default now()
);

create table schulaufgaben (
  id uuid primary key default gen_random_uuid(),
  kind_id uuid references personen(id) on delete cascade,
  fach text,
  beschreibung text not null,
  abgabe_am date,
  erledigt boolean default false,
  erstellt_am timestamptz default now()
);

-- Essen
create table rezepte (
  id uuid primary key default gen_random_uuid(),
  titel text not null,
  portionen int default 4,
  dauer_min int,
  anleitung text,
  tags text[] default '{}',
  bild_url text,
  erstellt_am timestamptz default now()
);

create table rezept_zutaten (
  id uuid primary key default gen_random_uuid(),
  rezept_id uuid not null references rezepte(id) on delete cascade,
  zutat text not null,
  menge numeric,
  einheit text
);

create table essensplan (
  id uuid primary key default gen_random_uuid(),
  datum date not null,
  mahlzeit text not null check (mahlzeit in ('fruehstueck', 'mittag', 'abend')),
  rezept_id uuid references rezepte(id) on delete set null,
  freitext text,
  esser uuid[] default '{}'
);

create table einkaufsartikel (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  menge numeric,
  einheit text,
  abteilung text,
  gekauft boolean default false,
  hinzugefuegt_von uuid references personen(id) on delete set null,
  rezept_id uuid references rezepte(id) on delete set null,
  erstellt_am timestamptz default now()
);

-- Zugriffsschutz (Row Level Security):
-- Nur angemeldete Nutzer dürfen lesen und schreiben.
do $$
declare t text;
begin
  foreach t in array array[
    'personen', 'kategorien', 'termine', 'aufgaben', 'schulaufgaben',
    'rezepte', 'rezept_zutaten', 'essensplan', 'einkaufsartikel'
  ]
  loop
    execute format('alter table %I enable row level security', t);
    execute format(
      'create policy "nur angemeldete nutzer" on %I for all to authenticated using (true) with check (true)',
      t
    );
  end loop;
end $$;

-- Live-Sync zwischen den Handys
alter publication supabase_realtime add table
  einkaufsartikel, essensplan, termine, aufgaben, schulaufgaben;

-- Startkategorien
insert into kategorien (name, bereich, farbe) values
  ('Schule', 'schule', '#f59e0b'),
  ('Haushalt', 'haushalt', '#10b981'),
  ('Freizeit', 'freizeit', '#6366f1'),
  ('Gesundheit', 'gesundheit', '#ef4444'),
  ('Arbeit', 'arbeit', '#64748b');
