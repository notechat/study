STUDYDUO — setup
1. Create a free Supabase project. Open SQL Editor and run schema.sql once.
2. Authentication > Users: create two users with email and password, confirmed. Disable public signups in Authentication settings.
3. Copy both user UUIDs. Run the commented INSERT at the bottom of schema.sql separately, removing the -- and replacing UUIDs and names.
4. Project settings / Connect: copy project URL and publishable (or anon) key into config.js. Never use service_role or secret key.
5. Upload index.html, style.css, script.js and config.js to a GitHub repository. Settings > Pages > Deploy from branch > main / root. Open the published URL on both devices.
6. Log in with different accounts. Start a timer on one device and verify the other updates. Pause, reload, and verify XP persists.
Notes: 1 minute = 1 XP. Daily reset uses IST; lifetime levels persist. Pause and finish both save the current segment; resume starts a new segment using the selected mode. Countdown sessions are capped at their selected duration even if closed; stopwatch sessions keep counting until stopped. Timers cannot prove actual studying. This starter does not include calls, notifications, synchronized starts, bonus XP, or streaks. History query is limited by Supabase API row limits; for long-term use add pagination or server aggregation. No live backend testing was performed.

NOTES UPDATE FOR EXISTING USERS: Run notes-upgrade.sql in your existing Supabase SQL Editor. Do NOT rerun schema.sql. Replace index.html, style.css and script.js on your website. Keep config.js. Notes show the latest 200 entries, support four colors, and can be deleted by their author. Both approved members can read them. Live updates use Supabase Realtime with periodic refresh fallback.
