# kingdomofnonsense.com

A tilted wall of old work that tiles forever, plus one small card.

```
npm install
npm run fetch    # pulls the old Squarespace work into ./work (one time)
npm run build    # packs ./work into public/tile.webp, tile@2x.webp, tile.css
npm run dev      # preview at http://localhost:8787
```

**Adding work:** drop images into `./work`, then run `npm run build`. Change `SEED` in
`scripts/build-tile.mjs` to reshuffle the wall, or `COL_W` to make the pieces bigger or smaller.

**Deploying:** same as grainwreck. Push to GitHub and connect the repo to a Cloudflare
Worker (build command: none, since the tiles are committed). Then add kingdomofnonsense.com
as a custom domain on the Worker.
