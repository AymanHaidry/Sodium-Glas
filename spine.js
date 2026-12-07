/* Skeyedier Glas client utilities.
   Authentication and ownership are enforced by Supabase Auth + database RLS.
   Never store passwords or trust localStorage for identity or permissions. */
const Skeyedier = {
  client: () => window.supabase?.createClient(
    'https://kzxnkijlhygejcnxrcut.supabase.co',
    'sb_publishable_tY7FVMvGgte-oEzc_AfJCg_DfZp5THt'
  )
};
