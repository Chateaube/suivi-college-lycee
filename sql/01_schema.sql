-- Suivi des programmes · collège-lycée Chateaubriand
-- À coller dans Supabase › SQL Editor › New query, puis « Run ». Peut être relancé sans risque.

create table if not exists public.classes (
  id            text primary key,
  libelle       text not null,
  ordre         int  not null default 0,
  rentree       date not null default '2026-09-01',
  fin_programme date not null
);

create table if not exists public.matieres (
  id         uuid primary key default gen_random_uuid(),
  classe_id  text not null references public.classes(id) on delete cascade on update cascade,
  nom        text not null,
  professeur text not null default '',
  ordre      int  not null default 0
);

create table if not exists public.chapitres (
  id         uuid primary key default gen_random_uuid(),
  matiere_id uuid not null references public.matieres(id) on delete cascade,
  titre      text not null,
  detail     text not null default '',
  semaines   numeric not null default 1 check (semaines > 0),
  ordre      int  not null default 0,
  etat       text not null default 'a_faire' check (etat in ('a_faire', 'en_cours', 'termine')),
  termine_le date,
  maj_le     timestamptz not null default now(),
  maj_par    text not null default ''
);

create table if not exists public.vacances (
  debut date not null,
  fin   date not null,
  nom   text not null,
  primary key (debut, fin)
);

-- petite table lue par la tâche automatique qui empêche la mise en pause du projet gratuit
create table if not exists public.veille (
  id int primary key,
  vu timestamptz not null default now()
);
insert into public.veille (id) values (1) on conflict do nothing;

create index if not exists matieres_classe on public.matieres (classe_id);
create index if not exists chapitres_matiere on public.chapitres (matiere_id);

-- date et auteur de chaque modification d'un chapitre, remplis automatiquement
create or replace function public.chapitre_maj() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  new.maj_le := now();
  new.maj_par := coalesce(auth.jwt() ->> 'email', '');
  if new.etat = 'termine' and new.termine_le is null then
    new.termine_le := current_date;
  elsif new.etat <> 'termine' then
    new.termine_le := null;
  end if;
  return new;
end $$;

drop trigger if exists chapitre_maj on public.chapitres;
create trigger chapitre_maj before insert or update on public.chapitres
  for each row execute function public.chapitre_maj();

-- accès : seulement les comptes créés par la direction (inscriptions publiques désactivées)
alter table public.classes   enable row level security;
alter table public.matieres  enable row level security;
alter table public.chapitres enable row level security;
alter table public.vacances  enable row level security;
alter table public.veille    enable row level security;

drop policy if exists connectes on public.classes;
drop policy if exists connectes on public.matieres;
drop policy if exists connectes on public.chapitres;
drop policy if exists connectes on public.vacances;
drop policy if exists lecture_veille on public.veille;
create policy connectes on public.classes   for all to authenticated using (true) with check (true);
create policy connectes on public.matieres  for all to authenticated using (true) with check (true);
create policy connectes on public.chapitres for all to authenticated using (true) with check (true);
create policy connectes on public.vacances  for all to authenticated using (true) with check (true);
create policy lecture_veille on public.veille for select to anon, authenticated using (true);

grant select on public.veille to anon;
grant select, insert, update, delete on public.classes, public.matieres, public.chapitres, public.vacances
  to authenticated;
