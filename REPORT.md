# Arvestustöö raport

Nimi: Tanel-Sigmar Sildoja 
Variant: A  
Kuupäev:  18.11.2026

Kirjelda vähemalt **6 leitud probleemi**.

## Probleem 1
- Skript:user_check.sh
- Mida skript näiliselt tegi:leia kas kasutaja eksisteerib
- Mis oli tegelikult vale:annab eksisteerib ükskõik mis sisendi puhul
- Kuidas vea avastasin:andsin talle olematuid kasutajaid
- Millise käsuga kontrollisin:bash user_check.sh olematukasutaja55654
- Parandus:kolmeosaline et kõik töötaks: -ge asemel -gt grepi alla,  failiks hoopis passwd,  et otsiks täpset vastet
- Kuidas kontrollisin pärast parandust:bash käsuga olemasolevaid ja olematuid kasutajaid otsides
- Vajadusel exit code enne / pärast:???

## Probleem 2
- Skript:backup.sh
- Mida skript näiliselt tegi:pakib kokku failid backupiks
- Mis oli tegelikult vale:annab avamatu faili ehk ta pole tar gz
- Kuidas vea avastasin:testisin ja üritasin backupi lahti pakkida
- Millise käsuga kontrollisin:bash backup.sh    fail lahti tar -xzvf failinimi.tar.gz  ei tule lahti. cat näitas et seal peitub lihtsalt tekstifail.
- Parandus:find ja > kinni, käskida pakkida ehtne tar
- Kuidas kontrollisin pärast parandust:avada backup fail tar -xzvf failinimi.tar.gz

## Probleem 3
- Skript:backup.sh
- Mida skript näiliselt tegi:mitu faili pakitud on
- Mis oli tegelikult vale:wc loeb ju lihtsalt kogu arhiivi koodi 1 sõnana
- Kuidas vea avastasin:eelmise probleemi testimisega
- Millise käsuga kontrollisin:bash backup.sh
- Parandus:arhiivi sisu lahtitegemine lisada loendusele
- Kuidas kontrollisin pärast parandust:bash backup.sh

## Probleem 4
- Skript:disk_check.sh
- Mida skript näiliselt tegi:näitas % kettakasutusest
- Mis oli tegelikult vale:näitab hoopis available ruumi ja annab vale infot
- Kuidas vea avastasin:failis endas kirjas
- Millise käsuga kontrollisin:-
- Parandus:terve asi ümber kirjutatud ja uus funktsionaalsus lisatud
- Kuidas kontrollisin pärast parandust:ega ei annagi, mul pole siin varianti ketas täis toppida

## Probleem 5
- Skript:service_check.sh
- Mida skript näiliselt tegi:kas töötab
- Mis oli tegelikult vale:näitab kas on paigaldatud üldse
- Kuidas vea avastasin:sees kirjas
- Millise käsuga kontrollisin:-
- Parandus:ümberkirjutus
- Kuidas kontrollisin pärast parandust:-

## Probleem 6
- Skript:system_info.sh
- Mida skript näiliselt tegi:andis süsteemiinfot
- Mis oli tegelikult vale:host ja whoami vahetuses, uptime andis hoopis tänase päeva, mem andis hoopis swapi, versioon andis arhitektuuri mitte kerneli
- Kuidas vea avastasin:jooksutasin skripti
- Millise käsuga kontrollisin:bash system_info.sh
- Parandus:kõige lihtsam vast, paar asja ära vahetada
- Kuidas kontrollisin pärast parandust:jooksutasin skripti

## Uus funktsionaalsus
- Mida lisasin:probleem 4
- Kuidas käivitada:probleem 4
- Kuidas kontrollisin, et tulemus on õige:probleem 4
