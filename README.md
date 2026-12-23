# Rent a Luxury

## Opšti deo

Rent a Luxury je aplikacija za iznajmljivanje dizajnerskih torbi, satova, nakita, odeće i naočara. Zakupac pregleda katalog, bira termin, šalje zahtev i upravlja svojim zakupima. Osoblje koristi backoffice za obradu zahteva i rešavanje sporova.

### Članovi tima

| Ime i prezime | Indeks | GitHub |
| --- | --- | --- |
| Ana Nikolić | 135/24si | `AnaNikolic13524si` |
| Balša Raičević | 123/24si | `braicevic12324si` |

### Tema i obim demonstracije

Glavni tok zakupa je:

zahtev → odobren → plaćen → preuzet → vraćen → završen

Dodatna stanja su odbijen, otkazan i sporan.

KT2 demonstracija obuhvata zakupca i osoblje, javni katalog, dostupnost predmeta, slanje zahteva, odobravanje i odbijanje, simulirano plaćanje, otkazivanje i odluku o depozitu pri rešavanju spora.

Širi plan teme uključuje oglašavanje predmeta od strane vlasnika, proveru autentičnosti i zapisnik o primopredaji sa fotografijama i radom bez mreže. Ti tokovi nisu kompletno implementirani u ovoj demonstraciji.

Kataloške fotografije su lokalni resursi aplikacije. Fotografije preuzimanja i vraćanja u panelu spora trenutno su predstavljene ikonicama; slanje stvarnih fotografija na server nije implementirano.

### Struktura repozitorijuma

| Putanja | Namena |
| --- | --- |
| `apps/mobile` | Flutter aplikacija za zakupce |
| `apps/backoffice` | Flutter aplikacija za osoblje na Windowsu i u pregledaču |
| `apps/server` | Dart HTTP server sa bibliotekom Relic 1.2.0 |
| `packages/domain` | Modeli, poslovna pravila, prava i portovi repozitorijuma |
| `packages/blocs` | BLoC za pregled i izmene zakupa i BLoC za novi zahtev |
| `packages/api_contract` | DTO klase i API ugovor |
| `packages/api_mapping` | Mapiranje domena, DTO objekata i grešaka |
| `packages/api_client` | Zajednički HTTP klijent i HTTP implementacije repozitorijuma |
| `packages/session_storage` | Port i platformsko skladište sesije |
| `packages/ui_text` | Zajedničke poruke o greškama |
| `db` | PostgreSQL šema, demo podaci, zaštita termina, sesije i ključevi operacija |
| `plugins/nivo_baterije` | Flutter plugin za nivo baterije (Kotlin, Pigeon) |
### Arhitektura

Klijenti prikazuju podatke i šalju korisničke događaje BLoC-u. BLoC koristi portove repozitorijuma, a HTTP implementacije pozivaju server preko zajedničkog API klijenta.

Server proverava prijavu, ulogu, pripadnost zakupa korisniku i domenska pravila. Upisuje podatke u PostgreSQL unutar transakcije.

Paket `domain` ne zavisi od Fluttera, HTTP-a ni PostgreSQL-a. Klijenti koriste njegova pravila za povratnu informaciju korisniku, a server ih ponovo proverava pre upisa.

## KT1 — Dva klijenta nad istim domenom

Za ocenjivanje KT1 relevantan je commit koji je stigao na GitHub do 4. novembra u 23:59:59. Trenutna grana `main` sadrži i kasnije KT2 izmene i nije zamena za istorijsko KT1 stanje.

KT1 verzija koristi demo podatke u memoriji, bez zajedničkog servera i baze.

Obuhvata:

- Mobilni katalog sa pretragom i filterima.
- Detalj predmeta sa fotografijom, cenom i depozitom.
- Izbor perioda i proveru pravila zakupa.
- Pregled zakupa i akcije dostupne u toj verziji.
- Backoffice tabelu i prikaz detalja izabranog zakupa.
- Tastaturnu navigaciju, prečice i simulaciju greške.
- Zajednički Dart domen sa tipizovanim identifikatorima, statusima, prelazima i pravilima.
- `ZakupiBloc` u backoffice-u.

