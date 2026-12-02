# Gather — Prayer game

A mobile-first installable web app for friendly prayer movement games with 2–6 people. It includes room codes, rounds, a live scoreboard, tap counting, optional on-device camera movement sensing, local room persistence, and an optional Supabase database/realtime connection.

## Run it

Serve this folder from a local web server (camera access requires HTTPS or `localhost`). For a quick preview, use `python -m http.server 8000`, then open `http://localhost:8000`. On iOS Safari or Android Chrome, use **Add to Home Screen**.

## Multiplayer database setup

The game works in offline/local demo mode. For rooms shared between devices, create a Supabase project, run `supabase-schema.sql` in its SQL editor, then configure the app with the project URL and publishable key in local storage. Never use a `service_role` or secret key in the browser.

The starter database policies permit anonymous room reads and writes. Room codes, names, and scores are therefore visible to anyone with the project API URL. Use a dedicated project and avoid private information in player names. For public production use, add server-side membership validation and rate limits.

## Counting

Tap **Count a prayer** for reliable manual counting. Optional camera mode compares broad image changes on-device and increments after repeated movement. It is a lightweight prototype, not hand-pose recognition. Camera frames are not stored or uploaded; camera access requires HTTPS or localhost and permission.

## Files

- `index.html` — app UI and game logic
- `manifest.json`, `sw.js`, `icon.svg` — installable PWA shell
- `supabase-schema.sql` — room database and realtime publication
