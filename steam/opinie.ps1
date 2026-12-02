$ErrorActionPreference = 'Stop'

$gra = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'gra.json') -Raw -Encoding UTF8 | ConvertFrom-Json

# Publiczny endpoint recenzji Steam; num_per_page=0 zwraca samo podsumowanie
$url = "https://store.steampowered.com/appreviews/$($gra.appid)?json=1&language=all&purchase_type=all&num_per_page=0"
$result = Invoke-RestMethod -Uri $url -UseBasicParsing -TimeoutSec 20

if ($result.success -ne 1) {
    throw "Steam nie zwrócił recenzji dla AppID $($gra.appid)."
}

$s = $result.query_summary
$procent = if ($s.total_reviews -gt 0) { [math]::Round(100 * $s.total_positive / $s.total_reviews, 1) } else { 0 }

Write-Host "Gra: $($gra.nazwa)"
Write-Host "Opis oceny: $($s.review_score_desc)"
Write-Host "Liczba recenzji: $($s.total_reviews)"
Write-Host "Pozytywne: $($s.total_positive) ($procent%)"
Write-Host "Negatywne: $($s.total_negative)"