### Priprema KT1 za odbranu

KT1 treba pripremiti u posebnom klonu, na potvrđenom commitu sa roka. Time se čuva trenutno KT2 radno okruženje.

U tom klonu:

```powershell
git checkout <KT1_COMMIT_SA_ROKA>
flutter pub get
```

Mobilna aplikacija se pokreće iz `apps/mobile`, a backoffice iz `apps/backoffice`, prema platformama dostupnim u tom commitu.

Funkcionalnosti dodate nakon KT1 roka ne prikazuju se kao deo KT1 predaje.

## KT2 — Server i korisnici

KT2 povezuje mobilnu aplikaciju, Windows backoffice i web backoffice sa zajedničkim Dart serverom i PostgreSQL bazom.

### Potrebni alati

- Flutter sa Dart SDK-om koji podržava ograničenja iz `pubspec.yaml`.
- Docker Desktop pokrenut sa Linux kontejnerima.
- Android Studio i pokrenut Android emulator za mobilnu aplikaciju.
- Chrome za web backoffice.
- Visual Studio sa paketom **Desktop development with C++** za Windows backoffice.
- Uključen Windows **Developer Mode** za Flutter dodatke koji zahtevaju simboličke linkove.

### Pokretanje iz čistog klona

Klonirati repozitorijum i otvoriti njegov korenski direktorijum, u kome se nalazi `compose.yaml`.

Sledeće komande pokreću se iz tog direktorijuma:

```powershell
git switch main
git pull --ff-only origin main
Copy-Item .env.example .env
docker compose up --build -d
```

Komanda `Copy-Item` namenjena je novom klonu. U postojećem radnom direktorijumu ne treba njome prepisivati sopstvena podešavanja.

Pri prvom pokretanju Compose inicijalizuje praznu bazu sa:

- Šemom i ograničenjima.
- Deset predmeta.
- Dvanaest demo zakupa u svih devet statusa.
- Dva naloga zakupaca i jednim nalogom osoblja.
- Tabelom sesija.

Inicijalizacione SQL skripte izvršavaju se samo pri kreiranju praznog PostgreSQL volumena. Ponovno pokretanje zadržava postojeće podatke.

Sačekati da server bude spreman:

```powershell
curl.exe --retry 10 --retry-delay 2 --retry-all-errors --max-time 10 -i http://127.0.0.1:8080/health
```

Očekivani odgovor:

```text
HTTP/1.1 200 OK

Server i baza rade.
```

Zatim preuzeti Flutter zavisnosti:

```powershell
flutter pub get
```

Ako server nije dostupan:

```powershell
docker compose ps
docker compose logs --tail=80 server
```

### Lokalna konfiguracija

Lokalni `.env` nije u Gitu. Primer konfiguracije je u `.env.example`.

| Promenljiva | Namena |
| --- | --- |
| `POSTGRES_DB` | Naziv baze |
| `POSTGRES_USER` | Korisnik baze |
| `POSTGRES_PASSWORD` | Lozinka baze |
| `SESSION_TTL_MINUTES` | Trajanje novih sesija; podrazumevano 480 minuta |
| `BACKOFFICE_ORIGIN` | Dozvoljeni web origin, podrazumevano `http://127.0.0.1:5173` |
| `JWT_SECRET` | Tajni ključ za potpisivanje JWT-a |
| `COOKIE_SECURE` | `false` za lokalni HTTP; `true` za HTTPS okruženje |

Vrednosti lozinki i JWT ključa u `.env.example` namenjene su lokalnoj demonstraciji. Za drugo okruženje postavljaju se sopstvene vrednosti.

Posle izmene serverske konfiguracije:

```powershell
docker compose up -d --force-recreate server
```

