# Skeyedier Glas

A quiet, cosmic place to collect the things that matter. Skeyedier Glas gives each account its own spaces and lets every item be private or shared.

## The experience

- **400 spaces:** a tactile, isometric constellation. Claim an available space and open its collection.
- **Your collection:** add as many notes and files as your storage quota allows. There is no seven-item cap in the app.
- **Privacy by item:** new items are private by default. Owners can share an individual item or make it private again.
- **Mobile-ready:** responsive layouts, larger touch targets, clear states and reduced-motion support.

## Stack

- Static HTML, CSS and JavaScript
- Supabase Auth for email/password accounts
- Supabase Postgres with Row Level Security
- Supabase Storage in a private bucket

## Supabase setup

The production project is `skeyedier-glas` in Mumbai. The browser uses only the Supabase publishable key. Do not put a service-role or secret key in frontend code.

The database contains:

- `plots`: the 400 claimable spaces and their owners
- `items`: collection entries, file paths and per-item privacy

Storage bucket `vault-assets` is private. Storage policies allow users to manage files in their own folder and allow reads only when the corresponding item is shared or belongs to the signed-in owner. Table and Storage RLS enforce ownership independently of the UI.

### Account setup

1. Enable Email sign-in in Supabase Auth.
2. Configure the site URL and redirect URLs for the deployed Vercel domain.
3. Set the Supabase Auth **Site URL** to `https://skeyedierglas.vercel.app` and add that same URL to the allowed Redirect URLs. The signup flow redirects confirmation back to this domain.\n4. For reliable confirmation emails at scale, configure a custom SMTP provider. Supabase's default email service is rate-limited.
4. Deploy this repository to Vercel. No server-side secret is required by the static client.

## Storage and limits

There is **no application-level seven-item limit**. Each account can create as many item records as it needs, subject to the storage provider's actual project quota, upload limits and fair-use restrictions. The Free plan is not literally unlimited storage.

## Security notes

- Passwords are handled by Supabase Auth; the old plaintext-password table and localStorage authentication have been retired.
- RLS protects plot ownership, item ownership and private files.
- Public/shared items are readable by visitors; private items are visible only to their owner.
- The old public admin page no longer grants permissions. Database policies are the authority.

## Deploy

Connect this GitHub repository to Vercel and deploy the `main` branch. Set the correct production Site URL and redirect URLs in Supabase Auth before inviting users.
