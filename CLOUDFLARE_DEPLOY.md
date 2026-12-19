# Iraqi Marketplace — Cloudflare deployment

This branch contains the Cloudflare Workers adaptation. The original `main` branch is unchanged.

## Bindings
- D1: `DB` -> `iraqi-marketplace-db`
- R2: `IMAGES` -> `iraqi-marketplace-images`
- Static assets: `ASSETS` -> `public/`

## Before deployment
1. Run the D1 migration: `npx wrangler d1 migrations apply iraqi-marketplace-db --remote`.
2. Add Worker secret `ADMIN_PASSWORD` using a new, unique password (do not reuse the local default).
3. Deploy this branch with Wrangler.
4. Verify `/api/admin/health`, the public listing page, user registration/login, image upload, and the admin panel.

## Safely import sample listings into an existing D1 database

Do not paste the long SQL file into the D1 web console. From a local checkout of this branch:

1. Install Node.js LTS if it is not already installed.
2. Download/extract this branch, or open its existing local project folder.
3. Open a terminal in the project root and authenticate Wrangler with `npx wrangler login` if prompted.
4. Run `import_sample_listings.bat` on Windows, or run this command directly:

   `npx wrangler d1 execute iraqi-marketplace-db --remote --file=migrations/0002_seed_sample_listings.sql`

The SQL uses `INSERT OR IGNORE` and stable IDs, so rerunning it skips rows already present rather than duplicating them. It does not delete or reset existing data. The migration imports the 3 original sample listings and 30 display-only demo listings; it does not create demo accounts.

After the command completes, verify in the D1 Console:

```sql
SELECT COUNT(*) AS total_ads FROM properties;
```

If the database contained only the one original listing before import, the expected total is 33. If the result differs, stop and inspect the output before rerunning anything.

## Demo content
- Demo logins are intentionally not imported or enabled.
- The source `data/db.json` contains three sample listings with no images.
- `add_demo_data.js` defines thirty further sample listings and creates thirty insecure sample accounts. Do not run that script on production.
- Import the thirty listings only after loading their images into R2 under `uploads/market-demo-01.jpg` through `uploads/market-demo-30.jpg`. The sample accounts must remain disabled/not imported.

## Notes
- User passwords are stored using PBKDF2-SHA-256; sessions are persisted in D1 and expire after seven days.
- Uploaded images are written to R2 and served through the Worker; the bucket can remain private.
- Add rate limiting, abuse controls, phone verification, backups, and privacy/terms pages before broad public launch.