### Mobilna aplikacija — Android

Pokrenuti emulator kroz Android Studio Device Manager.

U novom terminalu, iz korena repozitorijuma:

```powershell
flutter devices
Push-Location apps/mobile
flutter run -d emulator-5554
Pop-Location
```

Ako emulator ima drugi ID, koristiti ID iz `flutter devices`.

Podrazumevana adresa servera za Android emulator je `http://10.0.2.2:8080`.

### Backoffice — Windows

U novom terminalu, iz korena repozitorijuma:

```powershell
Push-Location apps/backoffice
flutter run -d windows
Pop-Location
```

### Backoffice — Chrome

U novom terminalu, iz korena repozitorijuma:

```powershell
Push-Location apps/backoffice
flutter run -d chrome --web-hostname=127.0.0.1 --web-port=5173
Pop-Location
```

Windows i Chrome backoffice podrazumevano koriste API na `http://127.0.0.1:8080`.

Za web koristiti tačno `http://127.0.0.1:5173`, u skladu sa `BACKOFFICE_ORIGIN`.

Ako je port 5173 zauzet prethodnim `flutter run` procesom, prvo zaustaviti taj proces tasterom `q` u njegovom terminalu.

Druga API adresa može da se prosledi pri pokretanju:

```text
--dart-define=API_URL=http://ADRESA_SERVERA:8080
```

### Demo nalozi

| Uloga | Aplikacija | Email | Lozinka |
| --- | --- | --- | --- |
| Zakupac 1 | Mobilna | `zakupac1@demo.test` | `RentDemo2026!` |
| Zakupac 2 | Mobilna | `zakupac2@demo.test` | `RentDemo2026!` |
| Osoblje | Backoffice | `osoblje@demo.test` | `RentDemo2026!` |

Javni katalog može da se pregleda bez prijave.

### Prijava i sesije

Server izdaje JWT potpisan algoritmom HS256. Proverava potpis, rok važenja i aktivnu sesiju u bazi.

U bazi se čuva SHA-256 heš tokena. To omogućava da odjava odmah poništi sesiju, čak i ako JWT još nije istekao.

Prenos i čuvanje sesije zavise od platforme:

- **Chrome:** JWT se prenosi kroz HttpOnly kolačić sa `SameSite=Lax`. Aplikacioni JavaScript ne čita JWT i ne čuva ga u lokalnom skladištu. HTTP klijent šalje zahteve sa kredencijalima.
- **Android i Windows:** JWT se šalje kroz `Authorization: Bearer ...` i čuva preko paketa `flutter_secure_storage`.
- **Obnova sesije:** prijava može da se obnovi posle ponovnog pokretanja aplikacije ili osvežavanja web stranice.
- **Odjava:** server poništava sesiju, a klijent uklanja lokalno sačuvane podatke ili serverski kolačić.
- **Istek:** zaštićeni zahtev dobija `401`, a korisnik se vraća na prijavu.

CORS dozvoljava podešeni backoffice origin i slanje kredencijala.

### Poslovna pravila

- Zakup traje od 1 do 14 dana.
- Početni i krajnji datum uključeni su u period zakupa.
- Statusi zahtev, odobren, plaćen i preuzet zauzimaju termin.
- Prvi uspešno upisani zahtev rezerviše period.
- Server u transakciji zaključava red predmeta, proverava domensko pravilo i upisuje zakup.
- PostgreSQL ograničenje `zakupi_bez_preklapanja` dodatno sprečava preklapanje aktivnih zakupa.
- Pri dva paralelna zahteva za isti period uspeva jedan; drugi dobija `409 termin_zauzet`.
- Zakupac vidi i menja samo svoje zakupe.
- Osoblje vidi sve zakupe i može da odobri ili odbije zahtev.
- Odbijanje zahteva obavezan razlog.
- Zakupac može da plati odobren zakup ili otkaže svoj zakup kada pravila to dozvoljavaju.
- Otkazivanje je besplatno ako do preuzimanja ima najmanje dva dana.
- Plaćanje koristi simulirani serverski servis; stvarna naplata nije povezana.
- Pri rešavanju spora osoblje bira vraćanje ili naplatu depozita. Odluka se čuva uz završeni status i prikazuje u oba klijenta.
- Ranije završeni zakupi bez zabeležene odluke nemaju prikaz odluke o depozitu.

