# Paravidya Soch Sansthan

Use Node 22+, npm ci and npm run build. Serve dist at the root. The default project in supabase-public.json contains only public client settings. Google sign-in stays disabled unless the project advertises Google as enabled. Preview submissions do not save data.

## Production checklist

1. This is a public source repository. Keep private credentials, hosting metadata and all customer data outside the repository. Do not commit .env files. No deployment is triggered by this repository.
2. The Mumbai Supabase project already has schema.sql applied. For a new project only, run schema.sql once in the SQL editor. Restrict dashboard access to the practice. Enable Google in Authentication > Providers. In Google Cloud create a web OAuth client, register the Supabase callback shown in the provider screen and configure the client ID and secret only in Supabase. Set the production site URL and exact allowed return URL including the final slash. See https://supabase.com/docs/guides/auth/social-login/auth-google
3. Hosting is independent of GitHub. To use another Supabase project override SUPABASE_URL and SUPABASE_PUBLISHABLE_KEY (sb_publishable_ prefix) in the build. Never put client secrets, database passwords or service role keys into the build. Redeploy.
4. Test with two Google accounts using fictional information. Check each can read and delete only their own requests. Check logged-out access is denied. Review prices, spelling, refund and privacy terms before launch. No payment or notification provider is included.
5. Manage requests manually via Supabase Table Editor > consultations. Topic values 0–5 correspond to site order, services 0–2 to written, phone, PDF. Confirm by email and set status to confirmed, completed or cancelled. Restrict retention to the agreed period and remove expired records.
