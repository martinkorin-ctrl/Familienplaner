-- Grundrechte für angemeldete Nutzer (Rolle "authenticated").
-- Ohne diese Rechte meldet Supabase "permission denied for table ...",
-- auch wenn die Zugriffsregeln (RLS) aus 0001_basis.sql vorhanden sind.
-- Bereits im Projekt eingespielt.

grant usage on schema public to authenticated;
grant select, insert, update, delete on all tables in schema public to authenticated;
alter default privileges in schema public
  grant select, insert, update, delete on tables to authenticated;
