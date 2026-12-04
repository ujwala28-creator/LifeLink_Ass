# LifeLink Assignment 12 — Setup guide

## Pages included
- `index.html` — Home page and business problem
- `find.html` — Donor directory and filters
- `register.html` — Account and donor registration
- `login.html` — Email/password login
- `dashboard.html` — User dashboard
- `requests.html` — Blood request form

## Enable real authentication and database
The code is prepared for Supabase Auth and PostgreSQL, but it is NOT connected to a live database until you add your own project credentials.

1. Create a project at https://supabase.com/.
2. In Project Settings → API, copy the Project URL and anon/publishable key.
3. Paste those two public values into `config.js` (supabaseUrl and supabaseAnonKey).
4. In Supabase SQL Editor, run all of `supabase-schema.sql`.
5. In Authentication → URL Configuration, add your deployed Vercel URL as the Site URL.
6. Commit and deploy again.

Never put the Supabase service_role key in browser code, GitHub or this ZIP. The anon key is public by design; database access is restricted by Row Level Security.

## Demo mode
When config.js is blank, the site shows fictional donor profiles and saves demo requests only in the current browser. It deliberately does not save passwords or claim to provide real authentication.

## Email / SMS / API
Supabase Auth and the Supabase database client are the API integration included in this package. Email notifications need an EmailJS account and configured service/template credentials. SMS requires a provider account and a secure server-side function. No email/SMS delivery is active without those credentials.

## Vercel
Import `ujwala28-creator/blood-donor-finder` into Vercel, choose Framework Preset: Other, leave Build Command empty and use `.` as the output directory. Deploy to Production and make sure Deployment Protection is off for the public production URL. This ZIP is a prepared package; it is not yet pushed to the GitHub repository or deployed.

## Test
Run `python -m unittest discover -s tests -v`.
