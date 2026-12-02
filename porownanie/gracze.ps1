param([Parameter(Mandatory = $true)][int]$AppId)
$ErrorActionPreference = 'Stop'

$url = "https://api.steampowered.com/ISteamUserStats/GetNumberOfCurrentPlayers/v1/?appid=$AppId"
$result = Invoke-RestMethod -Uri $url -UseBasicParsing -TimeoutSec 20

Write-Host "Identyfikator gry (AppID): $AppId"
Write-Host "Liczba graczy online (player_count): $($result.response.player_count)"