### Prikaz i osvežavanje

- Mobilna forma koristi BLoC za dostupnost, izbor perioda i slanje zahteva.
- Backoffice koristi serversku paginaciju sa pet zakupa po stranici.
- Oznaka zakupa u backoffice-u prikazuje zakupca i predmet, dok tehnički ID ostaje identifikator zapisa.
- Široki prozor prikazuje tabelu i detalj sa strane.
- Uži prozor prikazuje listu i detalj ispod nje.
- Promene se vide u drugom klijentu nakon osvežavanja; automatsko obaveštavanje u realnom vremenu nije uvedeno.
- Status i istorija preuzimaju se sa servera.

Tastaturne prečice u backoffice-u:

| Taster | Akcija |
| --- | --- |
| Strelice gore/dole | Izbor zakupa |
| Enter | Odobravanje zahteva kada je dozvoljeno |
| Delete / Backspace | Odbijanje zahteva uz unos razloga |

### Automatske provere

Iz korena repozitorijuma:

```powershell
dart analyze apps packages
```

Domenski testovi:

```powershell
Push-Location packages/domain
dart test
Pop-Location
```

Testovi mobilne aplikacije:

```powershell
Push-Location apps/mobile
flutter test
Pop-Location
```

Testovi backoffice-a:

```powershell
Push-Location apps/backoffice
flutter test
Pop-Location
```

Integraciona provera uz pokrenutu bazu:

```powershell
docker compose exec -T server dart run apps/server/bin/provera_zakupa.dart
```

Integraciona skripta proverava razdvajanje zakupa demo korisnika, odbijanje predugog perioda, paralelne zahteve za isti termin i broj upisanih probnih zakupa. Kreira poseban probni predmet i uklanja svoje probne podatke po završetku.

### Ručna provera za odbranu

1. Otvoriti javni katalog i detalj predmeta.
2. Prijaviti zakupca 1 i poslati zahtev za slobodan period.
3. U backoffice-u osvežiti listu i odobriti zahtev.
4. Na telefonu osvežiti zakupe i platiti odobren zakup.
5. U backoffice-u proveriti status plaćen nakon osvežavanja.
6. Pokušati novi zahtev za zauzet period i proveriti poruku.
7. Prijaviti zakupca 2 i proveriti da nema pristup zakupima zakupca 1.
8. Proveriti odbijanje zahteva uz razlog i otkazivanje sopstvenog zakupa.
9. Proveriti prethodnu i sledeću stranicu backoffice-a.
10. Promeniti širinu prozora i proveriti listu, statuse i detalj.
11. Ponovo pokrenuti aplikacije i proveriti obnovu sesije.
12. Odjaviti se i proveriti da naredno pokretanje traži prijavu.
13. U Chrome DevTools proveriti HttpOnly kolačić i njegovo uklanjanje pri odjavi.
14. Na raspoloživom spornom demo zakupu proveriti odluku o depozitu i njen prikaz posle osvežavanja.

Za demonstraciju isteka sesije privremeno postaviti `SESSION_TTL_MINUTES=1`, ponovo kreirati server i prijaviti se novom sesijom. Nakon isteka osvežiti zakupe i proveriti zahtev za ponovnom prijavom. Posle provere vratiti vrednost na `480` i ponovo kreirati server.

Za demonstraciju mrežne greške:

```powershell
docker compose stop server
```

Osvežiti podatke u aplikaciji i proveriti poruku o nedostupnom serveru. Zatim ponovo pokrenuti server:

```powershell
docker compose up -d server
```

