# Diamond Anyanwu — 2026 Year in Review

A Spotify Wrapped-style interactive story of Diamond Anyanwu's 2026, built with Flutter (Material Design 3, premium Lagos editorial style: warm cream, deep forest green, burnt orange, gold).

**Live:** https://czardiamond.github.io/diamond-2026-year-in-review/

## Story player
- 25 slides, auto-advance every 5 seconds with segmented progress bars
- Tap left/right to go back/forward, press-and-hold to pause
- 49 real badge/certificate images shown hero-size (OpenAI Academy, Claude Academy, Google Skillshop, Google Skills, HubSpot, IBM, PMI), tap any badge to enlarge
- Real PawFolio, CookSmart and Word-play screenshots in designed phone frames

## Develop
Binary assets (badges, screenshots, fonts, icons) are stored base64-encoded under `assets_b64/` because they were pushed through a text-only connector; decode before building:

```bash
find assets_b64 -name '*.b64' | while read f; do out="${f#assets_b64/}"; out="${out%.b64}"; mkdir -p "$(dirname "$out")"; base64 -d "$f" > "$out"; done
flutter pub get
flutter run -d chrome
```

Deployment to GitHub Pages is automated by `.github/workflows/deploy-pages.yml` on push to `main`.
