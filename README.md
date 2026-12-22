# Wimi — Women's Psychology

**Wimi** is the app that carries the full Women's Psychology work: the complete
research and the finished educational app built from it ("Women's Psychology —
With Evidence", organised by Life Stages × Dimensions, every claim labelled with
its evidence level).

## What's here

- `app/` — the Android app named **Wimi** (offline WebView app; all content is
  inside the app, nothing is stored or sent anywhere).
  - `assets/index.html` — the complete app content (all detail)
  - `src/org/evidence/womenspsychology/MainActivity.java` — the app shell
  - `AndroidManifest.xml`, `build-apk.sh` — build files (the built APK and the
    signing keystore are NOT in this repo)
- `research/` — ALL the Women's Psychology research:
  - `report.md` — the deep-research report
  - `sources.md` — the source list behind it
  - `project-docs/` — plans, evidence-dossier reviews (Facty), gate audits
    (Checky), UX brief and test records from building the app
- `web/` — the standalone web version of the app
  (`women-s-psychology-with-evidence.html`, one self-contained file)

## Notes

- Personal-use build. Public launch is gated on clinician sign-off, which is
  still pending — see `research/project-docs/`.
