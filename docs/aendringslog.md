# Ændringslog

Her dokumenterer vi alle ændringer i projektet: hvad der er ændret, hvorfor, og hvordan man kan se at det virker. Nyeste ændring står øverst.

Hver ændring i koden laves på en branch og merges til `main` via en pull request. Ændringer der ikke er kode (server, domæne, GitHub-indstillinger) står også her, så hele gruppen kan se hvad der er gjort.

---

## Oversigt

Alle ændringer kort, nyeste øverst. Detaljerne står længere nede.

| Dato | Ændring |
|---|---|
| 29-11 | ER-diagram over databasen i README (PR #90) |
| 27-11 | README opdateret og oversigt i ændringsloggen (PR #89) |
| 27-11 | Tilgængelighed (PR #87) |
| 27-11 | Crawleren viser ikke længere databasens password (PR #86) |
| 27-11 | Søgning med de fleste ord, og crawling ud fra søge-loggen (PR #84) |
| 27-11 | Debian-sikkerhedsrettelser i backend-imaget (PR #85) |
| 26-11 | PostgreSQL i stedet for SQLite (PR #83, issue #68 og #69) |
| 26-11 | Offentligt monitoring-dashboard (PR #82) |
| 24-11 | Monitoring på serveren med Grafana Cloud (PR #81) |
| 23-11 | Monitoring med Prometheus og Grafana (PR #79) |
| 23-11 | Nginx 1.30.7 (sikkerhedsrettelse, PR #80) |
| 16-11 | Logning af søgninger (PR #74, issue #70) |
| 12-11 | requireLogin-middleware og HEAD-requests (PR #72, issue #31) |
| 12-11 | README på dansk (PR #71) |
| 10-11 | Nginx bliver på stable-sporet og henter Alpine-rettelser (PR #66) |
| 09-11 | Register-endpoint efter OpenAPI-spec'en (PR #65, issue #17) |
| 08-11 | Dependabot version updates (PR #60) |
| 08-11 | Firewall (ufw) og SESSION_KEY på serveren (ingen kodeændring) |
| 08-11 | Søgning med SQLite FTS5 (PR #58) |
| 08-11 | Harden Yourself: Trivy, security headers og session-cookie (PR #57) |
| 08-11 | Logget ind direkte efter registrering (PR #56) |
| 08-11 | Weather med Open-Meteo og cache (PR #55) |
| 07-11 | Integrationstests, unit tests og E2E-tests (PR #54) |
| 05-11 | Bcrypt og Security Breach (PR #53) |
| 04-11 | fail2ban på serveren (server-ændring) |
| 04-11 | HTTPS med Nginx og Let's Encrypt (PR #50) |
| 03-11 | PR- og issue-templates (PR #49) |
| 03-11 | CI/CD-oprydning (PR #48) |
| 03-11 | Branch protection på main (GitHub-indstilling, PR #47) |
| 03-11 | Linter (golangci-lint) i CI (PR #46) |
| 02-11 | Deploy uden tredjeparts-action og hash-pinning (PR #44) |
| 02-11 | Dependabot slået til (GitHub-indstilling) |
| 30-10 | Smoke test i CI (PR #38, Hawra) |
| 30-10 | Hadolint i CI (PR #37, Hawra) |
| 30-10 | Nginx reverse proxy i compose (Hawra) |
| 29-10 | Domæne: whoknows-gruppe2.dk (one.com) |
| 29-10 | Wikipedia-crawler (PR #36) |
| 29-10 | Brugere slettes ikke længere ved deploy (PR #35) |
| 29-10 | Frontend følger kravene til id'er og legacy-layout (PR #34) |
| 29-10 | Deployment flyttet fra Azure til DigitalOcean (PR #33) |

---

## 2026-11-29 · ER-diagram over databasen (PR #90)

**Hvad var galt**
- Databasen var ikke dokumenteret ét sted. Man skulle læse SQL-migreringerne for at se tabellerne. I lektion 10 nævner Anders ER-diagrammer som den måde, man dokumenterer relationelle databaser på.

**Hvad er ændret**
- `README.md`: nyt afsnit **Database** med et ER-diagram (Mermaid), som GitHub viser som en tegning. Det viser kolonner, typer, primær- og unikke nøgler og en kort forklaring for hver kolonne. Der er også en tabel over indexene, og det er forklaret, hvorfor der ikke er nogen relation mellem `users` og `pages`.

**Hvorfor**
- Diagrammet ligger i Git som tekst, så det kan opdateres i samme PR som migreringerne og ikke bliver forældet som et billede.

---

## 2026-11-27 · README opdateret og oversigt i ændringsloggen (PR #89)

**Hvad var galt**
- README passede ikke længere efter skiftet til PostgreSQL og monitoring: `go run .` virker ikke uden `DATABASE_URL`, mappe-oversigten manglede `migrations/`, `monitoring/` og backup-scriptet, og CD-afsnittet beskrev den gamle database.
- Det stod ingen steder samlet, hvordan vi arbejder (issues, Discussions, branches og PR'er).
- Ændringsloggen er lang, og det var svært at få overblik.

**Hvad er ændret**
- `README.md`: rettede afsnit om at køre projektet, mapperne og CD. Nyt afsnit **"Sådan arbejder vi"** og monitoring i teknologitabellen.
- `docs/aendringslog.md`: en **oversigt** øverst med én linje pr. ændring.

**Hvorfor**
- Dokumentationen skal passe med det, der faktisk kører, så en ny i gruppen kan komme i gang uden at spørge.

---

## 2026-11-27 · Tilgængelighed (PR #87)

**Hvad var galt** (de regler, Lighthouse og WAVE bruger)
| Problem | Hvor | Hvorfor er det et problem |
|---|---|---|
| Inputfelter uden label | Søgefeltet, login, register, skift password | En skærmlæser kan ikke sige, hvad feltet er til. "Username:" stod som tekst ved siden af feltet, ikke som en `<label>` |
| For lav kontrast | Footeren (`#888` på `#eee`, 2,9:1) og "Updated …" under vejret (`#888` på hvid, 3,5:1) | WCAG AA kræver mindst 4,5:1. Svagsynede kan ikke læse teksten |
| Ingen landmarks | Alle sider (kun `<div>`) | Skærmlæsere bruger `<header>`, `<main>` og `<footer>` til at hoppe direkte til indholdet |
| Fejlbeskeder bliver ikke læst op | "Error: …" på login, register m.fl. | Uden `role="alert"` opdager en skærmlæser ikke, at der kom en fejl |
| Ingen `autocomplete` | Login, register, skift password | Browsere og password-managere kan ikke udfylde felterne |

**Hvad er ændret**
- `header.html`: `<header>`, `<nav aria-label="Main">`, `<main>` og `<footer>` i stedet for `<div>`.
- Alle felter har `<label for="…">`. Søgefeltet har en label, der kun læses op (`.visually-hidden`), så det ser ud som før.
- Søgeformularen har `role="search"`, og søgefeltet er `type="search"`.
- Login og register: `autocomplete` (`username`, `current-password`, `new-password`, `email`), `required` og `type="email"` på e-mail.
- Fejlbeskeder har `role="alert"`.
- Vejr-tabellen har en `<caption>` (kun til skærmlæsere) og `scope="col"` på overskrifterne.
- `style.css`: grå tekst er `#555` (6,4:1 på `#eee` og 7,5:1 på hvid). Tydelig fokus-ramme, når man bruger tastaturet.
- Alle id'er, som simulatoren og testene bruger (`search-input`, `login-button` osv.), er uændrede, og siderne ser ud som før.

**Tests**
- `backend/accessibility_test.go`: alle felter på søgesiden, login, register og skift password har en label. Siderne har `lang`, `<main>`, `<nav>`, `<header>` og `<footer>`. Fejlbeskeder har `role="alert"`.

**Se at det virker**
- I Edge eller Chrome: F12 → **Lighthouse** → *Accessibility* → *Analyze page load* på https://whoknows-gruppe2.dk.

---

## 2026-11-27 · Crawleren viser ikke længere databasens password (PR #86)

**Hvad var galt**
- Crawlerens flag `-db` havde `DATABASE_URL` som standardværdi. Når crawleren fik et ukendt flag, skrev den hjælpeteksten med alle standardværdier, og dermed hele `DATABASE_URL` med **databasens password** i terminalen.

**Hvad er ændret**
- `backend/cmd/crawler/main.go`: `-db` har en tom standardværdi. Er den tom, læses `DATABASE_URL` først bagefter, så password'et aldrig kommer med i hjælpeteksten.

**Hvorfor**
- Hemmeligheder må ikke kunne havne i terminal-output, logs eller skærmbilleder.

**Efter merge**
- Password'et har været vist, så det skiftes på serveren (`ALTER USER` i PostgreSQL og `POSTGRES_PASSWORD` i `.env`).

**Se at det virker**
- `DATABASE_URL=postgres://u:HEMMELIG@x/db go run ./cmd/crawler -nope` skriver ikke `HEMMELIG`.

---

## 2026-11-27 · Søgning med de fleste ord, og crawling ud fra søge-loggen (PR #84)

**Hvad viste monitoring**
- Søge-loggen og Grafana viste, at **ca. 26 %** af søgningerne gav 0 resultater med SQLite FTS5. De fleste var spørgsmål som *"what is the best programming language for quantum computing?"*.
- Vi testede på siden: `quantum computing` gav 10 resultater, men hele spørgsmålet gav 0. Siderne fandtes altså. Problemet var, at søgningen krævede, at **alle** ord stod på siden, også "what", "is", "the" og "best".
- Efter skiftet til PostgreSQL (PR #83) faldt tallet til **ca. 16 %** (64 af 401 søgninger på 12 timer), fordi PostgreSQL's ordbog fjerner småord. Ordet "best" og lignende ord skulle dog stadig stå på siden.

**Hvad er ændret**
- `backend/search.go`: søgningen finder sider med **mindst ét** af ordene (`a | b`) i stedet for alle (`a & b`). Sider med **alle** ordene står først, og derefter sorteres efter `ts_rank`, så sider med flere af ordene og ord i titlen kommer højere.
- `backend/cmd/crawler`: nyt flag `-from-log`. Crawleren læser søge-loggen, finder de mest søgte søgninger uden resultater (`-top`, standard 30) og henter de artikler, **Wikipedias egen søgning** finder for hver af dem (`-per-query`, standard 5). Det er opgaven *Let them search*: logning viser, hvad brugerne søger efter, og det bestemmer, hvad der crawles.

**Hvorfor**
- Brugerne skriver hele spørgsmål, ikke enkelte nøgleord. En søgemaskine skal vise det bedste, den har, også når ikke alle ord passer.
- Crawling ud fra loggen henter det, brugerne faktisk savner, i stedet for at gætte på kategorier.

**Tests**
- `TestSearchShowsPagesWithAllWordsFirst`, `TestSearchFindsPagesThatDoNotHaveEveryWord` (spørgsmålet fra loggen), `TestSearchRanksPagesWithMoreOfTheWordsHigher` og `TestSearchWithOnlyStopWordsReturnsNothing`.
- `backend/cmd/crawler`: `TestMissingQueriesFromTheSearchLog` og `TestSearchWikipedia` (mod en falsk Wikipedia).

**Efter merge (på serveren)**
```bash
/opt/whoknows/backup-db.sh
docker exec whoknows-backend ./crawler -from-log logs/searches.log -top 30 -per-query 5
```

**Se at det virker**
- Grafana → *Andel uden resultat over tid* skal falde efter deployet, og igen efter crawlingen.

---

## 2026-11-27 · Debian-sikkerhedsrettelser i backend-imaget (PR #85)

**Hvad var galt**
- Trivy stoppede alle pull requests: `debian:bookworm-slim`, som backend-imaget bygger på, havde **4 HIGH-sårbarheder** i `libpam` (bl.a. CVE-2025-6020). Rettelsen findes i Debian (`1.5.2-6+deb12u3`), men det officielle image var ikke genopbygget endnu.

**Hvad er ændret**
- `backend/Dockerfile`: `apt-get update && apt-get upgrade -y`, når imaget bygges, så vi får Debians rettelser med det samme. Det er samme løsning som `apk upgrade` i Nginx-imaget (PR #66).

**Hvorfor**
- Vi skal ikke vente på, at Debian-holdet genopbygger deres image, før en sikkerhedsrettelse kommer med.
- Trivy og branch protection gjorde, at det blev opdaget, før et sårbart image kunne komme i produktion.

---

## 2026-11-26 · PostgreSQL i stedet for SQLite (PR #83, issue #68 og #69)

**Hvad var galt**
- SQLite er én fil, og kun én kan skrive ad gangen. Vi har allerede set `database is locked`, da mange registrerede sig samtidig, og simulatoren laver flere og flere brugere og søgninger.
- Opgaven *Upgrade the Database*: SQLite holder ikke til skalering og ydelse, og valget skal diskuteres offentligt.

**Valg** (diskuteret i GitHub Discussion #78)
| Valg | Hvorfor |
|---|---|
| **PostgreSQL** frem for MySQL | Søgning er vores vigtigste funktion, og PostgreSQL har indbygget fuldtekstsøgning med stemming og rangering. Mange kan skrive samtidig. Open source og ikke ejet af en virksomhed. |
| **Intet ORM**, driveren `pgx` med `database/sql` | Vi skriver allerede SQL, og vores forespørgsler er få. Søgeforespørgslen er lettere at styre i ren SQL. |
| **goose** til migreringer | Tabellerne laves i versionerede SQL-filer (`backend/migrations/`), som køres ved opstart. goose husker i `goose_db_version`, hvad der er kørt. |
| **På dropletten** frem for managed database | KPI'erne viste ca. 10 % CPU og 26 % RAM brugt. En managed database koster ca. $15 om måneden ekstra. PostgreSQL har `mem_limit: 512m` og ingen åbne porte. |

**Hvad er ændret**
- `backend/migrations/00001_create_tables.sql`: `users` og `pages` som før, men med `BOOLEAN`, `TIMESTAMPTZ` og `GENERATED BY DEFAULT AS IDENTITY`.
- `backend/migrations/00002_search_index.sql` (**Indexing**): kolonnen `search_vector` (`tsvector`) udregnes af PostgreSQL selv (`GENERATED ... STORED`), så vi ikke længere har brug for triggers som med FTS5. Der er et **GIN-index** på den. Ord i titlen har vægt A og ord i teksten vægt B. Danske sider bruger den danske ordbog.
- `backend/search.go`: `plainto_tsquery` og `ts_rank` i stedet for FTS5 `MATCH` og `bm25`. Titlen tæller 10 gange så meget som teksten, som før.
- `backend/db.go` (ny): forbindelse via `DATABASE_URL`, venter på databasen ved opstart og kører migreringerne. Der står intet password i koden.
- **Flytning af data:** første gang appen starter på serveren, kopieres brugere og sider fra den gamle `app.db` (mountet read-only), men kun hvis PostgreSQL ingen sider har. Admin fra SQLite overskriver standard-admin fra migreringen, så serverens rigtige password bliver bevaret.
- Alle SQL-kald bruger `$1, $2` i stedet for `?`.
- `backend/cmd/crawler`: skriver til PostgreSQL og ligger nu i app-imaget (`docker exec whoknows-backend ./crawler`).
- `compose.yml`: PostgreSQL lokalt og i CI. `compose.prod.yml`: PostgreSQL på serveren med password fra `.env` og data i volumet `postgres-data`. Mangler `POSTGRES_PASSWORD`, stopper deployet, før noget bliver ændret.
- `ci.yml`: test-jobbet har en PostgreSQL-service. Hver test får sit eget schema (`backend/testdb_test.go`).
- `scripts/backup-db.sh` (ny): backup med `pg_dump` i stedet for at kopiere SQLite-filen.

**Tests**
- Alle eksisterende tests kører nu mod PostgreSQL (57 tests).
- Nye: `TestSearchIgnoresStopWords`, `TestSearchInDanishUsesTheDanishDictionary`, `TestSearchCanUseTheGINIndex` (EXPLAIN viser `pages_search_vector_idx`), `TestImportFromSQLite` (brugere, sider, datoer, admin-password, og at importen ikke kører to gange) og `TestImportWithoutSQLiteFileDoesNothing`.
- Kørt lokalt med en SQLite-fil som serverens (3.325 brugere og 417 sider): alt blev importeret, admin beholdt sit password, en genstart importerede ikke igen, og register, login, søgning og weather virker.

**Før merge (på serveren, én gang)**
```bash
cd /opt/whoknows
cp app.db db-backups/app-before-postgres.db
echo "POSTGRES_PASSWORD=$(openssl rand -hex 24)" >> .env
```

**Efter merge**
- `docker logs whoknows-backend | grep Imported` viser, hvor mange brugere og sider der blev kopieret.
- Backup-scriptet skiftes ud: `cp` indholdet af `scripts/backup-db.sh` til `/opt/whoknows/backup-db.sh` og kør det én gang.

**Fravalgt**
- Søgningen kræver stadig, at alle ord står på siden (`plainto_tsquery`). At finde sider med de fleste ord er en separat ændring, så vi kan måle effekten i Grafana for sig.

---

## 2026-11-26 · Offentligt monitoring-dashboard (PR #82)

**Hvad var galt**
- Prometheus på serveren sendte ingen tal til Grafana Cloud. Tokenen lå ikke på serveren, da containeren blev startet, så Docker lavede en tom **mappe** med navnet `grafana-cloud-token`. Bagefter brugte vi en token, der kun havde **read**-rettighed (`401 invalid scope requested`).
- Antal-tallene på dashboardet (fx "Brugere i alt") stod med rød, fordi Grafanas standard er rød over 80.

**Hvad er gjort**
- På serveren: mappen er erstattet af en fil med en token fra policyen med `metrics:write`, og containeren er lavet på ny (`docker compose up -d --force-recreate prometheus`). Fundet med `docker logs whoknows-prometheus`.
- `monitoring/grafana/dashboards/whoknows.json`: antal-tallene har én fast farve. Kun "Søgninger uden resultat" har grøn, orange og rød.
- Dashboardet er importeret i Grafana Cloud og delt offentligt, så det kan ses uden login: https://dreamycaravan440.grafana.net/public-dashboards/37e50f266f314afa9bb21bf85f9115dc
- Den offentlige kopi i Grafana Cloud bruger datakilden direkte i stedet for variablen, fordi offentlige dashboards ikke understøtter variabler.
- Linket er sendt til underviseren i `repositories.py` (opgaven *Monitoring PR*, PR #51 i underviserens repo).

**Første tal fra serveren**
- 3.325 brugere, ca. 400 aktive i dag, og 491 af 1.921 søgninger (ca. 26 %) uden resultat.

---

## 2026-11-24 · Monitoring på serveren med Grafana Cloud (PR #81)

**Hvad var galt**
- Monitoring (PR #79) kørte kun lokalt. Anders skal kunne se vores dashboard (opgaven *Monitoring PR*), og det skal vise rigtige tal fra serveren.
- Anders anbefaler, at monitoring **ikke** kører på samme server som appen: går serveren ned, går monitoring også ned, og så kan man ikke se, hvad der skete.

**Valg**
| Mulighed | Valgt? | Hvorfor |
|---|---|---|
| Grafana Cloud (gratis) | ✅ | Dashboard og database ligger hos Grafana, ikke på dropletten. Gratis. |
| Ny droplet kun til monitoring | ❌ | Ca. $6 + moms om måneden ekstra og mere at vedligeholde |
| Prometheus og Grafana på samme droplet | ❌ | Imod Anders' anbefaling, og dropletten har kun 2 GB RAM |

**Hvad er ændret**
- `monitoring/prometheus.agent.yml` (ny): Prometheus i **agent-mode**. Den henter `/metrics` fra appen hvert 15. sekund, ligesom lokalt, og sender tallene til Grafana Cloud med `remote_write`. Den gemmer kun en lille buffer selv.
- `compose.prod.yml`: ny service `prometheus` (`prom/prometheus:v3.15.1`) uden åbne porte og med `mem_limit: 256m`, så den ikke kan tage hukommelsen fra appen.
- `.github/workflows/cd.yml`: kopierer også `monitoring/prometheus.agent.yml` til serveren.
- `monitoring/grafana/dashboards/whoknows.json`: dashboardet bruger en datakilde-variabel, så den samme fil virker både lokalt og i Grafana Cloud.

**Hemmeligheder**
- API-tokenen til Grafana Cloud står kun på serveren i `/opt/whoknows/secrets/grafana-cloud-token` og aldrig i Git. Prometheus læser den med `password_file`.
- Instance ID (`3799470`) og URL'en er ikke hemmelige og står i konfigurationen.

**Før merge (på serveren, én gang)**
```bash
mkdir -p /opt/whoknows/secrets && chmod 700 /opt/whoknows/secrets
nano /opt/whoknows/secrets/grafana-cloud-token   # indsæt tokenen
chmod 644 /opt/whoknows/secrets/grafana-cloud-token
chown -R deploy:deploy /opt/whoknows/secrets
```
Mappen er kun åben for `deploy`. Filen skal kunne læses af Prometheus i containeren, som ikke kører som `deploy`.

**Se at det virker**
- `docker logs whoknows-prometheus` viser ingen fejl om `remote_write`.
- I Grafana Cloud: Explore → `whoknows_users_total` viser antal brugere fra serveren.

---

## 2026-11-23 · Monitoring med Prometheus og Grafana (PR #79)

**Hvad var galt**
- Vi havde kun health monitoring (Postman: er siden oppe?) og søge-loggen. Vi kunne ikke se over tid, hvordan brugerne bruger produktet.
- Anders' krav til opgaven *Monitoring*: monitoring skal være **brugerfokuseret** ("monitoring is for asking questions"), ikke CPU og RAM, og vi skal kunne begrunde, hvorfor vi måler netop det.

**Hvad vi måler, og hvorfor**
| Spørgsmål om brugerne | Måling | Hvorfor |
|---|---|---|
| Finder brugerne det, de søger efter? | `whoknows_searches_total{source, results}` (`found`/`none`) | Søgning er produktets kerne. Søge-loggen viste, at 23 % ikke fandt noget, og nu kan vi se, om tallet falder, når vi forbedrer søgningen. |
| Kan brugerne komme ind? | `whoknows_logins_total{result}` og `whoknows_registrations_total{result}` | Mange fejlede logins eller afviste registreringer betyder, at brugerne går i stå eller at nogen prøver at gætte passwords. |
| Hvor mange bruger produktet? | `whoknows_users_total` og `whoknows_active_users_today` | Vokser vi? Hvor mange er aktive, og ikke bare oprettet? |
| Hvor længe venter brugerne? | `whoknows_request_duration_milliseconds{route}` og `whoknows_http_responses_total{route, status}` | Langsomme sider og fejlsider (5xx) er det, brugeren mærker. |

**Hvad er ændret**
- `backend/metrics.go` (ny): tællerne med Prometheus' Go-bibliotek (`client_golang`), en middleware der måler hvert request, og `/metrics`. Opbygningen er som i Anders' eksempel (`whoknows_variations`, branch `monitoring`): Counter, Histogram og Gauge, `/metrics` og samme navne for svar og svartid.
- `backend/main.go` og `backend/searchlog.go`: tællerne kaldes ved login, registrering og søgning.
- Route-mønsteret bruges som label (fx `/api/search`), ikke den fulde URL, så hver søgning ikke bliver en ny tidsserie.
- Aktive brugere tælles i hukommelsen pr. dag. Kun antallet vises, aldrig brugernavne.
- `nginx/nginx.conf` og `nginx/nginx.prod.conf`: `/metrics` giver `404` udefra. Prometheus henter tallene direkte fra `backend:8080` i Docker-netværket.
- `monitoring/prometheus.yml` (ny): Prometheus henter fra appen hvert 15. sekund (pull).
- `monitoring/grafana/` (ny): Grafana får Prometheus som datakilde og dashboardet **"Who Knows – brugerne"** automatisk ved opstart. Dashboardet ligger i Git (`whoknows.json`).
- `compose.yml`: Prometheus og Grafana i profilen `monitoring`, så CI og `docker compose up` kører som før.

**Tests**
- `backend/metrics_test.go`: `/metrics` viser målingerne, søgninger tælles som `found`/`none`, logins og registreringer tælles efter resultat, antal brugere, aktive brugere pr. dag og route-mønstre.
- Kørt lokalt: `/metrics` giver `404` gennem Nginx, Prometheus' targets er `up`, og alle 10 forespørgsler i dashboardet virker.

**Se at det virker (lokalt)**
- `docker compose --profile monitoring up --build`
- Søg og log ind på http://localhost:8080, og åbn Grafana på http://localhost:3000 (admin / admin) → Dashboards → Who Knows → **Who Knows – brugerne**.

**Mangler**
- Det kører kun lokalt. Serveren kom i PR #81 (Grafana Cloud).

---

## 2026-11-23 · Nginx 1.30.7 (sikkerhedsrettelse, PR #80)

**Hvad var galt**
- Trivy stoppede alle pull requests: `nginx:1.30.6-alpine` havde **6 kendte sårbarheder i selve Nginx** (4 CRITICAL, 2 HIGH), bl.a. en use-after-free i Nginx' worker-proces (CVE-2026-113425).
- Rettelsen findes i Nginx 1.30.7. `apk upgrade` i vores Dockerfile hjælper ikke her, fordi Nginx-pakken kommer fra Nginx' eget image og ikke fra Alpine.

**Hvad er ændret**
- `nginx/Dockerfile`: `FROM nginx:1.30.6-alpine` → `FROM nginx:1.30.7-alpine`. Det er en patch-opdatering på stable-sporet, ligesom vores Dependabot-regel tillader.

**Hvorfor**
- Det er Nginx, der tager imod al trafik fra internettet, så en CRITICAL-sårbarhed dér skal rettes med det samme.
- Trivy i CI og branch protection gjorde, at det blev opdaget, før en sårbar version kunne deployes igen.

**Se at det virker**
- Trivy på det nye image: 0 HIGH/CRITICAL.

---

## 2026-11-16 · Logning af søgninger (PR #74, issue #70)

**Hvad var galt**
- Vi vidste ikke, hvad brugerne søger efter, eller hvilke søgninger der ikke giver resultater. Crawleren hentede bare artikler om programmering, uden at vi vidste, om det var det, brugerne ville have.
- Opgaven *Let them search* siger: brug logning til at se, hvad brugerne søger efter, og brug det til at vælge, hvad der skal crawles.

**Hvad er ændret**
- `backend/searchlog.go` (ny): hver søgning skrives som én linje JSON i `logs/searches.log` med Go's indbyggede `log/slog`. Både søgesiden (`source: "web"`) og API'et (`source: "api"`) logges. Eksempel:
  ```json
  {"time":"2026-11-16T13:22:12Z","level":"INFO","msg":"search","query":"kubernetes","language":"en","results":0,"source":"web","logged_in":false,"duration_ms":0}
  ```
- Søgningen gøres ens før den logges: små bogstaver og ét mellemrum, så "  Python  Tutorial" og "python tutorial" tæller som den samme. Meget lange søgninger forkortes til 200 tegn.
- **Ingen persondata:** brugernavn og IP-adresse logges ikke, kun om brugeren er logget ind. Filen har rettighederne `0600`.
- `backend/cmd/searchstats` (ny): læser loggen og viser antal søgninger, søgninger pr. dag, de mest søgte og **de mest søgte uden resultater**. Det er listen over, hvad crawleren skal hente.
- `backend/Dockerfile`: `searchstats` bygges med ind i imaget.
- `compose.prod.yml`: `/opt/whoknows/logs` er mountet som `/app/logs`, så loggen bliver bevaret ved deploy.

**Hvorfor sådan**
- Anders skriver *"Do not overengineer this task"* og foreslår at skrive linjer til en fil og bruge sprogets indbyggede logning. ELK eller Datadog bruger meget hukommelse og tager lang tid at sætte op.
- **En fil og ikke en tabel i databasen:** logningen giver ikke ekstra skrivninger i SQLite, som kun kan have én skriver ad gangen, og den skal ikke flyttes med, når vi skifter til PostgreSQL.
- **JSON-linjer** er et struktureret format. Hver linje kan læses af et program (`searchstats`, `jq` eller senere et log-system), og det er nemt at tælle på.
- `duration_ms` og `results` kan senere bruges til monitoring og KPI'er (søgninger pr. dag).

**Tests**
- `TestSearchesAreLogged`: API og søgeside logger søgning, sprog, antal resultater og kilde.
- `TestSearchLogHasNoPersonalData`: brugernavn og IP kommer ikke i loggen.
- `TestEmptySearchesAreNotLogged`, `TestNormalizeQuery`, `TestOpenSearchLogAppendsToFile`.
- `cmd/searchstats`: `TestSummarize` og `TestSummarizeShowsOnlyTop`.

**Se at det virker (på serveren)**
- `tail -n 5 /opt/whoknows/logs/searches.log`
- `docker exec whoknows-backend ./searchstats`

**Bemærk**
- Filen vokser. Én linje fylder ca. 180 bytes, så 100.000 søgninger er ca. 18 MB. Bliver den for stor, kan den roteres med `logrotate`.

---

## 2026-11-12 · requireLogin-middleware og HEAD-requests (PR #72, issue #31)

**Hvad var galt**
- Sider, der kræver login, tjekkede det selv inde i hver handler (`if !isLoggedIn(c) {...}`). Det samme tjek stod to steder, og en ny side kunne let glemme det.
- Gin svarer `404` på HEAD-requests, fordi vi kun havde lavet GET-routes. Derfor gav `curl -I https://whoknows-gruppe2.dk/` `404`, selv om siden virker. HEAD bruges af overvågningsværktøjer og til at tjekke, om en side svarer.

**Hvad er ændret**
- `backend/main.go`: ny middleware `requireLogin`. Uden login sendes en browser til `/login` (303), og API-kald får `401` med `{"statusCode":401,"message":"You are not logged in"}`.
- Routes, der kræver login, ligger nu i en route-gruppe: `loggedIn := router.Group("/", requireLogin)`. Det er `/change-password` og `/api/change-password`. Login-tjekket er fjernet fra selve handlerne.
- Ny hjælpefunktion `getAndHead`, som laver både GET og HEAD for hver side. Serveren sender ingen body med på HEAD.
- Logout og de offentlige sider (søgning, vejr, login og register) kræver stadig ikke login, ligesom i OpenAPI-spec'en.

**Før**
```go
router.GET("/change-password", func(c *gin.Context) {
	if !isLoggedIn(c) {
		c.Redirect(http.StatusSeeOther, "/login")
		return
	}
	...
})
```

**Efter**
```go
loggedIn := router.Group("/", requireLogin)
getAndHead(loggedIn, "/change-password", func(c *gin.Context) { ... })
loggedIn.POST("/api/change-password", changePassword)
```

**Hvorfor**
- Login-kravet står ét sted. En ny side, der kræver login, skal bare lægges i gruppen.
- `curl -I` og overvågning giver nu det rigtige svar (`200`).

**Tests**
- `TestProtectedRoutesRequireLogin`: redirect til `/login`, `401` fra API'et, og adgang efter login.
- `TestPublicRoutesDoNotRequireLogin`: søgning, login og register virker uden login.
- `TestHeadRequestsWork`: HEAD giver `200` uden body på de offentlige sider og `303` på `/change-password` uden login.

**Se at det virker**
- `curl -I https://whoknows-gruppe2.dk/` giver `HTTP/1.1 200 OK`.
- `curl -i -X POST https://whoknows-gruppe2.dk/api/change-password` giver `401`.

---

## 2026-11-12 · README på dansk (PR #71)

**Hvad var galt**
- README'en var på engelsk og bestod af løse afsnit, der var tilføjet hen ad vejen. Den startede med linteren og forklarede ikke, hvad projektet er.
- Nogle afsnit passede ikke længere: deploy med `docker run` og `docker restart` (vi bruger nu `docker compose`), og appen på `http://157.245.66.153` i stedet for domænet med https.
- Installationskommandoerne til `prek` havde ødelagte links.

**Hvad er ændret**
- `README.md` er skrevet om på dansk og starter med, hvad projektet er, og et link til siden.
- Nye afsnit: en tegning af, hvordan koden går fra push til server, en tabel over teknologier og en oversigt over mapperne.
- Afsnittene om CI/CD, server og backup beskriver det, der kører nu.

**Hvorfor**
- En ny i gruppen, eller en censor, skal kunne forstå projektet og køre det uden at spørge nogen.

**Se at det virker**
- Åbn repoet på GitHub og læs README'en fra toppen.

---

## 2026-11-10 · Nginx bliver på stable-sporet og henter Alpine-rettelser (PR #66)

**Hvad var galt**
- Dependabot foreslog i PR #61 at opdatere `nginx:1.30.6-alpine` til `nginx:1.31.7-alpine`. Trivy-jobbet fejlede: det nye image havde **12 kendte sårbarheder** (1 CRITICAL i brotli, 11 HIGH i curl, expat og libx11).
- Vores nuværende image har **0**. Det "nye" image var bygget på Alpine 3.24.2, mens vores er på 3.24.4 med sikkerhedsrettelserne.
- Nginx har to spor: **stable** (lige minor-version, fx 1.30) og **mainline** (ulige, fx 1.31). Mainline-imaget var ikke genopbygget med de nyeste rettelser.

**Hvad er ændret**
- `.github/dependabot.yml`: for `nginx` ignoreres minor- og major-opdateringer, så Dependabot kun foreslår patch-opdateringer på stable-sporet (1.30.x).
- PR #61 lukkes uden merge.
- `nginx/Dockerfile`: `RUN apk upgrade --no-cache`. Samme dag kom der 2 nye HIGH-sårbarheder i `libxslt` (CVE-2026-87636 og CVE-2026-9947) i vores eget 1.30.6-image. Alpine havde allerede rettelsen (1.1.43-r4), men nginx-imaget var ikke genopbygget endnu, så Trivy stoppede alle PR'er. Nu henter vi Alpines rettelser selv, når imaget bygges.

**Hvorfor**
- En nyere version er ikke altid mere sikker. Trivy i CI og branch protection gjorde, at en opdatering med en CRITICAL-sårbarhed ikke kunne komme i produktion, selv om den kom automatisk fra Dependabot.
- `apk upgrade` gør, at vi ikke skal vente på, at nginx-holdet genopbygger deres image, før en rettelse fra Alpine kommer med.
- Når næste stable-version (1.32) kommer, opdaterer vi manuelt, og Trivy tjekker den på samme måde.

**Se at det virker**
- PR #61 → Checks → `trivy` viser de 12 fund.
- `docker run --rm -v /var/run/docker.sock:/var/run/docker.sock aquasec/trivy:0.69.3 image --severity HIGH,CRITICAL --ignore-unfixed nginx:1.30.6-alpine` → 0.

---

## 2026-11-09 · Register-endpoint efter OpenAPI-spec'en (PR #65, issue #17)

**Hvad var galt**
- `POST /api/register` svarede `201` med `{"status", "message", "user"}` ved succes og `400` ved manglende felter. Spec'en siger `200` med `AuthResponse` og `422` med `HTTPValidationError`.
- E-mailen blev ikke tjekket, og en bruger med et navn eller en e-mail, der allerede fandtes, gav `500`.
- Feltet `password2` fra spec'en blev ignoreret.

**Hvad er ændret**
- Succes: `200` med `{"statusCode": 200, "message": "User registered successfully"}`.
- Ugyldigt input: `422` med en fejl pr. felt, fx `{"detail": [{"loc": ["body", "email"], "msg": "You have to enter a valid email address", "type": "value_error"}]}`.
- Tjek i `validateRegistration`:
  - username, email og password skal være udfyldt (`missing`)
  - e-mailen skal være gyldig (`net/mail`)
  - `password2` skal passe, hvis den er sendt med. Den er valgfri i spec'en
  - brugernavnet og e-mailen må ikke være i brug i forvejen
- I browseren vises den første fejl på register-siden (`422`), og det brugeren har skrevet, bliver stående.
- `APIUserCreatedResponse` er fjernet. Register bruger `AuthResponse` ligesom login.
- **Tests:** 6 integrationstests: svarformatet, manglende felter, ugyldig e-mail, `password2`, dublet-brugernavn og dublet-e-mail, og fejlbeskeden i browseren.

**Hvorfor**
- *Commence the rewrite*: "You must adhere to the provided OpenAPI specification exactly." Klienter som simulatoren forventer de statuskoder og felter, der står i spec'en.

**Se at det virker**
- `curl -X POST -d "username=x&email=bad&password=y" https://whoknows-gruppe2.dk/api/register` → `422` med `detail`.
- `cd backend && go test ./...` → `ok`

---

## 2026-11-08 · Dependabot version updates (PR #60)

**Hvad**
- Ny fil `.github/dependabot.yml`. Dependabot tjekker hver uge, om der er nye versioner, og laver en pull request for:
  - Go-pakker (`backend/go.mod`)
  - Base-images i `backend/Dockerfile` og `nginx/Dockerfile`
  - GitHub Actions i `.github/workflows`, også de låste commit-hashes
  - Playwright (`e2e/package.json`)
- Små opdateringer (minor og patch) af Go-pakker og alle Actions samles i én PR, så der ikke kommer for mange.
- Hver Dependabot-PR kører gennem hele CI, også `trivy`, og skal være grøn, før den kan merges.

**Hvorfor**
- Dependabot **alerts** var allerede slået til, men de giver kun besked, når en sårbarhed er kendt. Med **version updates** holder vi os opdateret hele tiden, så sårbarheder bliver rettet, før vi selv skal finde dem.
- Trivy fandt i PR #57 en gammel `golang.org/x/net` med en HIGH-sårbarhed. Den slags opdatering kommer nu automatisk som en PR.
- Vi har låst Actions til commit-hashes (sikkerhed). Uden Dependabot ville de aldrig blive opdateret.

**Se at det virker**
- GitHub → Insights → Dependency graph → Dependabot: alle fem økosystemer står der med "Last checked".
- Dependabot-PR'er dukker op under Pull requests med titler som `deps(go): …`.

---

## 2026-11-08 · Firewall (ufw) og SESSION_KEY på serveren (ingen kodeændring)

**Hvad**
- **ufw** er slået til på dropletten:
  - Standard: al indgående trafik afvises, udgående er tilladt.
  - Kun **22/tcp** (SSH), **80/tcp** (HTTP) og **443/tcp** (HTTPS) er åbne, både for IPv4 og IPv6.
  - Logging er slået til (low).
- **`SESSION_KEY`** er sat i `/opt/whoknows/.env` med en tilfældig nøgle (`openssl rand -hex 32`). Filen har `chmod 600` og ejes af `deploy`, så kun den bruger, CD deployer som, kan læse den. Den er ikke i Git.

**Hvorfor**
- **Firewall:** kun de porte, vi bruger, skal kunne nås udefra. Alt andet, fx en database eller appen på 8080, er lukket, selv hvis noget ved en fejl kommer til at lytte på en port.
- Docker åbner selv porte, der står under `ports:` i compose, uden om ufw. Derfor bruger backenden kun `expose: 8080`, så den kun kan nås gennem Nginx.
- **SESSION_KEY:** session-cookien signeres med den nøgle (se PR #57). Når den ligger fast på serveren, bliver brugerne ikke logget ud ved hvert deploy, og den kendes ikke af andre.

**Se at det virker**
- På serveren: `sudo ufw status verbose`
- Udefra er 22, 80 og 443 åbne, mens 8080, 3000 og 5432 er lukkede.
- `ls -l /opt/whoknows/.env` viser `-rw------- deploy deploy`.

---

## 2026-11-08 · Søgning med SQLite FTS5 (PR #58)

**Hvad**
- Søgningen bruger nu **FTS5** (Full Text Search) i stedet for `content LIKE '%…%'`. Koden ligger i `backend/search.go`.
- `pages_fts` er en virtuel FTS5-tabel over `title` og `content`. Den gemmer ikke teksten selv (`content='pages'`), men peger på rækkerne i `pages` via `rowid`.
- Tre **triggers** (`pages_fts_insert`, `pages_fts_update`, `pages_fts_delete`) holder indekset opdateret, når `pages` ændres, også når crawleren skriver til databasen.
- Ved opstart laves tabellen og triggerne, hvis de mangler, og indekset bygges fra `pages` (`'rebuild'`). Så får databasen på serveren et indeks med de sider, der allerede findes, uden at vi skal gøre noget manuelt.
- Resultaterne sorteres efter **relevans** med `bm25`. Et ord i titlen tæller 10 gange så meget som et ord i teksten. Højst 50 resultater.
- `tokenize='porter unicode61'`: "languages" finder også "language", og æ, ø, å virker.
- Hvert ord i søgningen sættes i anførselstegn (`ftsQuery`), så tegn som `"`, `-`, `*` og ord som `AND`/`NOT` ikke giver fejl. Alle ordene skal findes på siden.
- `SearchAPI` og `HTMLSearchFunctionData` bruger nu samme funktion, `searchPages`, i stedet for to kopier af den samme kode.
- **Tests** (`backend/search_test.go`): relevans, ordformer, flere ord, specialtegn, at triggerne følger med ved update og delete, at en gammel database uden FTS får et indeks ved opstart, og `ftsQuery`. Plus en benchmark.

**Hvorfor**
- Opgaven *SQLite FTS5* (uge 8): hurtigere søgning med FTS5, triggers så de to tabeller er konsistente, og sortering efter relevans.
- **Måling** (`go test -bench Search -run '^$'`, 5.000 sider): `LIKE` 32,7 ms pr. søgning, FTS5 0,7 ms. Det er ca. 47 gange hurtigere.

**LIKE og FTS5**
- `LIKE '%ord%'` er simpel og finder også dele af ord, men den skal læse hele teksten på hver side ved hver søgning (intet indeks kan bruges med `%` foran), og den kan ikke sortere efter relevans.
- FTS5 slår op i et indeks over ordene, så den er meget hurtigere, og den kan sortere efter relevans og finde ordformer. Til gengæld fylder indekset ekstra, triggerne gør skrivning en smule langsommere, og den finder hele ord, ikke dele af ord ("prog" finder ikke "programming").

**Begrænsninger ved SQLite**
- Kun én kan skrive ad gangen (derfor `busy_timeout`, se PR #55).
- Databasen er en fil på én server, så appen kan ikke skaleres til flere servere uden at skifte til fx PostgreSQL.
- Ingen brugere og rettigheder i selve databasen.

**Se at det virker**
- Søg på https://whoknows-gruppe2.dk efter fx "programming languages": siden med det i titlen kommer først.
- `cd backend && go test ./...` → `ok`

---

## 2026-11-08 · Harden Yourself: Trivy, security headers og session-cookie (PR #57)

**Hvad vi fandt (før)**
- **Mozilla Observatory** gav https://whoknows-gruppe2.dk **C (50/100)**, 3 af 12 tests fejlede: ingen `Content-Security-Policy`, ingen `X-Frame-Options` og ingen `X-Content-Type-Options`. Nginx viste også sin version i `Server`-headeren.
- **Trivy** fandt 1 HIGH-sårbarhed i backend-imaget: `golang.org/x/net` v0.60.0 (CVE-2026-78661, Denial of Service), rettet i v0.62.0. Nginx-imaget og Debian-pakkerne var rene.
- Session-cookien var signeret med en nøgle, der stod i koden (`0123456789abcdef…`) og dermed på GitHub. Med den kan alle lave en cookie, hvor de er logget ind som en anden bruger. Cookien var heller ikke `Secure`.

**Hvad vi har ændret**
- `golang.org/x/net` er opdateret til v0.62.0.
- `nginx/security-headers.conf` med `Content-Security-Policy`, `X-Frame-Options: DENY`, `X-Content-Type-Options: nosniff` og `Referrer-Policy`. Den bruges både på serveren og lokalt/i CI, så E2E-testene tjekker, at siden virker med headerne. `server_tokens off` skjuler Nginx-versionen.
- Session-nøglen læses fra miljøvariablen `SESSION_KEY`. Uden den laver appen en tilfældig nøgle ved hver opstart (sikker, men brugerne logges ud ved genstart). På serveren kan den sættes i `/opt/whoknows/.env`, som `compose.prod.yml` læser.
- Session-cookien er `Secure`, når brugeren er på https (Nginx sender `X-Forwarded-Proto`). Over http på IP-adressen (simulatoren) virker login stadig.
- **CI:** nyt job `trivy`, der bygger begge images og scanner dem. Det fejler ved HIGH eller CRITICAL, som har en rettelse. Trivy køres fra sit Docker-image låst til et digest i stedet for `trivy-action`, fordi trivy-action og Trivy v0.69.4 blev kompromitteret i et supply chain-angreb i marts 2026. CI har nu også `permissions: contents: read`.
- **Branch protection:** `trivy` er tilføjet til de krævede checks, så en PR med en kendt HIGH- eller CRITICAL-sårbarhed ikke kan merges.
- **CD:** efter deploy scannes siden med Mozilla Observatory, og karakteren vises i jobbets summary. Under B giver en advarsel.
- **Tests:** 4 nye Go-tests (`backend/security_test.go`): cookien er `Secure`, `HttpOnly` og `SameSite=Lax` over https, ikke `Secure` over http, og nøglen kommer fra `SESSION_KEY` eller er tilfældig.

**Hvorfor**
- Opgaven *Harden Yourself* (uge 9): scan koden/containeren og websitet, og overvej at gøre det til en del af CI/CD.
- Opgaven *Security hardening for GitHub Actions*: mindst mulige rettigheder og låste versioner.
- Vi har valgt **Trivy** (frem for Snyk og Docker Scout), fordi den ikke kræver en konto eller et token og scanner både Debian-pakker og Go-afhængigheder. **Detectify** kræver en konto. **Lynis** kører på selve serveren og er ikke en del af denne ændring.

**Se at det virker**
- https://developer.mozilla.org/en-US/observatory/analyze?host=whoknows-gruppe2.dk efter deploy
- GitHub → Actions → CI: jobbet `trivy` er grønt. CD → summary viser Observatory-karakteren.
- `curl -I https://whoknows-gruppe2.dk/` viser de nye headers.

---

## 2026-11-08 · Logget ind direkte efter registrering (PR #56)

**Hvad**
- `registerUser` gemmer nu brugernavnet i sessionen, når brugeren er oprettet, så brugeren er logget ind med det samme.
- I browseren sendes brugeren til forsiden (`/`) i stedet for login-siden, og log ud-linket med brugernavnet vises. API-kald får stadig `201` og nu også session-cookien.
- Kan sessionen ikke gemmes, er brugeren stadig oprettet og sendes til login-siden som før.
- **Tests:** 2 nye integrationstests (`TestRegisterLogsTheUserIn` og `TestRegisterThroughTheAPIAlsoLogsTheUserIn`). Playwright-testene i `e2e/tests/auth.spec.js` er opdateret: en ny bruger er logget ind efter registrering, kan logge ud og ind igen, og et forkert password giver en fejl.

**Hvorfor**
- Opgaven *User feedback survey* (uge 8): brugerne vil være logget ind efter registrering i stedet for at skulle logge ind igen.

**Se at det virker**
- Registrér en ny bruger på https://whoknows-gruppe2.dk/register: du lander på forsiden med "Log out [brugernavn]".
- `cd backend && go test ./...` → `ok`

---

## 2026-11-08 · Weather med Open-Meteo og cache (PR #55)

**Hvad**
- Ny side `GET /weather` og nyt endpoint `GET /api/weather` med vejrudsigten for København de næste 7 dage (vejr, max/min-temperatur og nedbør). `/api/weather` svarer med `{"data": {...}}`, som `StandardResponse` i OpenAPI-spec'en.
- Koden ligger i `backend/weather.go`. Backenden henter udsigten fra **Open-Meteo** og gemmer den i en **cache i 30 minutter**. En `sync.Mutex` sørger for, at kun én request ad gangen henter, så mange brugere på én gang ikke giver mange kald.
- Er Open-Meteo nede, vises den sidst gemte udsigt. Findes der ingen, viser siden en besked, og API'et svarer `503`.
- Link **Weather** (`#nav-weather`) i navigationen.
- **Tests:** 6 nye Go-tests (`backend/weather_test.go`) mod en **falsk Open-Meteo** i en `httptest`-server: udsigten vises rigtigt, cachen gør at Open-Meteo kun kaldes én gang, den gamle udsigt bruges når Open-Meteo fejler, fejlbesked uden udsigt, og oversættelsen af vejrkoder. 1 ny Playwright-test (`e2e/tests/weather.spec.js`) klikker på Weather-linket mod den rigtige Open-Meteo.
- **Dockerfile:** bygger nu hele pakken (`go build .`) i stedet for kun `main.go`, ellers kom `weather.go` ikke med. Rodcertifikaterne kopieres fra Go-imaget, fordi `debian:bookworm-slim` ikke har dem, og uden dem kan backenden ikke kalde Open-Meteo over HTTPS. CI's `build`-job bygger også hele pakken.
- **Fejl fundet af E2E-testene og rettet:** når to brugere registrerede sig samtidig, fik den ene `500`, fordi SQLite var låst af den anden ("database is locked"). Med 20 samtidige registreringer fejlede 9. Databasen åbnes nu med `busy_timeout(5000)`, så en request venter op til 5 sekunder på låsen i stedet for at fejle. Ny integrationstest `TestManyUsersCanRegisterAtTheSameTime` fejler uden rettelsen og består med den.

**Hvorfor**
- Opgaven *Consumer report* (uge 4): en weather-side med udsigten, integration med en 3. parts-tjeneste, og at integrationen testes i pipelinen. Simulatoren besøger også `/weather` og `/api/weather`.
- **Open-Meteo:** gratis til ikke-kommerciel brug, ingen API-nøgle (så ingen hemmelighed at gemme) og op til 10.000 kald om dagen.
- **Backend i stedet for frontend:** så virker cachen for alle brugere, og vi undgår browserens placering (geolocation), som kræver HTTPS og brugerens tilladelse.
- **Cache (skalering):** med 30 minutter kalder vi Open-Meteo højst ca. 48 gange i døgnet, uanset hvor mange brugere der er. Skal det skaleres til flere servere, kan cachen flyttes til en fælles cache som Redis.
- **Fast by:** søgemaskinen har ingen placering for brugeren, så vi viser København.

**Se at det virker**
- `cd backend && go test ./...` → `ok`
- https://whoknows-gruppe2.dk/weather viser en tabel med 7 dage, og https://whoknows-gruppe2.dk/api/weather giver JSON.
- GitHub → Actions → CI: `test` og `e2e` er grønne.

---

## 2026-11-07 · Integrationstests, unit tests og E2E-tests (PR #54)

**Hvad**
- **Integrationstests** (`backend/integration_test.go`, 12 tests): hver test starter hele appen med `setupRouter()` i en `httptest`-server med sin egen tomme SQLite-database og sender rigtige HTTP-requests med cookies. De tester:
  - register og login, forkert password, manglende felter, dublet-brugernavn
  - at passwords gemmes som bcrypt-hash
  - login i browseren, log ud-linket og logout
  - søgning, også på sprog, og søgning uden `q`
  - Security Breach: tvunget password-skift, blokering, de tre valideringsregler, og at det gamle password ikke virker bagefter
  - at forsiden og login-siden har de selectors, simulatoren bruger
- **Unit tests** (`backend/password_test.go`, 3 tests): `hashPassword` og `checkPassword` alene: rigtigt og forkert password, salt, og passwords over 72 bytes.
- **E2E-tests** med Playwright (`e2e/`, 5 tests), opsat som `07._E2E` i semester-repoet: en Chromium-browser søger, registrerer, logger ind og ud, og prøver et forkert password.
- **CI:** nyt job `e2e`, der starter appen med `docker compose`, kører Playwright og gemmer rapporten som artifact. `test`-jobbet kører `go test -v`. CD venter på hele CI, også `e2e`.
- **Branch protection:** `e2e` er tilføjet til de krævede checks.
- `main()` er delt op, så routes og middleware ligger i `setupRouter()`, som testene kan starte.
- **Fejl fundet af testene og rettet:** søgning gav `500`, hvis en side manglede `last_updated`, fordi `SELECT *` scannede `NULL` ind i en tekst. Søgningen nævner nu kolonnerne og bruger `COALESCE(last_updated, '')`.

**Hvorfor**
- Opgaven *Implement tests* (uge 9): integrationstests er et krav, E2E-tests tæller som integrationstests, og unit tests er valgfrie, men "nice to have a few".
- Eksamenskravet *You must perform testing*.

**Testtyper vi ikke har lavet**
- **Load/performance tests:** appen har få brugere, og simulatoren viser allerede, hvordan den klarer sig under belastning.
- **Mock-tests af databasen:** vi tester mod en rigtig SQLite-database i en temp-fil i stedet, fordi det er lige så hurtigt og tester de rigtige SQL-queries.
- **Tests af crawleren:** den kalder Wikipedia over nettet, og den kører kun manuelt.

**Se at det virker**
- `cd backend && go test ./...` → `ok`
- GitHub → Actions → CI: jobbene `test` og `e2e` er grønne, og `playwright-report` kan hentes som artifact.

---

## 2026-11-05 · Bcrypt og Security Breach (PR #53)

**Hvad**
- Passwords gemmes nu som **bcrypt-hash** i stedet for klartekst (`hashPassword` og `checkPassword` i `backend/main.go`). Det gælder både register, login og skift af password.
- Ny kolonne `must_change_password` i `users`.
- `migrateUsers` kører ved opstart: den tilføjer kolonnen, hasher alle passwords der stadig står i klartekst, og markerer de brugere som `must_change_password = 1`. Den kan køre flere gange uden at gøre skade, fordi den kun rører passwords, der ikke allerede er hashes.
- Ny side `/change-password` og nyt endpoint `POST /api/change-password`:
  - Siden fortæller brugeren om sikkerhedsbruddet.
  - Det nye password skal have mindst 8 tegn, skrives to gange ens og være forskelligt fra det gamle.
- Middleware `requirePasswordChange`: en bruger, der skal skifte password, bliver sendt til skifte-siden fra alle andre sider. API-kald får `403`. Kun skifte-siden, logout og CSS er tilladt.
- Login giver `403` med "Password must be changed" for API-kald og sender browseren til `/change-password`, når brugeren er markeret.

**Hvorfor**
- Opgaven *Security Breach* (uge 9): hackeren har adgang til databasen, og brugerne skal informeres og tvinges til at skifte password.
- Passwords i klartekst betyder, at alle kan læse dem, hvis databasen bliver stjålet. Bcrypt er langsom med vilje og bruger salt, så de ikke kan slås op i tabeller eller gættes hurtigt.
- Hele databasen må anses som kompromitteret, så **alle eksisterende brugere** skal skifte password, ikke kun de 20 fra listen på Teams. De brugere fra listen, vi har tjekket, findes ikke længere i databasen, fordi `DROP TABLE users` slettede brugere ved hvert deploy indtil PR #35.

**Se at det virker**
- Testet i Docker mod en gammel database med klartekst: migrering, login med 403 og redirect, blokering af andre sider, alle tre valideringsregler, skift af password, gammelt password afvist, nyt password virker, nye brugere får hash uden tvang, og genstart hasher ikke igen.
- `golangci-lint`: 0 issues.

**Bemærk**
- Første opstart på serveren hasher alle eksisterende brugere. Det tager ca. 1 minut, og siden svarer ikke imens.
- Backups fra før denne ændring i `/opt/whoknows/db-backups` indeholder stadig klartekst-passwords. De bliver slettet automatisk efter 14 dage.
- Brugere fra simulatoren bliver også tvunget til at skifte password og får `403` ved login, indtil de har gjort det.

---

## 2026-11-04 · fail2ban på serveren (server-ændring)

**Hvad**
- `fail2ban` er installeret på dropletten og slået til ved opstart (`systemctl enable --now fail2ban`).
- Ubuntus standardopsætning bruges: jail'en `sshd` læser SSH-loggen (systemd journal) og blokerer en IP med nftables i 10 minutter efter 5 mislykkede login-forsøg inden for 10 minutter.
- Login med password var allerede slået fra (`PasswordAuthentication no`), så man kun kan logge ind med SSH-nøgle.

**Hvorfor**
- Opgaven *fail2ban* (uge 9).
- Fra 25. okt. til 4. nov. var der over 5.500 mislykkede login-forsøg fra over 700 forskellige IP-adresser i `/var/log/auth.log`. Robotterne kan ikke komme ind uden nøgle, men de fylder loggen og bruger ressourcer.

**Se at det virker**
- `sudo fail2ban-client status sshd` viser antal mislykkede forsøg og hvilke IP'er der er blokeret. Den første IP blev blokeret få sekunder efter start.
- Vores egne logins og GitHub Actions bruger SSH-nøgle, så de fejler ikke og bliver ikke blokeret.

---

## 2026-11-04 · HTTPS med Nginx og Let's Encrypt (PR #50)

**Hvad**
- **Certifikat:** Hentet fra Let's Encrypt med certbot (Docker, `--standalone`) for `whoknows-gruppe2.dk`. Ligger på serveren i `/etc/letsencrypt/live/whoknows-gruppe2.dk/` og udløber 1. feb. 2027. Appen var stoppet i 12 sekunder, mens certifikatet blev lavet. Ingen mail er registreret hos Let's Encrypt.
- **`nginx/nginx.prod.conf`:** Nginx-konfiguration til serveren:
  - `http://whoknows-gruppe2.dk` sendes videre til `https://` (301).
  - Port 443 bruger certifikatet med TLS 1.2 og 1.3 og sender `Strict-Transport-Security`.
  - Kald direkte på IP-adressen (fx simulatoren via `repositories.py`) virker stadig over http, fordi certifikatet kun gælder for domænet.
  - `/.well-known/acme-challenge/` bruges til at forny certifikatet uden at stoppe Nginx.
- **`nginx/Dockerfile`:** eget Nginx-image med konfigurationen bygget ind, låst til `nginx:1.30.6-alpine`.
- **`compose.prod.yml`:** appen og Nginx kører sammen på serveren. Appen er kun tilgængelig for Nginx (`expose`), ikke direkte fra internettet.
- **`cd.yml`:** bygger også Nginx-imaget (tag `nginx-sha-<commit>` i samme pakke som appen), kopierer `compose.prod.yml` til serveren og starter begge med `docker compose`.
- `nginx/nginx.conf` og `compose.yml` er uændrede og bruges stadig lokalt og i CI.

**Hvorfor**
- Opgaven *Setup HTTPS* (uge 9), efter Anders' eksempel i `whoknows_variations` (branch `tls`).
- Uden HTTPS sendes passwords og session-cookies ukrypteret over nettet.

**Testet lokalt**
- Nginx-imaget og appen kørt sammen i Docker med et testcertifikat: `nginx -t` OK, IP over http giver 200, domæne over http giver 301 til https, https giver 200, `/api/search` virker, HSTS-header er sat, og acme-stien virker.
- Hadolint godkender `nginx/Dockerfile`.

**Efter merge**
- CD erstattede den gamle `docker run`-container med `whoknows-backend` og `whoknows-nginx` via compose. Port 8080 er ikke længere åben udefra.
- Tjekket på serveren: `https://whoknows-gruppe2.dk` giver 200 med gyldigt certifikat, `http://whoknows-gruppe2.dk` giver 301 til https, `http://157.245.66.153` giver stadig 200, og HSTS-headeren er sat.

**Fornyelse af certifikatet**
- `/opt/whoknows/renew-cert.sh` kører certbot med `--webroot` (Nginx kører videre) og genindlæser Nginx bagefter med `nginx -s reload`.
- Cron hos root kører den hver nat kl. 03:30 og logger til `/var/log/renew-cert.log`. Certbot fornyer kun, når der er under 30 dage tilbage.
- Certbot venter med vilje et tilfældigt antal minutter, når den kører automatisk. Test derfor med: `/opt/whoknows/renew-cert.sh --dry-run --no-random-sleep-on-renew` (bestod 2026-11-04).

**Opdateret andre steder**
- `repositories.py` hos underviseren: PR #44 i underviserens repo ændrer `backend` og `frontend` til `https://whoknows-gruppe2.dk/`.
- Postman-monitoren *WhoKnows Uptime* kalder nu `https://whoknows-gruppe2.dk/api/search?q=test`.

---

## 2026-11-03 · PR- og issue-templates (PR #49)

**Hvad**
- `.github/PULL_REQUEST_TEMPLATE.md`: hver ny PR starter med felterne *Hvad*, *Hvorfor* og *Hvordan er det testet*, og en tjekliste: grøn CI, ændringslog opdateret, ingen hemmeligheder i koden, endpoints følger OpenAPI.
- `.github/ISSUE_TEMPLATE/bug_report.yml`: formular til fejl med hvad der sker, hvordan man genskaber den, hvad der burde ske, hvor fejlen sker og log. Får labelen `bug`.
- `.github/ISSUE_TEMPLATE/feature_request.yml`: formular til nye funktioner og kursusopgaver med hvad, hvorfor, hvornår den er færdig, og link til opgaven. Får labelen `enhancement`.
- `.github/ISSUE_TEMPLATE/config.yml`: tomme issues er stadig tilladt.

**Hvorfor**
- Opgaverne *GitHub Pull Request template* (uge 3), *Create an issue template* (uge 4) og *Create an issue template* (uge 7).
- Alle PR'er og issues bliver skrevet på samme måde, så det er nemt at se, hvad en ændring gør, og hvornår en opgave er færdig. Tjeklisten minder om ændringsloggen.

**Se at det virker**
- *Pull requests → New pull request*: beskrivelsen er udfyldt med skabelonen.
- *Issues → New issue*: man kan vælge mellem *Fejl* og *Ny funktion eller opgave*.

---

## 2026-11-03 · CI/CD-oprydning (PR #48)

**Hvad**
- **CI er delt op i tre jobs:** `lint` (golangci-lint og Hadolint), `test` (`go test`) og `build` (build, Docker og smoke test). `build` kører kun, hvis `lint` og `test` er grønne.
- **CD venter på CI:** CD startede før samtidig med CI ved hvert push til `main`. Nu starter CD først, når CI er færdig på `main`, og kun hvis CI er grøn (`workflow_run`). CD kan også startes manuelt fra Actions-fanen (`workflow_dispatch`).
- **Image-tag med commit:** Docker-imaget får både `:latest` og `:sha-<commit>`. Serveren kører nu det præcise `sha`-image, som CI har testet.
- **Gamle triggers fjernet:** CI kørte også ved push til `feature/ci-cd` og `feature/smoke-testing`. Nu kun ved push til `main` og ved PR'er.
- **Branch protection:** de krævede checks er ændret fra `lint` og `test-build` til `lint`, `test` og `build`.

**Hvorfor**
- Separate jobs gør det tydeligt, hvad der fejler (lint, test eller build), og lint og test kører samtidig, så CI bliver hurtigere.
- Før kunne en commit på `main` blive deployet, selv om CI fejlede på den. Nu kommer kun kode, der har bestået CI, på serveren.
- Med `:latest` alene kan man ikke se, hvilken version der kører, og man kan ikke rulle tilbage. Med `sha`-tagget kan man se versionen med `docker ps` og deploye en ældre version igen.

**Se at det virker**
- GitHub → Actions → CI viser tre jobs: `lint` og `test` side om side, derefter `build`.
- CD starter først, når CI på `main` er grøn.
- På serveren: `docker ps` viser imaget `ghcr.io/devops-gruppe-2/search-engine:sha-<commit>`.

**Rulle tilbage**
```bash
IMAGE=ghcr.io/devops-gruppe-2/search-engine:sha-<gammel commit>
docker pull $IMAGE
docker stop whoknows-backend && docker rm whoknows-backend
docker run -d --name whoknows-backend --restart unless-stopped -p 80:8080 -v /opt/whoknows/app.db:/app/app.db $IMAGE
```

---

## 2026-11-03 · Branch protection på main (GitHub-indstilling, PR #47)

**Hvad**
- `main` er beskyttet under *Settings → Branches*:
  - Alle ændringer skal ind via en pull request. Man kan ikke pushe direkte til `main`.
  - CI-jobbene `lint` og `test-build` skal være grønne, før der kan merges.
  - Branchen skal være opdateret med `main`, før den merges (*strict*), så testene har kørt på den kode, der faktisk kommer på `main`.
  - Force push og sletning af `main` er ikke tilladt.
- Der kræves ingen godkendelse fra et andet gruppemedlem. Vi koordinerer reviews over telefon.
- Admins kan stadig gå udenom i en nødsituation.

**Hvorfor**
- Opgaven *Branch protection rules* (uge 4).
- Ændringer er blevet lagt direkte på `main` og merget uden at CI var kørt færdig. Nu kan der ikke komme kode på `main`, som fejler lint eller test.

**Se at det virker**
- En PR med rød CI kan ikke merges: knappen *Merge pull request* er grå.
- `git push origin main` bliver afvist.

---

## 2026-11-03 · Linter (golangci-lint) i CI (PR #46)

**Hvad**
- Nyt job `lint` i `ci.yml`, der kører golangci-lint v2.14.0 på `backend/` med reglerne i `backend/.golangci.yml`. Samme version som i `prek.toml`, så lokalt og CI giver samme resultat.
- `.golangci.yml` er rettet til v2-formatet: `disable-all` og `run.verbose` findes ikke i v2 og er erstattet med `default: standard`.
- Den eksisterende kode havde 13 fund, som er rettet:
  - **errcheck (6):** fejl fra `Close()` og `router.Run()` blev ignoreret. Nu bliver de logget, eller ignoreret med vilje (`_ =`).
  - **noctx (7):** databasekald brugte `Exec`, `Query` og `Ping` uden context. Nu bruges `...Context`-varianterne med requestens context, så et kald stoppes, hvis brugeren lukker forbindelsen.

**Hvorfor**
- Eksamenskrav: *Ensure software quality (static analysis / linting)*. Før kørte linteren kun lokalt for dem, der havde sat prek op.

**Se at det virker**
- GitHub → Actions → CI: jobbet *lint* er grønt. Fejler linteren, bliver PR'en rød.
- Lokalt: `cd backend && golangci-lint run ./...` giver `0 issues`.

---

## 2026-11-02 · Deploy uden tredjeparts-action og hash-pinning (PR #44)

**Hvad**
- `cd.yml` deployer nu med almindelig `ssh` i stedet for `appleboy/ssh-action`.
- SSH-nøglen skrives til en fil på GitHubs runner med `chmod 600` og slettes igen bagefter i et `if: always()`-step.
- `ssh-keyscan` gemmer serverens host key, så forbindelsen ikke stopper ved "are you sure?".
- Alle actions i `ci.yml` og `cd.yml` er låst til en commit-hash, fx `actions/checkout@fbc6f39... # v5`.

**Hvorfor**
- I uge 9 (*Security in GitHub*) blev `appleboy/ssh-action` brugt som eksempel på, at man ikke blindt skal give sine credentials til fremmed kode. Vi gav den vores private nøgle.
- Et versionstag som `@v5` kan flyttes til ny kode. En commit-hash kan ikke ændres, så vi ved præcis hvilken kode der kører i vores pipeline.

**Se at det virker**
- GitHub → Actions → CD: trinene *Deploy to DigitalOcean droplet* og *Remove SSH key* er grønne.

---

## 2026-11-02 · Dependabot slået til (GitHub-indstilling)

**Hvad**
- Dependabot alerts var allerede slået til. Dependabot security updates er slået til under *Settings → Advanced security*.

**Hvorfor**
- At holde pakker opdateret er den bedste måde at undgå kendte sikkerhedshuller (uge 9).

**Resultat**
- Dependabot fandt 30 alerts. Alle ligger i `legacy/src/backend/requirements.txt` (den gamle Python 2-app, som ikke kører nogen steder). Vores Go-backend havde ingen alerts.
- Dependabot oprettede selv PR #39-#42, som opdaterer de gamle Python-pakker. De kan lukkes, fordi legacy-koden ikke bruges.

---

## 2026-10-30 · Smoke test i CI (PR #38, Hawra)

**Hvad**
- `scripts/smoke-test.sh` henter forsiden og tjekker at den indeholder "¿Who Knows?".
- CI starter hele projektet med `docker compose up` og kører testen. Projektet stoppes igen bagefter.

**Hvorfor**
- Opgaven *Smoke testing* (uge 8): et hurtigt tjek af at systemet overhovedet starter og svarer.

---

## 2026-10-30 · Hadolint i CI (PR #37, Hawra)

**Hvad**
- Første trin i CI lint'er `backend/Dockerfile` med Hadolint.

**Hvorfor**
- Opgaven *Run hadolint locally and setup in CI pipeline* (uge 8). Hadolint finder dårlige vaner i Dockerfiles, fx images uden fast version.

**Mangler**
- Alle i gruppen skal også prøve at køre `hadolint backend/Dockerfile` lokalt.

---

## 2026-10-30 · Nginx reverse proxy i compose (Hawra)

**Hvad**
- `nginx/nginx.conf` og en Nginx-container i `compose.yml`, som sender trafik videre til Go-appen.

**Bemærk**
- Deployet til serveren bruger ikke `compose.yml`, så Nginx kører kun når man starter projektet med `docker compose up`. Det er forberedelse til HTTPS.

---

## 2026-10-29 · Domæne: whoknows-gruppe2.dk (one.com)

**Hvad**
- Domænet `whoknows-gruppe2.dk` er registreret på one.com med voucher fra Teams og aktiveret med MitID hos Punktum.dk.
- A-record for `whoknows-gruppe2.dk` peger på serveren `157.245.66.153`. Standard A/AAAA-records fra one.com er slået fra.

**Hvorfor**
- Forberedelse til *Setup HTTPS* (uge 9). Et certifikat kræver et domæne.

**Bemærk**
- `www` er ikke sat op. Det er valgfrit, og så skal `www` bare udelades i certbot-kommandoen.
- Gratis i 12 måneder. Abonnementet skal opsiges efter eksamen.

---

## 2026-10-29 · Wikipedia-crawler (PR #36)

**Hvad**
- `backend/cmd/crawler/main.go` er et separat Go-program, der henter artikler fra Wikipedia-kategorier via Wikipedias API og gemmer dem i tabellen `pages`.
- Søgeresultater viser nu kun de første 300 tegn af artiklen.
- Kørt på serveren: 419 artikler fra *Programming languages*, *Programming paradigms* og *Computer programming*, som blev til 417 unikke sider.

**Hvorfor**
- Søgningen gav ingen resultater, fordi `pages` var tom. Den oprindelige `whoknows.db` kunne ikke hentes, fordi serveren fra uge 1 er lukket.
- Første del af *Let them search* (uge 10): scrape og indeksér indhold.

**Hvordan**
- Bruger API'et i stedet for at scrape HTML, fordi API'et giver ren tekst og stabile felter.
- Sender en User-Agent og venter 200 ms mellem kald, så Wikipedia ikke belastes.
- `INSERT ... ON CONFLICT DO UPDATE`, så en ny kørsel opdaterer artikler i stedet for at lave dubletter.
- Se README-afsnittet *Wikipedia Crawler* for hvordan den køres.

---

## 2026-10-29 · Brugere slettes ikke længere ved deploy (PR #35)

**Hvad**
- `DROP TABLE IF EXISTS users` er fjernet fra `backend/schema.sqlite`.
- Admin-brugeren indsættes med `INSERT OR IGNORE`.

**Hvorfor**
- Filen køres hver gang appen starter, så alle brugere blev slettet ved hvert deploy.

---

## 2026-10-29 · Frontend følger kravene til id'er og legacy-layout (PR #34)

**Hvad**
- Fælles header og footer med `#nav-login`, `#nav-register` og `#nav-logout`.
- `#login-button` på `/login`. Login-formularen poster til `/api/login`.
- Login, register og logout sender browseren videre til en side i stedet for at vise JSON. API-kald uden `Accept: text/html` får stadig JSON.
- `GET /api/logout` som i OpenAPI-spec'en (`POST` virker stadig).
- `/` er søgesiden, og `style.css` bliver nu serveret med legacy-styling.

**Hvorfor**
- Simulatoren klikker rundt på siden og bruger de id'er, der står i *The Frontend Structure* i `commence_the_rewrite.md`.
- Feedback i uge 9: "Barely a website. No search results."

---

## 2026-10-29 · Deployment flyttet fra Azure til DigitalOcean (PR #33)

**Hvad**
- Appen kører på en DigitalOcean-droplet (`157.245.66.153`) i stedet for Keamandens Azure-VM.
- GitHub Actions logger ind som brugeren `deploy` via secrets `VM_HOST`, `VM_USER` og `VM_SSH_KEY`.
- Appen kører på port 80. Databasen ligger i `/opt/whoknows/app.db` og blev kopieret fra den nyeste backup på Azure.
- Daglig backup kl. 02:00 med cron i `/opt/whoknows/db-backups`. Backups ældre end 14 dage slettes.
- Postman-monitoren *WhoKnows Uptime* kalder `GET /api/search?q=test` hver time og sender mail ved fejl.
- `repositories.py` hos underviseren er opdateret med den nye IP (PR #41 i underviserens repo).

**Hvorfor**
- Keamanden forlod gruppen, og deployment må ikke afhænge af hans Azure-konto.

**Mangler**
- Backups ligger kun på samme server som databasen. De bør også kopieres et andet sted hen.

---

## Skabelon til nye ændringer

```markdown
## ÅÅÅÅ-MM-DD · Kort titel (PR #nr)

**Hvad**
- ...

**Hvorfor**
- ...

**Se at det virker**
- ...
```
