# TideLine POS — Online Deployment

## Kya Hai
Complete offline-first seafood POS. Ek `index.html` mein app, PWA manifest aur service worker.

## Sab Se Aasan: Netlify Drop (2 minute)
1. https://app.netlify.com/drop kholein
2. Is poore `deploy` folder ko drag & drop karein
3. Aap ko foran live HTTPS URL mil jayega, jaise `https://tide-pos.netlify.app`
4. Mobile Chrome mein kholein → menu → "Add to Home screen"

## Vercel
1. https://vercel.com par account banayein
2. New Project → is folder ko upload/import karein
3. Framework: Other, Output: current folder
4. Deploy

## GitHub Pages
1. Naya repository banayein
2. `index.html`, `sw.js`, `manifest.webmanifest`, `icons/` upload karein
3. Settings → Pages → Branch: main → Save
4. URL: `https://username.github.io/repo/`

## Cloud Sync
1. Supabase project banayein
2. `supabase-setup.sql` SQL Editor mein run karein
3. App → Vault → Cloud Sync mein URL, anon key, Shop ID, passphrase daalein
4. Save & Sync Now

## Notes
- HTTPS zaroori hai PWA aur service worker ke liye. Netlify/Vercel/GitHub Pages sab HTTPS dete hain.
- `file://` se bhi app chalti hai, magar installable PWA nahi banti.
- Passphrase safe rakhein; bhoolne par cloud data decrypt nahi hoga.