Sačekati uspešan `/health`, pa ponoviti učitavanje.

### Zaustavljanje

Zaustavljanje kontejnera uz zadržavanje podataka:

```powershell
docker compose stop
```

Ponovno pokretanje:

```powershell
docker compose up -d
```


## KT3 — Rad bez mreže

KT3 dodaje rad bez mreže u mobilnu aplikaciju: zakupac vidi svoje zakupe i bez veze sa serverom, a otkazivanje zakupa može da zada i bez mreže. Server pamti ključeve operacija, pa ponovljeno slanje iste operacije nema dupli efekat. Sukob između telefona i backoffice-a rešava server, a korisnik vidi koja operacija nije prošla i zašto.

### Izabrani klijent i obrazloženje

Rad bez mreže ima **mobilna aplikacija za zakupce**.

- **Čiji posao staje bez mreže.** Zakupac koristi aplikaciju u pokretu: na putu do preuzimanja predmeta, na samom događaju za koji je iznajmio torbu, sat ili haljinu, na aerodromu, u garaži ili liftu. Baš tada mu trebaju datumi preuzimanja i vraćanja, cena, depozit i status zakupa. Bez lokalnih podataka ekran „Moji zakupi“ bi bio prazan upravo kada je potreban.
- **Koliko dugo.** Prekidi su od nekoliko minuta (lift, garaža) do nekoliko sati (let, putovanje). Podaci zato ostaju sačuvani na telefonu i posle gašenja aplikacije i telefona, a uz njih i vreme poslednjeg uspešnog osvežavanja.
- **Šta korisnik tada vidi i radi.** Vidi poslednje poznato stanje svojih zakupa, traku „Nema veze sa serverom“ i vreme osvežavanja, pa zna koliko su podaci stari. Može da otkaže zakup: otkazivanje se čuva na telefonu sa oznakom „Čeka slanje“ i šalje se samo kad se veza vrati. Otkazivanje je izabrano zato što je vremenski osetljivo (od trenutka otkazivanja zavisi da li je besplatno) i zato što zakupac obično tada nije za računarom.
- **Koliko uređaja menja iste podatke.** Isti zakup menjaju zakupac (sa telefona, eventualno sa više uređaja) i osoblje u backoffice-u (odobrava, odbija, rešava spor). Zato je moguć sukob: zakupac bez mreže otkaže zahtev koji je osoblje u međuvremenu odbilo. Konačnu odluku uvek donosi server.
- **Zašto nije izabran backoffice.** Osoblje radi u poslovnom prostoru sa stabilnom mrežom, a njegove odluke (odobravanje, odbijanje, depozit) moraju da se zasnivaju na trenutnom stanju na serveru: odobravanje zahteva bez mreže moglo bi da odobri termin koji je u međuvremenu zauzet. Backoffice zato radi samo uz server i jasno javlja kada server nije dostupan, i na Windowsu i u pregledaču.

Bez mreže namerno **ne rade**: katalog i nov zahtev (dostupnost termina odlučuje server u trenutku slanja), plaćanje (mora odmah da potvrdi platni sistem) i prijava.

### Lokalna baza

Mobilna aplikacija koristi SQLite preko paketa `drift` (`apps/mobile/lib/data/lokalna_baza/`). Generisani kod (`lokalna_baza.g.dart`) je u repozitorijumu; posle izmene tabela pokreće se `dart run build_runner build` u `apps/mobile`.

| Tabela | Sadržaj |
| --- | --- |
| `sacuvani_zakupi` | zakupi prijavljenog korisnika, svaki kao JSON ugovora (`ZakupDto`) |
| `osvezavanja` | vreme poslednjeg uspešnog osvežavanja |
| `red_operacija` | operacije koje čekaju slanje ili ih je server odbio (od verzije šeme 2) |

