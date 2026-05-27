create extension if not exists pgcrypto;

create table if not exists public.movies (
  id uuid primary key default gen_random_uuid(),
  tmdb_id bigint not null unique,
  imdb_id text,
  title text not null,
  year text,
  poster_url text,
  overview text,
  genre_ids jsonb not null default '[]'::jsonb,
  created_by text,
  created_at timestamptz not null default now()
);

alter table public.movies
add column if not exists genre_ids jsonb not null default '[]'::jsonb;

create table if not exists public.ratings (
  movie_id uuid not null references public.movies(id) on delete cascade,
  user_name text not null check (user_name in ('Yeli', 'Sergio')),
  rating numeric(2,1) not null default 0 check (rating >= 0 and rating <= 5),
  updated_at timestamptz not null default now(),
  primary key (movie_id, user_name)
);

alter table public.movies enable row level security;
alter table public.ratings enable row level security;

drop policy if exists "Movie Night read movies" on public.movies;
drop policy if exists "Movie Night write movies" on public.movies;
drop policy if exists "Movie Night update movies" on public.movies;
drop policy if exists "Movie Night delete movies" on public.movies;
drop policy if exists "Movie Night read ratings" on public.ratings;
drop policy if exists "Movie Night write ratings" on public.ratings;
drop policy if exists "Movie Night update ratings" on public.ratings;
drop policy if exists "Movie Night delete ratings" on public.ratings;

create policy "Movie Night read movies"
on public.movies for select
to anon
using (true);

create policy "Movie Night write movies"
on public.movies for insert
to anon
with check (true);

create policy "Movie Night update movies"
on public.movies for update
to anon
using (true)
with check (true);

create policy "Movie Night delete movies"
on public.movies for delete
to anon
using (true);

create policy "Movie Night read ratings"
on public.ratings for select
to anon
using (true);

create policy "Movie Night write ratings"
on public.ratings for insert
to anon
with check (true);

create policy "Movie Night update ratings"
on public.ratings for update
to anon
using (true)
with check (true);

create policy "Movie Night delete ratings"
on public.ratings for delete
to anon
using (true);

grant usage on schema public to anon;
grant select, insert, update, delete on public.movies to anon;
grant select, insert, update, delete on public.ratings to anon;
