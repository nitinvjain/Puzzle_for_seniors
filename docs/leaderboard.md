# The leaderboard

Off by default, and inert unless the build is given a server. A Fursatganj
built without the two values below never opens a socket: the switch does not
appear in settings and none of the networking code can run.

## 1. Make the table

Create a free project at supabase.com, open the SQL editor, and run this.

```sql
create table public.scores (
  device      text primary key check (char_length(device) between 8 and 64),
  name        text not null check (char_length(name) between 1 and 16),
  xp          integer not null check (xp > 0 and xp <= 5000000),
  updated_at  timestamptz not null default now()
);

create index scores_xp_desc on public.scores (xp desc);

alter table public.scores enable row level security;

-- Anyone may read the ladder.
create policy scores_read on public.scores
  for select to anon using (true);

-- Anyone may add their own row, within the limits the checks impose.
create policy scores_insert on public.scores
  for insert to anon with check (true);

-- And may update one. The checks above apply to updates too, so a score
-- cannot be raised past the ceiling this way either.
create policy scores_update on public.scores
  for update to anon using (true) with check (true);
```

`device` is the primary key on purpose. PostgREST resolves an upsert against
the primary key unless the request names another column, and the app sends
one row per phone rather than one per game finished. With an `id` column as
the key instead, every finished game would have inserted a new row and the
top ten would have filled up with one person's afternoon.

## 2. Build with the keys

From the project's API settings, take the URL and the **anon** (publishable)
key. They are passed in at build time rather than committed, so the repository
stays free of them:

```sh
flutter build apk --release \
  --dart-define=FURSATGANJ_LEADERBOARD_URL=https://xxxxxxxx.supabase.co \
  --dart-define=FURSATGANJ_LEADERBOARD_KEY=eyJhbGciOi...
```

The same two flags work for `flutter run` and for `flutter build web`. Leave
them off and you get the app exactly as it was.

The anon key is not a secret and cannot be one: this app is GPL-3.0, its
source is public, and anything compiled into a client is readable by anyone
holding the APK. What protects the table is the policies above, not the key.

## 3. What is stored

Three columns per phone: a name somebody typed, a points total, and a random
24-character id generated on first use. The id exists so a phone replaces its
own row instead of adding one each time; it is never displayed and never
selected by the app, which reads only `name` and `xp`. Nothing else leaves
the device — not the games played, not the life-story answers, not the
player's name from the greeting.

The name on the ladder is asked for separately from the name in the greeting,
and that is deliberate. The greeting holds whatever the family typed for
whoever is playing. Publishing it because it happened to be there would mean
sending an elderly person's real name to strangers on the strength of
something he never agreed to.

## 4. Cheating

Unfixable, not merely hard. The source is public, so the endpoint and the key
are public, and anyone can post whatever they like within the constraints.
The ceiling of 5,000,000 and the 16-character name limit are the whole of the
defence. If the table does get spoiled, `delete from public.scores;` empties
it and the real scores come back on their own as people finish games.

## 5. Turning it off again

Build without the two flags and the feature disappears from the app. To stop
collecting without rebuilding, drop the policies:

```sql
drop policy scores_insert on public.scores;
drop policy scores_update on public.scores;
```

Reads keep working; nothing new arrives.
