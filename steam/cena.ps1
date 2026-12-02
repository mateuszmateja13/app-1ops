$ErrorActionPreference = 'Stop'

# 620 = Portal 2, cc=pl = polska oferta (ceny w PLN)
$url = 'https://store.steampowered.com/api/appdetails?appids=620&cc=pl'
$dane = Invoke-RestMethod -Uri $url -UseBasicParsing -TimeoutSec 20

# '620' to nazwa wlasciwosci w JSON, dlatego jest w cudzyslowie
$cena = $dane.'620'.data.price_overview

if ($null -eq $cena) {
    throw 'Brak ceny w odpowiedzi Steam.'
}

# Steam podaje kwote w groszach; Write-Output trafia do stdout przechwytywanego przez Jenkinsa
Write-Output "$($cena.final / 100) $($cena.currency)"
