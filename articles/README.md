# articles/ (intentionally empty)

This package **does not redistribute any paper**, so this folder ships empty.

To populate it with the **25 open-access arXiv papers**, run one of the helper
scripts from the package root:

```powershell
# Windows
./download_papers.ps1
```

```bash
# macOS / Linux
bash download_papers.sh
```

The scripts download the PDFs directly from arxiv.org into this folder. These
files are git-ignored (see `../.gitignore`) and are for your local use only.

The **11 publisher-hosted studies** (Springer, IEEE, ACM, Nature) are not
downloaded automatically — obtain them from their publishers using the original
links in `../References.txt`.
