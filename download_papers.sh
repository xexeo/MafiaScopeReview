#!/usr/bin/env bash
# =============================================================================
# download_papers.sh
# MafiaScopeReview - optional helper (macOS / Linux)
#
# Downloads the 25 OPEN-ACCESS arXiv papers covered by the review into the
# local "articles/" folder, directly from arxiv.org.
#
# This package does NOT redistribute any paper. The 11 remaining studies are
# on publisher platforms (Springer, IEEE, ACM, Nature) and must be obtained
# from their publishers - see References.txt for the original links.
#
# Usage:
#   bash download_papers.sh
# =============================================================================

set -u

# Resolve the folder containing this script, then target ./articles inside it.
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="$SCRIPT_DIR/articles"
mkdir -p "$DEST"

# "filename|url" pairs (open-access arXiv only)
papers=(
  "A1_Braverman_2008.pdf|https://arxiv.org/pdf/math/0609534"
  "A2_Yao_2008.pdf|https://arxiv.org/pdf/0804.0071"
  "A3_Migdal_2010.pdf|https://arxiv.org/pdf/1009.1031"
  "C1_de_Ruiter_2018.pdf|https://arxiv.org/pdf/1811.07851"
  "C2_Ibraheem_2022.pdf|https://arxiv.org/pdf/2207.02253"
  "D7_Werewolf_2023.pdf|https://arxiv.org/pdf/2302.10646"
  "E1_Serrino_2019.pdf|https://arxiv.org/pdf/1906.02330"
  "F1_Xu_2023.pdf|https://arxiv.org/pdf/2309.04658"
  "F2_Xu_2024.pdf|https://arxiv.org/pdf/2310.18940"
  "F3_Enhance_2024.pdf|https://arxiv.org/pdf/2402.02330"
  "F4_Latent_2025.pdf|https://arxiv.org/pdf/2502.04686"
  "F5_MultiMind_2025.pdf|https://arxiv.org/pdf/2504.18039"
  "F6_LogicGated_2024.pdf|https://arxiv.org/pdf/2409.01575"
  "F7_Bailis_2024.pdf|https://arxiv.org/pdf/2407.13943"
  "G1_Wang_2023.pdf|https://arxiv.org/pdf/2310.01320"
  "G2_Light_2023.pdf|https://arxiv.org/pdf/2310.05036"
  "G3_OGara_2023.pdf|https://arxiv.org/pdf/2308.01404"
  "G4_Sarkar_2025.pdf|https://arxiv.org/pdf/2502.06060"
  "G5_AmongUs_2025.pdf|https://arxiv.org/pdf/2504.04072"
  "G6_Deception_2026.pdf|https://arxiv.org/pdf/2603.26635"
  "H2_MiniMafia_2025.pdf|https://arxiv.org/pdf/2509.23023"
  "H3_Beyond_2025.pdf|https://arxiv.org/pdf/2510.11389"
  "H4_CSP4SDG_2025.pdf|https://arxiv.org/pdf/2511.06175"
  "H5_WOLF_2025.pdf|https://arxiv.org/pdf/2512.09187"
  "H6_LLMDeception_2026.pdf|https://arxiv.org/pdf/2601.13709"
)

echo "========================================"
echo "MafiaScopeReview - downloading open-access papers"
echo "========================================"
echo "Total: ${#papers[@]} arXiv papers"
echo "Folder: $DEST"
echo

ok=0; err=0; skip=0
for entry in "${papers[@]}"; do
  name="${entry%%|*}"
  url="${entry#*|}"
  out="$DEST/$name"

  if [ -f "$out" ]; then
    echo "SKIP: $name"
    skip=$((skip+1))
    continue
  fi

  printf 'GET : %s' "$name"
  if curl -fsSL -A "Mozilla/5.0 MafiaScopeReview" --max-time 60 -o "$out" "$url"; then
    echo " [DONE]"
    ok=$((ok+1))
  else
    echo " [ERROR]"
    rm -f "$out"
    err=$((err+1))
  fi
  sleep 0.5
done

echo
echo "========================================"
echo "OK: $ok | SKIP: $skip | ERROR: $err"
echo "Folder: $DEST"
echo "The 11 publisher-hosted studies are not downloaded here; see References.txt."
echo "========================================"
