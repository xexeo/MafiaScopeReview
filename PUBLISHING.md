# Publishing this package

This package is ready for public release. Below is a concise guide to the three most common venues for a scoping-review package. A common pattern is to develop on **GitHub** and archive a released version on **Zenodo** to obtain a citable DOI.

## Before you publish (checklist)

- [ ] Replace `USERNAME` / placeholder URLs in `CITATION.cff` and `README.md` with your real repository.
- [ ] Add your **ORCID** to `CITATION.cff` (uncomment the line).
- [ ] Confirm you are happy with the CC BY 4.0 license in `LICENSE`.
- [ ] Keep `articles/` empty in the published version — papers are linked, not bundled.
- [ ] Review `AI_DISCLOSURE.md` so the AI-production statement reads as you intend.

## Option 1 — GitHub (recommended for development)

1. Create a repository, e.g. `MafiaScopeReview`.
2. Commit the contents of this folder. The included `.gitignore` keeps downloaded PDFs (`articles/*.pdf`) out of the repository.
3. (Optional) Enable **GitHub Pages** and point it at the repository root so `INDEX.html` is served as a live site.
4. GitHub will detect `CITATION.cff` and show a "Cite this repository" button automatically.

```bash
git init
git add .
git commit -m "MafiaScopeReview v1.0.0 — scoping review package"
git branch -M main
git remote add origin https://github.com/USERNAME/MafiaScopeReview.git
git push -u origin main
```

## Option 2 — Zenodo (recommended for a citable DOI)

1. Sign in at https://zenodo.org (you can log in with GitHub or ORCID).
2. Either connect your GitHub repo (Zenodo archives each GitHub *release* automatically) or upload a ZIP of this folder manually.
3. Fill in the metadata: title, authors (with ORCID), description, keywords, and **license = CC BY 4.0**.
4. Publish to receive a permanent DOI, then paste that DOI back into `CITATION.cff` and `README.md`.

```powershell
# Create a ZIP for manual upload (Windows PowerShell)
Compress-Archive -Path * -DestinationPath ../MafiaScopeReview-v1.0.0.zip
```

## Option 3 — OSF (Open Science Framework)

1. Create a project at https://osf.io.
2. Upload the files (you can organise them into components: report, index, tools).
3. Optionally link the project to GitHub and/or Zenodo for versioning and a DOI.

## Suggested repository metadata

- **Title:** Deception Strategies in Mafia/Werewolf and Related Social Deduction Games: A Scoping Review
- **Keywords:** social deduction games, deception, strategic communication, Mafia, Werewolf, game theory, large language models, multi-agent systems
- **License:** CC BY 4.0
- **Type:** dataset / research output
- **Note:** AI-produced (ChatGPT 5.5 specification + Claude Opus 4.8 execution); best-effort, non-peer-reviewed draft

---

_Last updated: 4 June 2026_
