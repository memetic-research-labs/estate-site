# estate.mrl.lol — published manual

Generated from the hub: `mrl-engineering-hub` → `docs/manual/` (from `main`).
Never edit content here — fix the source, re-run `sync.sh`, push; the
`deploy → Pages` workflow (wrangler, house pattern from statutes-corpus-demo-web)
publishes to Cloudflare Pages, project `estate-site`. TLS and the
`estate.mrl.lol` custom domain are Cloudflare-native, like every other
estate web property. The workflow no-ops green while the repo secret
`CLOUDFLARE_API_TOKEN` is absent — a green run with the deploy step SKIPPED
means nothing shipped; see demo-web docs/OPS.md for the contract this mirrors.