Ekrani „Moji zakupi“ i detalj zakupa crtaju se samo iz lokalne baze, preko porta `IzvorZakupa` (paket `domain`) i BLoC-a `LokalniZakupiBloc` (paket `blocs`). Server samo puni bazu: osvežavanje u jednoj transakciji zameni sačuvane zakupe odgovorom servera. Pri odjavi, isteku prijave i novoj prijavi brišu se sačuvani zakupi i vreme osvežavanja; red operacija ostaje, vezan za korisnika koji ga je napravio.

### Red operacija i pravilo ponavljanja

Otkazivanje se uvek prvo upisuje u `red_operacija`, sa nasumičnim ključem operacije (32 heksadecimalna znaka, `Random.secure`) i ID-jem prijavljenog korisnika. Isto otkazivanje se ne upisuje dvaput. Odmah posle upisa aplikacija pokušava slanje.

Red se šalje:

- odmah posle otkazivanja,
- pri svakom osvežavanju (pokretanje aplikacije, dugme, povlačenje liste), pre preuzimanja zakupa,
- na svakih 15 sekundi dok postoji operacija koja čeka, osim kada je baterija ispod 15 % i telefon nije na punjaču.

Operacije se šalju jedna po jedna, od najstarije, uvek **sa istim ključem**. Ishod:

| Odgovor | Šta aplikacija radi |
| --- | --- |
| uspeh | upisuje zakup sa servera i briše operaciju iz reda, u jednoj transakciji |
| `server_nedostupan` (nema veze, istek roka) | staje i pokušava kasnije sa istim ključem |
| `kljuc_u_upotrebi` (409) | staje; prethodni pokušaj se još izvršava na serveru |
| `neispravan_odgovor_servera` (npr. pad servera, 5xx) | staje i pokušava kasnije; server odgovore 5xx ne pamti |
| `potrebna_prijava` | staje; operacija čeka novu prijavu istog korisnika |
| bilo koja druga greška (`nedozvoljen_prelaz`, `zakup_nije_pronadjen`, `kljuc_iskoriscen`…) | operacija se označava kao odbijena, uz kod greške, i više se ne šalje |

Operacije se ne brišu tiho i ne šalju se u ime drugog korisnika: aplikacija šalje i prikazuje samo operacije prijavljenog korisnika.

### Ključ operacije na serveru

Klijent šalje ključ u zaglavlju `Idempotency-Key` na rutama za akcije nad zakupom. Server (`apps/server/lib/src/kljucevi_operacija.dart`, tabela `kljucevi_operacija` iz `db/005_kljucevi_operacija.sql`) pamti ključ po korisniku 24 sata, zajedno sa SHA-256 otiskom zahteva (metod, putanja, telo) i odgovorom.

| Slučaj | Odgovor |
| --- | --- |
| prvi zahtev sa ključem | izvršava se normalno; odgovor ispod 500 se pamti |
| isti ključ, isto telo | sačuvan odgovor i zaglavlje `Idempotent-Replayed: true`, bez novog efekta |
| isti ključ, drugo telo | `422 kljuc_iskoriscen` |
| isti ključ dok prvi zahtev još traje | `409 kljuc_u_upotrebi` |
| prazan ili predugačak ključ | `400 neispravan_kljuc` |

Ključ se zauzima naredbom `INSERT … ON CONFLICT DO NOTHING`, pa ni dva istovremena zahteva ne mogu oba da prođu.

### Pravilo sukoba i odbijene operacije

**Važi prva izmena koja stigne na server.** Server proverava dozvoljen prelaz statusa nad trenutnim stanjem zakupa, u transakciji sa zaključanim redom (`SELECT … FOR UPDATE`). Ako je zakup u međuvremenu promenjen tako da otkazivanje više nije dozvoljeno (npr. osoblje je odbilo zahtev), server vraća `409 nedozvoljen_prelaz`, a stanje ostaje kakvo je postavila prva izmena.

**Ista namera nije sukob.** Otkazivanje već otkazanog zakupa (npr. sa drugog uređaja) vraća trenutni zakup kao uspeh, bez nove izmene i bez novog zapisa u istoriji.

