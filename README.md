# Never Miss · landing page

Static landing page for the Never Miss Android app (`com.matrabhed.nevermiss`), served by GitHub Pages:
**https://ahaariyan.github.io/NeverMiss-Landing-Page/**

Plain HTML/CSS, no build step. Fonts (Bricolage Grotesque, Plus Jakarta Sans, OFL) are self-hosted in `assets/fonts`.
All artwork is drawn in HTML/CSS/SVG from the app's real screens and copy: no screenshots, no people.

## The one place to change things: `config.js`
- `playUrl`: empty means every button says "Coming soon to Google Play". Paste the Play listing URL and every
  button becomes a real "Get it on Google Play" badge (utm_* tags on the visit are passed to Play as the referrer).
- `name`: the store name. Rename the whole site with `./rename.sh "New Name"`, then re-render the share image:
  `"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless=new --hide-scrollbars --allow-file-access-from-files --window-size=1200,630 --screenshot=assets/og.png "file://$PWD/tools/og.html"`

## Custom domain (to-do, owner)
Suggested: `nevermiss.matrabhed.com` (or the final name's subdomain).
1. DNS: CNAME `nevermiss` -> `ahaariyan.github.io`.
2. Add a `CNAME` file containing the domain, and set it in repo Settings -> Pages; turn on HTTPS.
3. Replace `https://ahaariyan.github.io/NeverMiss-Landing-Page/` with the new URL in `index.html` (canonical, og:url,
   og:image, twitter:image, JSON-LD), `robots.txt` and `sitemap.xml`, then submit the sitemap in Search Console.

## Rules this page follows
Claims only what the app's code does (checked against `NeverMiss/Android` at commit 5ac6c04). Update the page before
a feature it mentions changes. Privacy policy: https://ahaariyan.github.io/NeverMiss-Privacy-Policy/
