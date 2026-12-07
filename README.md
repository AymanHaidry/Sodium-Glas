# Skeyedier Glas

A personal cosmos for collecting ideas, memories and files. Each account has a SKYD identity, a profile card, and one or two customisable plots.

## Product

- **400 circular plots** arranged as a tactile constellation with depth, hover response, animated colour and a soft nebula atmosphere.
- **Custom plots:** owners can rename each plot and choose its accent colour. Its permanent Skeyedier plot code remains visible.
- **Objects:** each collection object can contain a note and multiple file attachments, with creation timestamps.
- **Privacy:** objects are private by default and can be shared individually. Public profile cards are separately controlled.
- **Second plot unlock:** a second plot becomes claimable after either 12 collection items or 26 attached files. Each account can own at most two plots.
- **Profile cards:** custom display name, biography, avatar, cover image, accent, atmosphere, typography, links and public visibility.
- **Ownership cards:** premium foil-lit ownership cards, downloadable as shareable PNGs; every account also receives a membership card.
- **Glas Studio:** a downloadable Glas Passport with plot ownership history, Plot Timeline, Recently Deleted with a 30-day restore window, Storage Observatory, Universal Search and session management.
- **Account centre:** email/password controls, data export, account deletion and a shortcut to device sessions.
- **Account identity:** a database trigger assigns each new account a unique SKYD-XXXX public ID and backfills older accounts.

## Stack

- Static HTML, CSS and JavaScript
- Supabase Auth
- Supabase Postgres with Row Level Security
- Private Supabase Storage bucket

## Supabase schema

- profiles: SKYD identity, profile card, public visibility and theme.
- plots: 400 claimable spaces, ownership and plot appearance.
- items: collection objects, text metadata and item-level privacy.
- item_assets: one-to-many file attachments per object.
- activity_events: owner-only event history for plot claims/renames, object creation/renames/privacy, uploads, deletion and restoration.

Items use a `deleted_at` timestamp for recoverable deletion. Session listings are exposed through an owner-scoped `get_my_sessions()` function; the client can revoke all other sessions while preserving the current one.

Database triggers create a profile for every new Auth user and enforce the second-plot unlock. RLS protects profiles, plots, items and attachments. Storage access is checked against the corresponding private/shared item or public profile.

## Authentication setup

The login portal defaults to password sign-in and email-confirmation signup. The email-code selector is hidden for now; its code path remains in the source for possible reactivation. Forgot-password sends a recovery link.

1. In Supabase Auth, set the Site URL to https://skeyedierglas.vercel.app and add it to the allowed redirect URLs.
2. To deliver numeric OTPs, set the relevant Auth email template to include the Supabase token variable {{ .Token }}. A link-only template will not display the six-digit code expected by the app.
3. Configure custom SMTP before opening registration widely; the default email sender has strict rate limits.
4. Enable leaked-password protection in Auth password security settings if using password sign-in.

## Storage and limits

There is no seven-item application cap. Each object can have multiple attachments. Actual uploads and total storage remain subject to the Supabase Free plan's quotas and per-file limits.

## Supabase URL

The current API endpoint is https://kzxnkijlhygejcnxrcut.supabase.co. The project display name is skeyedier-glas. The randomly assigned project reference in the API hostname cannot be renamed on the Free plan. Supabase custom domains are a paid add-on; vanity subdomains also require a paid plan.

## Deploy

The repository's main branch is connected to the Vercel project skeyedier-glas. The public app domain is https://skeyedierglas.vercel.app.
