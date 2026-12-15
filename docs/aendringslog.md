# Ændringslog

Alle ændringer i projektet, nyeste øverst: hvad problemet var, hvad vi gjorde, og hvorfor. Detaljer som kode, kommandoer og tests står i den pull request, der linkes til. Ændringer, der ikke er kode (server, domæne, GitHub-indstillinger), står her også.

---

## Oversigt

| Dato | Ændring |
|---|---|
| 10-12 | Kopi af database-backups på monitoring-dropletten (PR #98) |
| 15-12 | Rettelser efter tjek af alle opgaver (PR #107) |
| 13-12 | Release v1.0.0, oprydning og genstart af app-serveren (ingen kodeændring) |
| 13-12 | SLA med mere om SLI og SLO (PR #106) |
| 13-12 | .env i .gitignore (PR #105) |
| 13-12 | Nyt Grafana-dashboard på engelsk (PR #104) |
| 13-12 | Kortere SLA (PR #103) |
| 11-12 | SLA med SLO og SLI (PR #99) |
| 11-12 | Swap på monitoring-dropletten (PR #98) |
| 10-12 | Monitoring på sin egen droplet, lavet med Terraform (PR #97) |
| 03-12 | Mere hukommelse til Grafana (PR #94) |
| 03-12 | Grafana og Prometheus på vores egen droplet i stedet for Grafana Cloud (PR #93) |
| 30-11 | SonarCloud og rettelser af dens fund (PR #92) |
| 29-11 | Kortere ændringslog (PR #91) |
| 29-11 | ER-diagram over databasen (PR #90) |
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

## 2026-12-15 · Rettelser efter tjek af alle opgaver (PR #107)
Vi gik alle Anders' opgaver igennem før eksamen og fandt fire ting.

**1. Det gamle Grafana-link gav 404**
**Problem:** I Anders' `repositories.py` står vores monitoring-link stadig som `whoknows-gruppe2.dk/grafana/`. Det virker ikke, fordi Grafana er flyttet til sin egen droplet.
**Løsning:** Nginx sender `/grafana/` videre til https://monitoring.whoknows-gruppe2.dk/.
**Hvorfor:** Så linket virker, uanset om Anders har merget vores nye link.

**2. Ingen licens**
**Problem:** Repoet er offentligt, men der stod ikke, hvad andre må bruge koden til.
**Løsning:** Ny fil `LICENSE` med MIT, den samme som den gamle app havde.
**Hvorfor:** Uden licens må andre faktisk ikke bruge koden.

**3. Appen kørte som root i containeren**
**Problem:** SonarCloud fandt, at backenden kørte som root. Det var den eneste sårbarhed, den havde.
**Løsning:** `backend/Dockerfile` laver en bruger `whoknows` (UID 10001), og appen kører som den. På serveren ejer den bruger nu mappen med søge-loggen (`chown -R 10001:10001 /opt/whoknows/logs`).
**Hvorfor:** Bryder nogen ind i appen, har de ikke root-rettigheder i containeren.

**4. Logout gav 401**
**Problem:** Hvis man kaldte `/api/logout` uden at være logget ind, fik man 401. OpenAPI-spec'en siger kun 200.
**Løsning:** Nu svarer den 200 med "You are already logged out". Testen er rettet.
**Hvorfor:** Vi skal følge spec'en, og det er ikke en fejl at logge ud to gange.

---

## 2026-12-13 · Release v1.0.0, oprydning og genstart (ingen kodeændring)
- **Release v1.0.0** med alt siden v0.2.0, fordi opgaven "Software Maintenance" beder om en endelig version.
- **Discussion #78 og #88 lukket**, fordi beslutningerne er taget.
- **Gamle branches slettet** (7 stk.). Alle hørte til PR'er, der var merget.
- **App-serveren genstartet**, fordi den skrev "System restart required" efter sikkerhedsopdateringer. Den var oppe igen efter ca. 38 sekunder.
- **Dependabot-PR'er merget** (#95, #100, #101, #102): ny Nginx, Playwright, setup-node og Go-pakker.

---

## 2026-12-13 · SLA med mere om SLI og SLO (PR #106)
**Problem:** Den korte SLA var for kort. Den forklarede ikke ordentligt SLI og SLO.
**Løsning:** SLA'en har nu alle afsnit fra opgaven. Den forklarer SLI, SLO og fejlbudget, og hvor man kan se tallene på dashboardet.
**Hvorfor:** Den skal være let at læse, men stadig vise, at vi forstår SLI og SLO.
**Se det:** [docs/sla.md](sla.md)

---

## 2026-12-13 · .env i .gitignore (PR #105)
**Problem:** På monitoring-serveren viste `git status` filen `.env` med Grafana-passwordet. Den var ikke skjult for Git.
**Løsning:** `.env` står nu i `.gitignore`.
**Hvorfor:** Så passwords aldrig kommer i Git ved et uheld.

---

## 2026-12-13 · Nyt Grafana-dashboard på engelsk (PR #104)
**Problem:** Anders kunne ikke lide vores dashboard. Det var på dansk, graferne havde tilfældige farver, og det var svært at overskue.
**Løsning:** Dashboardet er lavet om. Det er på engelsk og har seks tal øverst (oppetid, brugere, aktive i dag, søgninger, søgninger uden resultat, serverfejl). Under dem er der grafer for søgning, brugere og svartid. Hver ting har sin faste farve: grøn er godt, orange er en advarsel, og rød er dårligt. Svartiden har en rød stiplet linje ved 500 ms, som er vores SLA.
**Hvorfor:** Så man kan se med det samme, om alt er i orden. Vi kiggede på andre gruppers dashboards for at få idéer.
**Se det:** https://monitoring.whoknows-gruppe2.dk/

---

## 2026-12-13 · Kortere SLA (PR #103)
**Problem:** SLA'en var for lang og svær at læse.
**Løsning:** Nu er den kort. SLA, SLO og SLI står i én tabel.
**Hvorfor:** Anders vil have et kort overblik.
**Se det:** [docs/sla.md](sla.md)

---

## 2026-12-11 · SLA med SLO og SLI (PR #99)
**Problem:** Vi havde ingen aftale om, hvad brugerne kan regne med: hvor tit siden er oppe, hvor hurtig den er, og hvor hurtigt vi retter fejl. Opgaven kræver en offentlig SLA.
**Løsning:** `docs/sla.md` med scope, oppetid (99 %), svartid (p95 under 500 ms), responstider efter alvor, sikkerhed og GDPR. Den har også SLI'er (det vi måler) med Prometheus-forespørgsler og SLO'er (vores interne mål), som er strengere end SLA'en, plus et fejlbudget.
**Hvorfor:** Vi lover ikke for meget, fordi systemet kører på én server. 99 % giver plads til ca. 7 timers nedetid om måneden. SLO'erne (fx 99,5 %) er strengere, så vi opdager problemer, før vi bryder løftet. Forespørgslerne er testet mod vores egen Prometheus.
**Se det:** [docs/sla.md](sla.md)

---

## 2026-12-11 · Swap på monitoring-dropletten (PR #98)
**Problem:** Monitoring-dropletten gik i stå kort efter start. Den har 1 GB RAM og ingen swap. Grafana (op til 512 MB), Prometheus (256 MB), Nginx og Ubuntu brugte tilsammen mere, end der var. Både SSH og dashboardet holdt op med at svare, og vi måtte genstarte den fra DigitalOcean.
**Løsning:** 2 GB swap-fil (`/swapfile`), som er slået til nu og står i `/etc/fstab`, så den også er der efter en genstart. Det står også i `infra/terraform/cloud-init.yml`, så en ny droplet får swap fra start. `lifecycle { ignore_changes = [user_data] }` gør, at Terraform ikke genskaber den droplet, der kører, bare fordi cloud-init er ændret.
**Hvorfor:** Swap koster ikke noget. En større droplet ville koste ca. $6 mere om måneden. Swap er langsommere end RAM, men dropletten går ikke i stå, hvis der kommer en kort spidsbelastning.
**Se det:** `free -h` på monitoring-dropletten

---

## 2026-12-10 · Kopi af database-backups på monitoring-dropletten (PR #98)
**Problem:** Den daglige backup (`pg_dump` kl. 02:00) lå kun på app-dropletten, altså samme server som databasen. Hvis dropletten bliver slettet, hacket eller disken går i stykker, mister vi både databasen og alle backups.
**Løsning:** Kl. 02:30 henter monitoring-dropletten backups fra app-dropletten med `rsync` over det private netværk (`scripts/pull-backups.sh`) og gemmer dem i 60 dage. Den tjekker også, at den nyeste fil ikke er i stykker (`gzip -t`). SSH-nøglen må kun læse `db-backups/` (`rrsync -ro`) og kun bruges fra monitoring-dropletten (`from="10.110.0.3"`).
**Hvorfor:** En backup på samme server er ikke en rigtig backup. Vi bruger den anden droplet, som vi allerede har, så det koster ikke ekstra, og vi kører det selv. Monitoring-dropletten *henter* (pull) i stedet for at app-dropletten *sender* (push). Så kan en angriber på app-dropletten ikke slette kopierne. Vi har testet en gendannelse: den nyeste kopi blev læst ind i en midlertidig PostgreSQL uden fejl (5.682 brugere og 528 sider). En fil lavet i hånden som root kunne ikke læses af `deploy`, så den fik `chown deploy:deploy`.
**Se det:** `scripts/pull-backups.sh`, `ls /opt/backups/whoknows` og `crontab -l` på monitoring-dropletten

---

## 2026-12-10 · Monitoring på sin egen droplet, lavet med Terraform (PR #97)
**Problem:** Prometheus og Grafana kørte på samme droplet som appen. Anders' slides spørger: *"Why do we NOT run our monitoring setup on the same server?"* Hvis app-dropletten går ned, går monitoring også ned, og så kan vi ikke se, hvad der skete. Samtidig var al vores infrastruktur lavet med klik.
**Løsning:** En ny droplet, `whoknows-monitoring` (1 GB, ams3), med en DigitalOcean-firewall (kun 22, 80 og 443), lavet med **Terraform** (`infra/terraform/`). `compose.monitoring.yml` kører Prometheus, Grafana og Nginx med HTTPS på https://monitoring.whoknows-gruppe2.dk/. Prometheus henter `/metrics` over DigitalOceans private netværk: app-dropletten åbner port 9100 kun på sin private IP, og Nginx tillader kun monitoring-dropletten. Prometheus og Grafana er fjernet fra app-dropletten og fra CD.
**Hvorfor:** *"Monitoring systems need to be more available than the systems being monitored"* (Adrian Cockcroft). Terraform gør dropletten deklarativ og idempotent, og den ligger i Git, så den kan laves igen med `terraform apply`. På Windows blokerede Smart App Control Terraform-provideren, så Terraform køres i Docker. Data fra før flytningen er ikke med.
**Se det:** https://monitoring.whoknows-gruppe2.dk/ og `infra/terraform/main.tf`

---

## 2026-12-03 · Mere hukommelse til Grafana (PR #94)
**Problem:** Efter deployet af PR #93 svarede `/grafana/` med 502. Grafana kørte, men brugte 75 % CPU og var stadig ikke startet efter 10 minutter. Den lå tæt på grænsen på 256 MB.
**Løsning:** Grænsen er sat op til 512 MB. Vi testede det først på serveren med `docker update --memory 512m`, og så startede Grafana med det samme og brugte ca. 300 MB.
**Hvorfor:** Når et program er tæt på sin hukommelsesgrænse, bruger det det meste af tiden på at rydde op i hukommelsen. Dropletten har 2 GB, og kun 23 % var i brug, så der er plads. Lokalt opdagede vi det ikke, fordi en hurtigere CPU skjulte problemet.
**Se det:** https://whoknows-gruppe2.dk/grafana/

---

## 2026-12-03 · Grafana og Prometheus på vores egen droplet (PR #93)
**Problem:** Dashboardet lå i Grafana Cloud, og Prometheus på serveren sendte bare tallene derhen (agent-mode). Anders skrev på Teams, at det er et kursuskrav, at man ikke bruger managed versioner, men selv kører tingene på VM'er.
**Løsning:** Prometheus kører nu som almindelig server på dropletten og gemmer selv tallene (30 dage, højst 1 GB). Grafana kører som container med vores dashboard og datakilde fra Git (`monitoring/grafana`) og vises gennem Nginx på https://whoknows-gruppe2.dk/grafana/. Alle kan se dashboardet uden login, men kun admin kan ændre noget. Begge containere har en hukommelsesgrænse på 256 MB. Grafana Cloud-tokenet og `prometheus.agent.yml` er fjernet. På serveren er `GRAFANA_ADMIN_PASSWORD` lagt i `.env`.
**Hvorfor:** Vi valgte Grafana Cloud for at spare RAM på dropletten, men vi skal selv kunne drive vores monitoring ("you build it, you run it"). Ulempen ved samme droplet er, at monitoring også går ned, hvis serveren går ned.
**Se det:** https://whoknows-gruppe2.dk/grafana/

---

## 2026-11-30 · SonarCloud og rettelser af dens fund (PR #92)
**Problem:** Opgaven *Software quality* kræver et værktøj, der vurderer vedligeholdelse og teknisk gæld. Første analyse i SonarCloud gav 26 fund: Security E, Reliability C, Maintainability A.
**Løsning:** SonarCloud med Automatic Analysis på hver push og PR. `legacy/` er udeladt (13 fund i kode, der ikke kører). Rettet: npm og npx i CI kører ikke længere pakkernes scripts og bruger den låste Playwright-version, brugernavnet skrives ikke i loggen (log injection), og `autofocus` er fjernet fra søgefeltet. Ikke rettet: test-password'et i `compose.yml` og CI (kun lokalt og i CI), Nginx som root (kræves for port 80 og 443) og advarslen om forks i CD (kører kun på `main` efter push).
**Hvorfor:** Fund skal vurderes kritisk og ikke rettes blindt. Det, der giver reel risiko, rettes, og resten begrundes.
**Se det:** [SonarCloud](https://sonarcloud.io/summary/overall?id=devops-gruppe-2_search-engine) og SonarClouds kommentar på PR'en.

---

## 2026-11-29 · Kortere ændringslog (PR #91)
**Problem:** Ændringsloggen var vokset til ca. 1.000 linjer med 25 forskellige underoverskrifter og var svær at få overblik over.
**Løsning:** Alle indlæg har samme fire punkter med 1–3 linjer hver. Kode, kommandoer og tests står i PR'en, som hvert indlæg linker til.
**Hvorfor:** Dokumentationen skal være kort og nem at finde rundt i.
**Se det:** Oversigten øverst og de ens indlæg nedenfor.

---

## 2026-11-29 · ER-diagram over databasen (PR #90)
**Problem:** Databasen var ikke dokumenteret ét sted. Man skulle læse SQL-migreringerne.
**Løsning:** Afsnittet *Database* i README med et ER-diagram (Mermaid), en tabel over index og en forklaring på, hvorfor der ikke er nogen relation mellem `users` og `pages`.
**Hvorfor:** ER-diagrammer er den måde, man dokumenterer relationelle databaser på (lektion 10). Som tekst i Git bliver det opdateret sammen med migreringerne.
**Se det:** README → *Database*.

---

## 2026-11-27 · README opdateret og oversigt i ændringsloggen (PR #89)
**Problem:** README passede ikke efter skiftet til PostgreSQL og monitoring, og det stod ingen steder, hvordan vi arbejder.
**Løsning:** Rettede afsnit om at køre projektet, mapperne og CD, et nyt afsnit *Sådan arbejder vi* og en oversigt øverst i ændringsloggen.
**Hvorfor:** Dokumentationen skal passe med det, der kører, så en ny i gruppen kan komme i gang uden at spørge.
**Se det:** README.

---

## 2026-11-27 · Tilgængelighed (PR #87)
**Problem:** Felter uden label, for lav kontrast i grå tekst (2,9:1), ingen `<main>`/`<header>`/`<footer>`, og fejlbeskeder, som skærmlæsere ikke læste op.
**Løsning:** `<label>` på alle felter, landmarks, `role="alert"`, `autocomplete`, grå tekst `#555` (6,4:1) og en tydelig fokus-ramme. Id'erne, som simulatoren bruger, er uændrede.
**Hvorfor:** Siden skal kunne bruges af alle, også med skærmlæser og tastatur (opgaven *Improve accessibility*).
**Se det:** F12 → Lighthouse → Accessibility. `backend/accessibility_test.go`.

---

## 2026-11-27 · Crawleren viser ikke længere databasens password (PR #86)
**Problem:** Crawlerens hjælpetekst viste `DATABASE_URL` med password, når den fik et ukendt flag.
**Løsning:** `-db` har en tom standardværdi, og `DATABASE_URL` læses først bagefter. Password'et er skiftet på serveren.
**Hvorfor:** Hemmeligheder må ikke kunne havne i terminal-output, logs eller skærmbilleder.
**Se det:** `go run ./cmd/crawler -nope` viser ikke password'et.

---

## 2026-11-27 · Søgning med de fleste ord, og crawling ud fra søge-loggen (PR #84)
**Problem:** Monitoring viste, at ca. 26 % af søgningerne gav 0 resultater (16 % efter PostgreSQL). Brugerne skriver hele spørgsmål, og søgningen krævede, at alle ord stod på siden.
**Løsning:** Søgningen finder sider med mindst ét af ordene og viser sider med alle ordene først. Crawleren kan læse søge-loggen (`-from-log`) og hente Wikipedia-artikler til de mest søgte søgninger uden resultat.
**Hvorfor:** Brugerne skal få det bedste, vi har, og crawleren skal hente det, de faktisk savner (opgaven *Let them search*).
**Se det:** Grafana → *Andel uden resultat over tid*.

---

## 2026-11-27 · Debian-sikkerhedsrettelser i backend-imaget (PR #85)
**Problem:** Trivy stoppede alle PR'er: `debian:bookworm-slim` havde 4 HIGH-sårbarheder i `libpam`, som var rettet i Debian, men ikke i imaget.
**Løsning:** `apt-get upgrade` når backend-imaget bygges.
**Hvorfor:** Vi skal ikke vente på, at Debian genopbygger imaget, før en sikkerhedsrettelse kommer med.
**Se det:** `trivy`-jobbet i CI er grønt.

---

## 2026-11-26 · PostgreSQL i stedet for SQLite (PR #83, issue #68 og #69)
**Problem:** SQLite kan kun have én skriver ad gangen ("database is locked"), og det holder ikke til flere brugere.
**Løsning:** PostgreSQL i Docker på dropletten, intet ORM (`pgx`), migreringer med goose, søgning med `tsvector` og GIN-index. 3.332 brugere og 417 sider blev kopieret automatisk fra den gamle SQLite-fil ved første opstart. Backup med `pg_dump`.
**Hvorfor:** Søgning er vores kerne, og PostgreSQL har indbygget fuldtekstsøgning. Dropletten har plads, så det koster ikke ekstra. Valgt i Discussion #78.
**Se det:** `docker ps` viser `whoknows-postgres`. Test: `TestSearchCanUseTheGINIndex`.

---

## 2026-11-26 · Offentligt monitoring-dashboard (PR #82)
**Problem:** Prometheus sendte intet til Grafana Cloud: tokenen manglede ved opstart, så Docker lavede en mappe i stedet, og den næste token havde kun læserettighed.
**Løsning:** Tokenen er lagt rigtigt på serveren med `metrics:write`, og dashboardet er importeret og delt offentligt.
**Hvorfor:** Underviseren og censor skal kunne se dashboardet uden login (opgaven *Monitoring PR*). Fejlen blev fundet med `docker logs`.
**Se det:** [Dashboardet](https://dreamycaravan440.grafana.net/public-dashboards/37e50f266f314afa9bb21bf85f9115dc).

---

## 2026-11-24 · Monitoring på serveren med Grafana Cloud (PR #81)
**Problem:** Monitoring kørte kun lokalt.
**Løsning:** Prometheus i agent-mode på dropletten henter `/metrics` og sender tallene til Grafana Cloud. Ingen åbne porte og `mem_limit: 256m`. Tokenen ligger kun på serveren.
**Hvorfor:** Monitoring bør ikke køre på samme server som appen, så den stadig virker, hvis serveren går ned. Grafana Cloud er gratis.
**Se det:** `docker logs whoknows-prometheus`.

---

## 2026-11-23 · Monitoring med Prometheus og Grafana (PR #79)
**Problem:** Vi kunne ikke se over tid, hvordan brugerne bruger produktet. Vi havde kun Postman (er siden oppe?).
**Løsning:** Appen tæller søgninger med og uden resultat, logins, registreringer, brugere, aktive brugere og svartider på `/metrics` (404 udefra). Dashboardet *Who Knows – brugerne* ligger i Git.
**Hvorfor:** Monitoring skal være brugerfokuseret og besvare spørgsmål om produktet, ikke kun CPU og RAM.
**Se det:** `docker compose --profile monitoring up` → Grafana på localhost:3000.

---

## 2026-11-23 · Nginx 1.30.7 (sikkerhedsrettelse, PR #80)
**Problem:** Trivy fandt 4 CRITICAL- og 2 HIGH-sårbarheder i selve Nginx 1.30.6, så alle PR'er blev stoppet.
**Løsning:** `nginx:1.30.7-alpine`.
**Hvorfor:** Nginx tager imod al trafik fra internettet, så en CRITICAL-sårbarhed skal rettes med det samme.
**Se det:** Trivy på det nye image: 0 fund.

---

## 2026-11-16 · Logning af søgninger (PR #74, issue #70)
**Problem:** Vi vidste ikke, hvad brugerne søgte efter, eller hvad de ikke fandt.
**Løsning:** Hver søgning skrives som én JSON-linje i `logs/searches.log` (Go's `log/slog`), uden brugernavn eller IP. Værktøjet `searchstats` viser de mest søgte og dem uden resultat.
**Hvorfor:** Enkelt og uden ekstra systemer ("do not overengineer"). En fil giver ikke ekstra skrivninger i databasen, og JSON kan læses af programmer.
**Se det:** `docker exec whoknows-backend ./searchstats`.

---

## 2026-11-12 · requireLogin-middleware og HEAD-requests (PR #72, issue #31)
**Problem:** Login-tjekket stod inde i hver handler, og `curl -I` gav 404, fordi Gin kun havde GET-routes.
**Løsning:** Middleware `requireLogin` på en route-gruppe for siderne, der kræver login, og både GET og HEAD for hver side.
**Hvorfor:** Login-kravet står ét sted, så en ny side ikke kan glemme det. HEAD bruges af overvågningsværktøjer.
**Se det:** `curl -I https://whoknows-gruppe2.dk/` giver 200.

---

## 2026-11-12 · README på dansk (PR #71)
**Problem:** README var på engelsk, startede med linteren og havde forældede afsnit.
**Løsning:** Skrevet om på dansk med en tegning af systemet, en teknologitabel og en oversigt over mapper.
**Hvorfor:** En ny i gruppen eller en censor skal kunne forstå og køre projektet uden at spørge.
**Se det:** README.

---

## 2026-11-10 · Nginx bliver på stable-sporet og henter Alpine-rettelser (PR #66)
**Problem:** Dependabot foreslog Nginx 1.31 (mainline), som Trivy fandt 12 sårbarheder i. Samme dag kom der 2 nye i vores eget image.
**Løsning:** Dependabot foreslår kun patch-opdateringer af Nginx på stable-sporet (1.30.x), og `apk upgrade` henter Alpines rettelser, når imaget bygges.
**Hvorfor:** En nyere version er ikke altid mere sikker. Trivy og branch protection stoppede den sårbare version automatisk.
**Se det:** PR #61 viser de 12 fund.

---

## 2026-11-09 · Register-endpoint efter OpenAPI-spec'en (PR #65, issue #17)
**Problem:** Register svarede `201` og `400`, tjekkede ikke e-mail og gav `500` ved dubletter. Spec'en siger `200` og `422`.
**Løsning:** `200` med `AuthResponse` og `422` med en fejl pr. felt. E-mail, `password2` og dubletter tjekkes.
**Hvorfor:** Klienter som simulatoren forventer præcis det, der står i spec'en.
**Se det:** 6 integrationstests i `backend/integration_test.go`.

---

## 2026-11-08 · Dependabot version updates (PR #60)
**Problem:** Dependabot gav kun besked om kendte sårbarheder, og afhængighederne blev ikke opdateret.
**Løsning:** Ugentlige PR'er for Go-pakker, Docker-images, GitHub Actions og Playwright. Små opdateringer samles i én PR.
**Hvorfor:** Ved at holde os opdateret bliver sårbarheder rettet, før vi selv skal finde dem. Hver PR går gennem hele CI.
**Se det:** PR'er med titler som `deps(go): …`.

---

## 2026-11-08 · Firewall (ufw) og SESSION_KEY på serveren (ingen kodeændring)
**Problem:** Alle porte var åbne, og sessionsnøglen blev skiftet ved hver deploy.
**Løsning:** `ufw` tillader kun 22, 80 og 443. `SESSION_KEY` ligger i `/opt/whoknows/.env` (kun læsbar for `deploy`).
**Hvorfor:** Kun det nødvendige skal kunne nås udefra, og brugerne skal ikke logges ud ved hver deploy.
**Se det:** `sudo ufw status verbose`.

---

## 2026-11-08 · Søgning med SQLite FTS5 (PR #58)
**Problem:** `LIKE '%…%'` læste al tekst ved hver søgning og kunne ikke sortere efter relevans.
**Løsning:** FTS5-indeks med triggers og rangering med `bm25`, hvor titlen tæller 10 gange mere. (Erstattet af PostgreSQL i PR #83.)
**Hvorfor:** Målt på 5.000 sider: `LIKE` 32,7 ms og FTS5 0,7 ms, ca. 47 gange hurtigere.
**Se det:** `go test -bench Search`.

---

## 2026-11-08 · Harden Yourself: Trivy, security headers og session-cookie (PR #57)
**Problem:** Mozilla Observatory gav C (50/100), Trivy fandt 1 HIGH-sårbarhed, og sessionsnøglen stod i koden på GitHub.
**Løsning:** Security headers i Nginx, opdateret `golang.org/x/net`, `SESSION_KEY` fra miljøet, `Secure`-cookie, og Trivy som krævet check i CI. Observatory scanner efter hver deploy.
**Hvorfor:** Opgaven *Harden Yourself*. Trivy kræver ingen konto og scanner både systempakker og Go-pakker.
**Se det:** Observatory giver nu A+.

---

## 2026-11-08 · Logget ind direkte efter registrering (PR #56)
**Problem:** Efter registrering skulle brugerne logge ind igen.
**Løsning:** Brugeren er logget ind med det samme og sendes til forsiden.
**Hvorfor:** Opgaven *User feedback survey*.
**Se det:** Registrér en bruger, og "Log out [navn]" vises.

---

## 2026-11-08 · Weather med Open-Meteo og cache (PR #55)
**Problem:** Der var ingen vejrside (opgaven *Consumer report*).
**Løsning:** `/weather` og `/api/weather` med udsigten for København fra Open-Meteo, cachet i 30 minutter. Testene fandt også "database is locked", som blev rettet med `busy_timeout`.
**Hvorfor:** Open-Meteo er gratis uden API-nøgle. Cachen gør, at Open-Meteo højst kaldes ca. 48 gange i døgnet, uanset antal brugere.
**Se det:** https://whoknows-gruppe2.dk/weather.

---

## 2026-11-07 · Integrationstests, unit tests og E2E-tests (PR #54)
**Problem:** Der var ingen tests.
**Løsning:** Integrationstests mod hele appen, unit tests af passwords og Playwright-tests i en rigtig browser. Jobbet `e2e` i CI.
**Hvorfor:** Eksamenskravet *You must perform testing*. Testene fandt en fejl med `NULL` i søgningen.
**Se det:** `test`- og `e2e`-jobbene i CI.

---

## 2026-11-05 · Bcrypt og Security Breach (PR #53)
**Problem:** Passwords stod i klartekst, og databasen var kompromitteret (opgaven *Security Breach*).
**Løsning:** Passwords gemmes som bcrypt-hash. Alle eksisterende brugere skal vælge et nyt password, før de kan bruge siden.
**Hvorfor:** Bcrypt er langsom med vilje og bruger salt, så stjålne hashes ikke kan gættes hurtigt.
**Se det:** `backend/password_test.go`.

---

## 2026-11-04 · fail2ban på serveren (server-ændring)
**Problem:** Over 5.500 mislykkede SSH-login-forsøg fra over 700 IP-adresser på 10 dage.
**Løsning:** fail2ban blokerer en IP i 10 minutter efter 5 mislykkede forsøg. Login med password var allerede slået fra.
**Hvorfor:** Opgaven *fail2ban*. Robotterne fylder loggen og bruger ressourcer.
**Se det:** `sudo fail2ban-client status sshd`.

---

## 2026-11-04 · HTTPS med Nginx og Let's Encrypt (PR #50)
**Problem:** Passwords og cookies blev sendt ukrypteret.
**Løsning:** Certifikat fra Let's Encrypt, Nginx foran appen med HTTPS og HSTS, http sendes videre til https, og certifikatet fornyes automatisk hver nat.
**Hvorfor:** Opgaven *Setup HTTPS*. Appen er kun tilgængelig gennem Nginx.
**Se det:** https://whoknows-gruppe2.dk.

---

## 2026-11-03 · PR- og issue-templates (PR #49)
**Problem:** PR'er og issues blev skrevet forskelligt.
**Løsning:** PR-skabelon med tjekliste og formularer til fejl og nye opgaver.
**Hvorfor:** Det skal være nemt at se, hvad en ændring gør, og hvornår en opgave er færdig.
**Se det:** *New pull request* og *New issue*.

---

## 2026-11-03 · CI/CD-oprydning (PR #48)
**Problem:** CD kunne deploye kode, som CI ikke havde godkendt, og imaget hed kun `latest`.
**Løsning:** CI er delt i jobs, CD starter først, når CI er grøn, og imaget får commit-nummeret som tag.
**Hvorfor:** Kun testet kode kommer på serveren, og man kan se, hvilken version der kører, og rulle tilbage.
**Se det:** `docker ps` viser `sha-<commit>`.

---

## 2026-11-03 · Branch protection på main (GitHub-indstilling, PR #47)
**Problem:** Ændringer blev lagt direkte på `main` uden at CI var kørt.
**Løsning:** `main` kræver en PR med grønne checks, og force push er slået fra.
**Hvorfor:** Opgaven *Branch protection rules*. Kode, der fejler, kan ikke komme på `main`.
**Se det:** En PR med rød CI kan ikke merges.

---

## 2026-11-03 · Linter (golangci-lint) i CI (PR #46)
**Problem:** Linteren kørte kun lokalt for dem, der havde sat den op.
**Løsning:** Jobbet `lint` i CI med golangci-lint. 13 fund i koden blev rettet.
**Hvorfor:** Eksamenskravet *Ensure software quality*.
**Se det:** `lint`-jobbet i CI.

---

## 2026-11-02 · Deploy uden tredjeparts-action og hash-pinning (PR #44)
**Problem:** Vi gav vores private SSH-nøgle til en fremmed action, og actions var låst til tags, som kan flyttes.
**Løsning:** Deploy med almindelig `ssh`, og alle actions låst til en commit-hash.
**Hvorfor:** Opgaven *Security in GitHub*: giv ikke credentials til fremmed kode. En hash kan ikke ændres.
**Se det:** `.github/workflows/cd.yml`.

---

## 2026-11-02 · Dependabot slået til (GitHub-indstilling)
**Problem:** Vi fik ikke besked om sårbarheder i vores pakker.
**Løsning:** Dependabot alerts og security updates er slået til.
**Hvorfor:** Kendte sårbarheder skal opdages automatisk. Alle 30 fund lå i den gamle Python-kode, som ikke kører.
**Se det:** *Security* → *Dependabot*.

---

## 2026-10-30 · Smoke test i CI (PR #38, Hawra)
**Problem:** CI tjekkede ikke, om appen overhovedet starter.
**Løsning:** `scripts/smoke-test.sh` starter projektet med Docker Compose og tjekker forsiden.
**Hvorfor:** Opgaven *Smoke testing*.
**Se det:** `build`-jobbet i CI.

---

## 2026-10-30 · Hadolint i CI (PR #37, Hawra)
**Problem:** Dockerfiles blev ikke tjekket.
**Løsning:** Hadolint i CI.
**Hvorfor:** Opgaven *Hadolint*. Den finder dårlige vaner, fx images uden fast version.
**Se det:** `lint`-jobbet i CI.

---

## 2026-10-30 · Nginx reverse proxy i compose (Hawra)
**Problem:** Appen kørte uden noget foran sig.
**Løsning:** Nginx i `compose.yml`, som sender trafikken videre til appen.
**Hvorfor:** Forberedelse til HTTPS.
**Se det:** `compose.yml`.

---

## 2026-10-29 · Domæne: whoknows-gruppe2.dk (one.com)
**Problem:** Et certifikat til HTTPS kræver et domæne.
**Løsning:** `whoknows-gruppe2.dk` registreret hos one.com med skolens voucher, med en A-record til dropletten.
**Hvorfor:** Forberedelse til *Setup HTTPS*. Abonnementet skal opsiges efter eksamen.
**Se det:** `nslookup whoknows-gruppe2.dk`.

---

## 2026-10-29 · Wikipedia-crawler (PR #36)
**Problem:** Søgningen gav ingen resultater, fordi `pages` var tom.
**Løsning:** Et Go-program henter artikler fra Wikipedias API med en User-Agent og pause mellem kald. 417 sider på serveren.
**Hvorfor:** API'et giver ren tekst. Pausen gør, at Wikipedia ikke belastes.
**Se det:** README → *Wikipedia-crawler*.

---

## 2026-10-29 · Brugere slettes ikke længere ved deploy (PR #35)
**Problem:** `DROP TABLE users` kørte ved hver opstart, så alle brugere forsvandt ved hver deploy.
**Løsning:** `DROP TABLE` er fjernet, og admin indsættes kun, hvis den mangler.
**Hvorfor:** Brugernes data skal overleve en deploy.
**Se det:** Brugere er der stadig efter en deploy.

---

## 2026-10-29 · Frontend følger kravene til id'er og legacy-layout (PR #34)
**Problem:** Simulatoren kunne ikke finde de id'er, den klikker på, og siden lignede ikke legacy.
**Løsning:** Fælles header og footer med de rigtige id'er, legacy-styling og redirects i stedet for JSON i browseren.
**Hvorfor:** Simulatoren følger *The Frontend Structure* i opgavebeskrivelsen.
**Se det:** `TestPagesHaveTheSelectorsTheSimulatorUses`.

---

## 2026-10-29 · Deployment flyttet fra Azure til DigitalOcean (PR #33)
**Problem:** Deployment afhang af et gruppemedlems Azure-konto, og han forlod gruppen.
**Løsning:** En DigitalOcean-droplet, deploy som brugeren `deploy` via GitHub Secrets, daglig backup og Postman-monitor hver time.
**Hvorfor:** Systemet må ikke afhænge af én persons konto.
**Se det:** https://whoknows-gruppe2.dk.

---

## Skabelon til nye ændringer

```markdown
## ÅÅÅÅ-MM-DD · Kort titel (PR #nr)
**Problem:** Hvad var galt (1–3 linjer).
**Løsning:** Hvad vi har ændret.
**Hvorfor:** Hvorfor netop sådan, og hvilken opgave eller hvilket krav det hører til.
**Se det:** Hvordan man ser, at det virker.
```
