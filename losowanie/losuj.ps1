$ErrorActionPreference = 'Stop'

# Kazdy wiersz pliku to jedna gra; Get-Random wybiera jeden element z potoku
$gra = Get-Content -LiteralPath 'losowanie/gry.txt' | Get-Random

Write-Host "Wylosowana gra: $gra"
