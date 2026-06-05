# =============================================================================
# download_papers.ps1
# MafiaScopeReview - optional helper
#
# Downloads the 25 OPEN-ACCESS arXiv papers covered by the review into the
# local "articles/" folder, directly from arxiv.org.
#
# This package does NOT redistribute any paper. The 11 remaining studies are
# on publisher platforms (Springer, IEEE, ACM, Nature) and must be obtained
# from their publishers - see References.txt for the original links.
#
# Usage (Windows PowerShell):
#   ./download_papers.ps1
# =============================================================================

$ErrorActionPreference = 'Stop'

# Target folder is "articles/" next to this script, regardless of where it is run from.
$folder = Join-Path $PSScriptRoot 'articles'
if (-not (Test-Path $folder)) {
    New-Item -ItemType Directory -Path $folder -Force | Out-Null
    Write-Host "Created folder: $folder"
}

$papers = @(
    @{ Name = 'A1_Braverman_2008.pdf';     URL = 'https://arxiv.org/pdf/math/0609534' },
    @{ Name = 'A2_Yao_2008.pdf';           URL = 'https://arxiv.org/pdf/0804.0071' },
    @{ Name = 'A3_Migdal_2010.pdf';        URL = 'https://arxiv.org/pdf/1009.1031' },
    @{ Name = 'C1_de_Ruiter_2018.pdf';     URL = 'https://arxiv.org/pdf/1811.07851' },
    @{ Name = 'C2_Ibraheem_2022.pdf';      URL = 'https://arxiv.org/pdf/2207.02253' },
    @{ Name = 'D7_Werewolf_2023.pdf';      URL = 'https://arxiv.org/pdf/2302.10646' },
    @{ Name = 'E1_Serrino_2019.pdf';       URL = 'https://arxiv.org/pdf/1906.02330' },
    @{ Name = 'F1_Xu_2023.pdf';            URL = 'https://arxiv.org/pdf/2309.04658' },
    @{ Name = 'F2_Xu_2024.pdf';            URL = 'https://arxiv.org/pdf/2310.18940' },
    @{ Name = 'F3_Enhance_2024.pdf';       URL = 'https://arxiv.org/pdf/2402.02330' },
    @{ Name = 'F4_Latent_2025.pdf';        URL = 'https://arxiv.org/pdf/2502.04686' },
    @{ Name = 'F5_MultiMind_2025.pdf';     URL = 'https://arxiv.org/pdf/2504.18039' },
    @{ Name = 'F6_LogicGated_2024.pdf';    URL = 'https://arxiv.org/pdf/2409.01575' },
    @{ Name = 'F7_Bailis_2024.pdf';        URL = 'https://arxiv.org/pdf/2407.13943' },
    @{ Name = 'G1_Wang_2023.pdf';          URL = 'https://arxiv.org/pdf/2310.01320' },
    @{ Name = 'G2_Light_2023.pdf';         URL = 'https://arxiv.org/pdf/2310.05036' },
    @{ Name = 'G3_OGara_2023.pdf';         URL = 'https://arxiv.org/pdf/2308.01404' },
    @{ Name = 'G4_Sarkar_2025.pdf';        URL = 'https://arxiv.org/pdf/2502.06060' },
    @{ Name = 'G5_AmongUs_2025.pdf';       URL = 'https://arxiv.org/pdf/2504.04072' },
    @{ Name = 'G6_Deception_2026.pdf';     URL = 'https://arxiv.org/pdf/2603.26635' },
    @{ Name = 'H2_MiniMafia_2025.pdf';     URL = 'https://arxiv.org/pdf/2509.23023' },
    @{ Name = 'H3_Beyond_2025.pdf';        URL = 'https://arxiv.org/pdf/2510.11389' },
    @{ Name = 'H4_CSP4SDG_2025.pdf';       URL = 'https://arxiv.org/pdf/2511.06175' },
    @{ Name = 'H5_WOLF_2025.pdf';          URL = 'https://arxiv.org/pdf/2512.09187' },
    @{ Name = 'H6_LLMDeception_2026.pdf';  URL = 'https://arxiv.org/pdf/2601.13709' }
)

Write-Host '========================================'
Write-Host 'MafiaScopeReview - downloading open-access papers'
Write-Host '========================================'
Write-Host "Total: $($papers.Count) arXiv papers"
Write-Host "Folder: $folder"
Write-Host ''

$ok = 0; $err = 0; $skip = 0

foreach ($p in $papers) {
    $file = Join-Path $folder $p.Name

    if (Test-Path $file) {
        Write-Host "SKIP: $($p.Name)"
        $skip++
        continue
    }

    try {
        Write-Host "GET : $($p.Name)" -NoNewline
        $ProgressPreference = 'SilentlyContinue'
        Invoke-WebRequest -Uri $p.URL -OutFile $file -TimeoutSec 60 -UserAgent 'Mozilla/5.0 MafiaScopeReview'
        Write-Host ' [DONE]' -ForegroundColor Green
        $ok++
    }
    catch {
        Write-Host ' [ERROR]' -ForegroundColor Red
        $err++
    }

    Start-Sleep -Milliseconds 500
}

Write-Host ''
Write-Host '========================================'
Write-Host "OK: $ok | SKIP: $skip | ERROR: $err"
Write-Host "Folder: $folder"
Write-Host 'The 11 publisher-hosted studies are not downloaded here; see References.txt.'
Write-Host '========================================'
