$ErrorActionPreference = 'Stop'

$gra = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'gra.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$url = "https://api.steampowered.com/ISteamNews/GetNewsForApp/v2/?appid=$($gra.appid)&count=1&maxlength=300&feeds=steam_community_announcements"

$response = Invoke-RestMethod -Uri $url -UseBasicParsing -TimeoutSec 20
$items = @($response.appnews.newsitems)

Write-Host "Gra: $($gra.nazwa)"

# Zabezpieczenie przed pustą listą ogłoszeń
if ($items.Count -eq 0 -or $null -eq $items[0]) {
    Write-Host "Brak ogłoszeń od twórców."
    return
}

$news = $items[0]
# Pole date to znacznik czasu Unix
$data = [DateTimeOffset]::FromUnixTimeSeconds([long]$news.date).ToLocalTime().ToString('yyyy-MM-dd HH:mm')

Write-Host "Tytuł: $($news.title)"
Write-Host "Data: $data"
Write-Host "URL: $($news.url)"
