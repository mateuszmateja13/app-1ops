$ErrorActionPreference = 'Stop'

# Ścieżka liczona względem lokalizacji skryptu, a nie bieżącego katalogu Jenkinsa
$gra = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'gra.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$url = "https://api.steampowered.com/ISteamUserStats/GetNumberOfCurrentPlayers/v1/?appid=$($gra.appid)"

$result = Invoke-RestMethod -Uri $url -UseBasicParsing -TimeoutSec 20

# Steam zwraca result = 1 przy poprawnej odpowiedzi
if ($result.response.result -ne 1) {
    throw "Steam API nie zwróciło liczby graczy dla AppID $($gra.appid)."
}

Write-Host "Gra: $($gra.nazwa)"
Write-Host "Identyfikator gry (AppID): $($gra.appid)"
Write-Host "Liczba graczy online (player_count): $($result.response.player_count)"