**Vreme servera važi.** Da li je otkazivanje besplatno odlučuje se po vremenu kada otkazivanje stigne na server, a ne po vremenu klika na telefonu, jer se sat telefona može pomeriti.

Kada server odbije operaciju iz reda, iznad liste zakupa i na detalju zakupa pojavljuje se kartica „Otkazivanje nije prošlo“ sa razlogom. Status zakupa na ekranu dolazi sa servera, pa korisnik vidi i stanje koje je pobedilo (npr. „odbijen“ uz razlog osoblja). Dugme „U redu“ uklanja odbijenu operaciju iz reda. Posle sledećeg uspešnog osvežavanja svi uređaji imaju isto stanje kao server.

### Stanje veze i odjava bez mreže

Traka na vrhu ekrana „Moji zakupi“ i detalja prikazuje ishod poslednjeg razgovora sa serverom i vreme poslednjeg uspešnog osvežavanja:

- „Povezano“: poslednji zahtev je uspeo,
- „Nema veze sa serverom“: zahtev nije stigao do servera (`server_nedostupan`),
- poruka greške: server je odgovorio i odbio zahtev.

„Nema veze“ i „server je odbio“ se razlikuju jer je samo prvo razlog za ponovni pokušaj. Stanje veze se ne čita iz mrežnih podešavanja telefona: telefon može imati mrežu, a server biti nedostupan.

Odjava bez mreže odmah važi na telefonu: briše se token i lokalni podaci, a korisnik dobija poruku da će prijava na serveru sama isteći.

### Plugin `nivo_baterije`

`plugins/nivo_baterije` je Flutter plugin, član workspace-a, sa Android implementacijom u Kotlinu i vezom preko Pigeon-a.

| Deo | Putanja |
| --- | --- |
| port `Baterija` i `StanjeBaterije` | `packages/domain/lib/src/uredjaj/baterija.dart` |
| opis API-ja za Pigeon | `plugins/nivo_baterije/pigeons/baterija_api.dart` |
| Kotlin implementacija | `plugins/nivo_baterije/android/src/main/kotlin/rs/raf/rentaluxury/nivo_baterije/NivoBaterijePlugin.kt` |
| Dart adapter `KanalBaterija` i `NepoznataBaterija` | `plugins/nivo_baterije/lib/src/nivo_baterije.dart` |

Android čita procenat (`BatteryManager`) i da li je telefon priključen na punjač (`ACTION_BATTERY_CHANGED`). Na Windowsu, macOS-u, Linuxu, iOS-u i webu plugin registruje `NepoznataBaterija`, koja vraća „stanje nepoznato“, pa aplikacija radi kao bez plugina.

Upotreba: `LokalniZakupiBloc` zavisi samo od porta. Dok red čeka, tajmer na 15 sekundi ne budi mrežu kada je baterija ispod 15 % bez punjača. Slanje pri pokretanju i na ručno osvežavanje radi i tada.

Generisani Pigeon kod je u repozitorijumu. Posle izmene opisa API-ja:

```powershell
Push-Location plugins/nivo_baterije
dart run pigeon --input pigeons/baterija_api.dart
Pop-Location
```

### Automatske provere za KT3

Testovi zajedničkih paketa izvršavaju se na VM-u i u Chrome-u (`dart_test.yaml`):

```powershell
foreach ($p in 'domain', 'blocs', 'api_mapping', 'api_client', 'ui_text') { Push-Location "packages/$p"; dart test; Pop-Location }
```

| Paket | Šta se proverava |
| --- | --- |
| `domain` | poslovna pravila, statusi, granice štednje baterije |
| `blocs` | podaci ostaju bez veze, razlikovanje „nema veze“ i „odbijeno“, odbijene operacije, potvrda odbijanja |
| `api_mapping` | zakup preživi put do JSON-a u lokalnoj bazi i nazad; akcije; sukob postaje `409 nedozvoljen_prelaz` |
| `api_client` | ključ u zaglavlju `Idempotency-Key`; 409 postaje odbijanje; prekid veze i istek roka postaju `server_nedostupan` |
| `ui_text` | različite poruke za „nema veze“ i „odbijeno“; nepoznat kod daje opštu poruku |

