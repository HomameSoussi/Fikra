# Fikra ﻑ — microlearning feed (MVP)

A mobile-first, **Darija-native** microlearning web app: a TikTok-style vertical
feed of bite-sized **idea cards** with a *guess-then-reveal* mechanic and daily
streaks. The differentiator vs. Arabic book-summary apps (Wajeez, Akhdar,
Abjjad): Darija-first + a gamified social feed + original short idea-cards
(**not** book summaries).

This MVP tests one hypothesis: *will Maghreb users engage with a Darija-first,
gamified knowledge feed?* The answer lives in the **`interactions`** table.

## Stack

- **Next.js 14** (App Router, TypeScript)
- **Tailwind CSS**
- **Supabase** (Postgres + Auth magic links + Row Level Security)
- Deploy target: **Vercel**
- i18n: a lightweight dictionary + locale switcher (no heavy library)

## Languages (from day one)

Four locales with a header switcher: **Darija (latin, `ary`, default)**,
**Arabic (MSA, `ar`, RTL)**, **French (`fr`)**, **English (`en`)**. UI strings
live in `src/i18n/dictionaries.ts`; RTL is handled when locale = `ar`.

## Getting started

### 1. Install

```bash
npm install
```

### 2. Create a Supabase project & apply the schema

In the Supabase dashboard → **SQL Editor**, run, in order:

1. `supabase/migrations/0001_init.sql` — tables, RLS, streak function, signup trigger
2. `supabase/seed.sql` — ~20 idea cards across topics, in all 4 locales

> Email auth is on by default in Supabase. For local magic links, set the
> **Site URL** and add your callback to **Redirect URLs** under
> Authentication → URL Configuration (e.g. `http://localhost:3000/auth/callback`
> and `https://your-app.vercel.app/auth/callback`).

### 3. Environment variables

Copy `.env.local.example` → `.env.local` and fill in:

```
NEXT_PUBLIC_SUPABASE_URL=...
NEXT_PUBLIC_SUPABASE_ANON_KEY=...
NEXT_PUBLIC_SITE_URL=http://localhost:3000
```

### 4. Run

```bash
npm run dev
```

Open http://localhost:3000 → you'll be sent to `/login`. Sign in with a magic
link, then swipe the feed.

## Deploy to Vercel

1. Import the repo into Vercel.
2. Add the three env vars above (use your Vercel URL for `NEXT_PUBLIC_SITE_URL`).
3. Deploy, then add `https://<your-app>.vercel.app/auth/callback` to the
   Supabase **Redirect URLs**.

## Data model

| Table          | Purpose                                                        |
| -------------- | ------------------------------------------------------------- |
| `cards`        | Idea cards — `teaser`/`reveal` as per-locale `jsonb`          |
| `profiles`     | Extends `auth.users`; holds `locale`, `streak_count`, dates   |
| `interactions` | Engagement log — the data that validates the hypothesis       |

`guess_type` ∈ `number | multiple_choice | reveal_only`. For `multiple_choice`,
`guess_answer` stores the **0-based index** of the correct option; for `number`
it stores the numeric answer.

### Interactions logged

`viewed` (card enters viewport), `guessed` (+ `guess_value`), `revealed`,
`voted_useful`, `voted_inspiring`. All writes go through the
`log_interaction()` SQL function, which also updates the daily streak
atomically.

### Streak rule

On the first interaction of a calendar day: if `last_active_date` was yesterday
→ `streak_count += 1`; if older → reset to `1`; same day → unchanged.

## What's intentionally out of scope

Payments, AI content generation, social graph/leaderboards, push notifications,
native app, admin CMS. Cards are seeded manually for now.

## The point

After ~2 weeks of real Maghreb users, the `interactions` table answers the only
question that matters: do people in Darija actually engage (revealed/voted per
session, day-2 return)? That decides whether to build the AI content pipeline
and the Gulf paid tier — not before.
