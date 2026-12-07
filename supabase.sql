-- Table des inscriptions pour le site Grâce, école de danse
create table if not exists public.inscriptions (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  prenom text not null,
  nom text not null,
  date_naissance date not null,
  age int,
  responsable text,
  telephone text not null,
  email text not null,
  disciplines text[] not null,
  formule text not null,
  niveau text,
  jour text,
  message text,
  droit_image boolean default false,
  statut text not null default 'nouvelle'
);

alter table public.inscriptions enable row level security;

-- Le site public peut seulement AJOUTER une inscription (jamais lire, modifier ou supprimer)
create policy "insertion publique" on public.inscriptions
  for insert to anon with check (true);