Test plugina (Pigeon kanal, platforma bez implementacije, kanal bez primaoca):

```powershell
Push-Location plugins/nivo_baterije
flutter test
Pop-Location
```

Serverska provera ključa i sukoba, uz pokrenut Compose:

```powershell
docker compose exec -T server dart run apps/server/bin/provera_kljuca.dart
```

Skripta šalje prave HTTP zahteve serveru i proverava: isti ključ dvaput daje jedan efekat i sačuvan odgovor; ponovljeno otkazivanje bez ključa je uspeh bez nove izmene; isti ključ sa drugim telom daje `422`; otkazivanje koje stigne posle odbijanja daje `409 nedozvoljen_prelaz`, a zakup ostaje odbijen. Probne podatke pravi i briše sama.

### Ručna provera rada bez mreže

Pre provere: `docker compose down -v`, zatim `docker compose up -d`, pa pokrenuti mobilnu aplikaciju i backoffice i prijaviti zakupca 1 i osoblje.

**Podaci bez mreže i red operacija**

1. Na telefonu otvoriti „Moji zakupi“; traka prikazuje „Povezano“ i vreme osvežavanja.
2. Zaustaviti server (`docker compose stop server`) ili uključiti režim rada u avionu na emulatoru, pa osvežiti listu: traka prikazuje „Nema veze sa serverom“, a lista i vreme poslednjeg osvežavanja ostaju.
3. Otvoriti zakup u statusu zahtev i otkazati ga: pojavljuje se poruka da je otkazivanje sačuvano i oznaka „Čeka slanje“, a dugme za otkazivanje nestaje.
4. Potpuno zatvoriti aplikaciju i ponovo je otvoriti: prijava, lista i oznaka „Čeka slanje“ su i dalje tu.
5. Vratiti server (`docker compose start server`) ili isključiti režim rada u avionu: u roku od 15 sekundi oznaka nestaje, a zakup je otkazan.
6. U bazi postoji tačno jedan ključ za tu operaciju:

```powershell
docker compose exec db psql -U rent_app -d rent_a_luxury -c "SELECT kljuc, status FROM kljucevi_operacija;"
```

**Sukob**

1. Na telefonu uključiti režim rada u avionu (server ostaje pokrenut) i otkazati zakup u statusu zahtev.
2. U backoffice-u odbiti isti zahtev uz razlog.
3. Na telefonu isključiti režim rada u avionu: iznad liste i na detalju pojavljuje se kartica „Otkazivanje nije prošlo“, zakup je odbijen, a na detalju se vidi razlog osoblja.
4. Dugme „U redu“ uklanja karticu.

**Plugin i baterija**

1. U Extended controls emulatora (Battery) postaviti 10 %, bez punjača.
2. Uz režim rada u avionu otkazati zakup, pa isključiti režim rada u avionu i ne dirati ekran: oznaka „Čeka slanje“ ostaje.
3. Uključiti punjač (AC charger): u roku od 15 sekundi operacija se šalje i oznaka nestaje.

### Poznata ograničenja KT3

- Bez mreže radi samo otkazivanje; plaćanje, nov zahtev i katalog zahtevaju server.
- Traka veze se menja posle pokušaja razgovora sa serverom, a ne u trenutku gubitka mreže.
- Ako server padne usred obrade, ključ ostaje zauzet bez odgovora, pa ponovljeni pokušaji dobijaju `409 kljuc_u_upotrebi` dok ključ ne istekne (24 sata).
- Otkazivanje sačuvano bez mreže može da stigne posle roka za besplatno otkazivanje; tada važi vreme servera.
