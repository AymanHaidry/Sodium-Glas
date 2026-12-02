# Skeyedier Glas
A rebuild of Sodium Glas into a personal spatial universe.

## Product model
- Planet: any digital object — notes, links, photos, documents, memories, projects, collections, and future types.
- System: a sun and related planets.
- Constellation: related systems.
- Galaxy: related constellations.
- Association: a relationship between independent galaxies. Galaxies are associated, never structurally linked.
- Time travel: inspect saved universe snapshots and the events that shaped the universe.

The universe starts empty. The user decides how it grows; Glas should assist without imposing a folder tree.

## Stack
Static HTML/CSS/JavaScript on Vercel; Supabase Auth, Postgres with owner-scoped RLS, and private Storage. No service-role key in browser code.

## Configure Supabase
1. Select or create the intended Supabase project.
2. Apply the migration in supabase/migrations/20261202000000_skeyedier_glas.sql in its SQL Editor.
3. Set supabaseUrl and supabasePublishableKey in config.js. Only the publishable key belongs in browser code.
4. Add the deployed URL to Supabase Auth URL Configuration and allowed redirect URLs.
5. Test sign-up, email confirmation, sign-in, and cross-user isolation.

Until configured, Explore a local demo uses browser local storage only; it is not cloud-backed.

## Deployment
Vercel project glas.sodium is connected to this repository. Review the rebuild branch deployment before merging to main; existing production domains remain attached to the same project.
