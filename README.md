# തണലോരം registration site
1. Create a free project at supabase.com. Run `schema.sql` in the SQL Editor.
2. Authentication: turn off new user sign-ups. Add your admin user (email + password), copy its User UID, then run `insert into admins values ('UID');`
3. Put the Project URL and anon (publishable) key in `config.js`. Never put the service_role key there. These replace environment variables (no build step).
4. Deploy: upload this folder to Vercel (`npx vercel --prod`, framework "Other"). Admin is at `/admin`.
5. Custom domain: Vercel project > Settings > Domains, then add the DNS record shown.
6. Poster: replace `assets/thanaloram-original-poster.webp` (1080x1350). Move the photo, name and role in `config.js`.
7. Event details: `config.js` (also update the headings in the HTML and the PDF footer).

Test before sharing: register once, download the poster on Android and iPhone, check /admin, Excel and PDF, then delete the test entry.
