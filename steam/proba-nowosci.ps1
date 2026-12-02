$ErrorActionPreference = 'Stop'

# Jenkins przekazuje parametr booleanParam jako zmienna srodowiskowa o wartosci 'true' lub 'false'
if ($env:PROBA_BLEDU -eq 'true') {
    throw 'Proba bledu pobierania nowosci.'
}

& ./steam/nowosci.ps1
