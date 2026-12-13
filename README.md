# ¿Who Knows? – søgemaskine

**Live:** https://whoknows-gruppe2.dk

¿Who Knows? er en lille søgemaskine. Man kan søge i artikler, oprette en bruger, logge ind og se vejrudsigten for København.

Projektet er lavet i faget DevOps på EK. Vi fik en gammel Python-app (`legacy/`), som var usikker og svær at drifte. Vi har skrevet den om til **Go** og bygget en DevOps-kæde rundt om den. Hver ændring bliver testet, sikkerhedsscannet og deployet automatisk.

Alle ændringer er beskrevet i **[ændringsloggen](docs/aendringslog.md)**. For hver ændring står der, hvad der er lavet, hvorfor, og hvordan man kan se, at det virker.

---

## 🧭 Sådan hænger det sammen

```text
 Udvikler                 GitHub                                   Server (DigitalOcean)
 ────────                 ──────                                   ─────────────────────
 git push  ──►  Pull request ──► CI: lint, test, e2e, build, trivy
                     │
                     ▼  (merge, når alt er grønt)
                   main  ──► CD: byg Docker-images ──► SSH ──►  docker compose
                                                                  ├─ Nginx      (port 80/443, HTTPS)
                                                                  ├─ Go-app     (port 8080, kun intern)
                                                                  ├─ PostgreSQL (ingen åbne porte)
                                                                  └─ /metrics   (port 9100, kun privat netværk)
                                                                        ▲
                                                                        │ privat netværk (VPC)
                                                 Monitoring-droplet (lavet med Terraform)
                                                                  ├─ Prometheus (henter /metrics hvert 15. sek)
                                                                  ├─ Grafana    (monitoring.whoknows-gruppe2.dk)
                                                                  └─ Nginx      (HTTPS)
```

| Del | Teknologi |
|---|---|
| Backend | Go med Gin |
| Database | PostgreSQL, søgning med `tsvector` og GIN-index, migreringer med goose |
| Frontend | HTML-templates og CSS fra backend |
| Webserver | Nginx (HTTPS og sikkerheds-headers) |
| Container | Docker og Docker Compose |
| CI/CD | GitHub Actions |
| Server | DigitalOcean-droplet med Ubuntu |
| SLA | [99 % oppetid, p95 under 500 ms, SLO og SLI](docs/sla.md) |
| Domæne og certifikat | `whoknows-gruppe2.dk` (one.com) og Let's Encrypt |
| Monitoring | Prometheus og Grafana på deres egen droplet ([offentligt dashboard](https://monitoring.whoknows-gruppe2.dk/)) |
| Infrastruktur som kode | Terraform (monitoring-dropletten og dens firewall) |

---

## 🤝 Sådan arbejder vi

| | |
|---|---|
| **Opgaver** | Issues på [projekt-boardet](https://github.com/orgs/devops-gruppe-2/projects/1) (Backlog → Ready → Done) |
| **Beslutninger** | Diskuteres offentligt i [Discussions](https://github.com/devops-gruppe-2/search-engine/discussions), fx valg af database (#78) og deployment-strategi (#88) |
| **Branches** | Én branch pr. ændring (`feature/`, `fix/`, `docs/`). Ingen arbejder direkte på `main` |
| **Pull requests** | `main` er beskyttet. En PR kan først merges, når `lint`, `test`, `e2e`, `build` og `trivy` er grønne. Vi bruger squash merge |
| **Dokumentation** | Hver PR skriver i [ændringsloggen](docs/aendringslog.md), hvad der var galt, hvad der er ændret, og hvorfor |
| **Afhængigheder** | Dependabot laver PR'er med opdateringer hver uge |

Se også [CONTRIBUTING.md](https://github.com/devops-gruppe-2/.github/blob/main/CONTRIBUTING.md) og [SECURITY.md](https://github.com/devops-gruppe-2/.github/blob/main/SECURITY.md).

---

## 📁 Mapper

| Mappe | Indhold |
|---|---|
| `backend/` | Go-appen: `main.go` (routes, login, register), `db.go` (database), `search.go` (søgning), `searchlog.go` (logning af søgninger), `metrics.go` (Prometheus), `weather.go` (vejr), templates og CSS |
| `backend/migrations/` | Tabellerne og søge-indexet som SQL-migreringer (goose) |
| `backend/cmd/crawler/` | Program, der henter Wikipedia-artikler ind i databasen, også ud fra søge-loggen |
| `backend/cmd/searchstats/` | Program, der opsummerer søge-loggen |
| `nginx/` | Nginx-opsætning til serveren og sikkerheds-headers |
| `monitoring/` | Prometheus' opsætning, Grafana-dashboardet og Nginx til monitoring-dropletten |
| `infra/terraform/` | Monitoring-dropletten og dens firewall som kode (Terraform) |
| `e2e/` | Browser-tests med Playwright |
| `scripts/` | Smoke test, backup-scriptet og scriptet, der kopierer backups til monitoring-dropletten |
| `.github/` | CI/CD-workflows, Dependabot og PR- og issue-skabeloner |
| `docs/` | Ændringsloggen og vores [SLA](docs/sla.md) |
| `legacy/` | Den gamle Python-app, kun til sammenligning. Den kører ikke. |

---

## ▶️ Kør projektet på din egen computer

Det kræver kun **Docker**. Appen, PostgreSQL og Nginx startes sammen:

```bash
docker compose up --build
```

Åbn http://localhost:8080. Stop igen med `Ctrl+C`. Tilføj `--profile monitoring` for også at starte Prometheus og Grafana (se *Monitoring*).

Vil du køre Go-appen direkte med **Go**, skal PostgreSQL køre, og appen skal have `DATABASE_URL`:

```bash
docker compose up -d postgres
cd backend
DATABASE_URL="postgres://whoknows:whoknows@localhost:5432/whoknows?sslmode=disable" go run .
```

Tabellerne bliver lavet af migreringerne, når appen starter.

---

## 🧪 Tests

| Type | Hvor | Hvad tester den |
|---|---|---|
| Unit tests | `backend/password_test.go` | Hashing af passwords (bcrypt) |
| Integrationstests | `backend/integration_test.go`, `search_test.go`, `weather_test.go`, `security_test.go` | Hele appen via HTTP med en rigtig database: register, login, logout, søgning, vejr og session-cookie |
| E2E-tests | `e2e/tests/` | En rigtig browser bruger siden som en bruger |
| Smoke test | `scripts/smoke-test.sh` | Appen starter i Docker, og forsiden svarer |

Alle tests kører automatisk i CI ved hver pull request.

Go-testene kører mod en rigtig PostgreSQL. Hver test får sit eget schema, som slettes bagefter. Start databasen og kør testene:

```bash
docker compose up -d postgres
cd backend
TEST_DATABASE_URL="postgres://whoknows:whoknows@localhost:5432/whoknows?sslmode=disable" go test ./...
```

Kør E2E-testene mod appen i Docker:

```bash
docker compose up --build -d
cd e2e
npm ci
npx playwright install chromium
npx playwright test
```

---

## 🔁 CI/CD

**CI** (`.github/workflows/ci.yml`) kører ved hver pull request. Alle fem jobs skal være grønne, før man kan merge (branch protection på `main`):

| Job | Hvad den gør |
|---|---|
| `lint` | golangci-lint på Go-koden og Hadolint på Dockerfilerne |
| `test` | Go-testene |
| `e2e` | Starter appen i Docker og kører Playwright-testene |
| `build` | Bygger appen og kører smoke testen |
| `trivy` | Scanner Docker-images for kendte sårbarheder (HIGH og CRITICAL) |

**CD** (`.github/workflows/cd.yml`) kører, når CI er grøn på `main`:
1. Bygger Docker-images til appen og Nginx og lægger dem på GitHub Container Registry med commit-nummeret som tag.
2. Forbinder til serveren med SSH og kopierer `compose.prod.yml` derover.
3. Starter de nye containere med `docker compose up -d`. PostgreSQL gemmer sine data i et Docker-volume, så de bliver bevaret, når containerne skiftes ud. Appen kører migreringerne, når den starter.
4. Tjekker siden med Mozilla Observatory og skriver karakteren i jobbets opsummering.

---

## 🔒 Sikkerhed

- **HTTPS** med Let's Encrypt. Http sendes videre til https, og HSTS er slået til.
- **Sikkerheds-headers** fra Nginx (`nginx/security-headers.conf`): CSP, X-Frame-Options, X-Content-Type-Options og Referrer-Policy. Mozilla Observatory giver **A+**.
- **Passwords** gemmes som bcrypt-hashes, aldrig i klartekst.
- **Session-cookien** er signeret med `SESSION_KEY` og er `Secure` og `HttpOnly`. Nøglen står i `/opt/whoknows/.env` på serveren og aldrig i Git.
- **SQL injection:** alle SQL-kald bruger parametre (`?`).
- **Login-krav:** sider, der kræver login, ligger i en route-gruppe med middlewaren `requireLogin` (`backend/main.go`).
- **Trivy** stopper pull requests med kendte sårbarheder.
- **SonarCloud** analyserer koden ved hver push og PR for fejl, sikkerhedsproblemer og teknisk gæld: https://sonarcloud.io/summary/overall?id=devops-gruppe-2_search-engine
- **Dependabot** laver hver uge pull requests med opdateringer af Go-pakker, Docker-images, GitHub Actions og Playwright.
- **Serveren:** firewall (`ufw`) med kun port 22, 80 og 443 åbne, og `fail2ban` mod brute force på SSH.

Kør Trivy selv:

```bash
docker build -t whoknows-backend:scan ./backend
docker run --rm -v /var/run/docker.sock:/var/run/docker.sock aquasec/trivy:0.69.3 image --severity HIGH,CRITICAL --ignore-unfixed whoknows-backend:scan
```

---

## 🗄️ Database

PostgreSQL med to tabeller. Tabellerne laves af migreringerne i `backend/migrations/` (goose), og goose holder selv styr på, hvilke migreringer der er kørt, i tabellen `goose_db_version`.

```mermaid
erDiagram
    users {
        bigint id PK "Laves automatisk (identity)"
        text username UK "Unikt brugernavn"
        text email UK "Unik e-mail"
        text password "bcrypt-hash, aldrig klartekst"
        boolean must_change_password "TRUE for brugere fra sikkerhedsbruddet"
    }
    pages {
        text title PK "Artiklens titel"
        text url UK "Link til Wikipedia"
        text language "en eller da"
        timestamptz last_updated "Hvornår artiklen sidst blev ændret"
        text content "Artiklen som ren tekst"
        tsvector search_vector "Udregnes af PostgreSQL, GIN-index"
    }
```

| Tabel | Indhold | Index |
|---|---|---|
| `users` | Brugere, der kan logge ind | Unikke index på `username` og `email` (fra `UNIQUE`) |
| `pages` | Wikipedia-artikler, som crawleren har hentet, og som man kan søge i | GIN-index på `search_vector` til fuldtekstsøgning, unikt index på `url` |

Der er ingen relation (fremmednøgle) mellem tabellerne. Søgning kræver ikke login, og sider hører ikke til en bestemt bruger. Søgningerne gemmes ikke i databasen, men i søge-loggen (`logs/searches.log`), så logningen ikke giver ekstra skrivninger i databasen.

---

## 🔎 Søgning

Søgningen bruger PostgreSQL's fuldtekstsøgning i stedet for `LIKE`:
- Kolonnen `search_vector` (`tsvector`) udregnes af PostgreSQL, hver gang en side gemmes eller ændres. Et **GIN-index** gør, at søgningen ikke skal læse alle sider.
- Den finder sider med mindst ét af ordene. Sider med alle ordene kommer først, og derefter sorteres efter relevans (`ts_rank`), hvor et ord i titlen tæller 10 gange mere end et ord i teksten.
- "languages" finder også "language", og småord som "the" og "is" ignoreres. Danske sider bruger den danske ordbog.

Tabellerne og indexet laves af migreringerne i `backend/migrations/` (goose), når appen starter.

Koden ligger i `backend/search.go`. Sammenlign selv hastigheden:

```bash
cd backend
TEST_DATABASE_URL="postgres://whoknows:whoknows@localhost:5432/whoknows?sslmode=disable" go test -bench Search -run '^$'
```

---

## 📊 Logning af søgninger

Hver søgning skrives som én linje JSON i `logs/searches.log` (med Go's `log/slog`). Brugernavn og IP-adresse logges ikke. Loggen viser, hvad brugerne søger efter, og især hvad de ikke finder, så vi ved, hvad crawleren skal hente.

Se en opsummering:

```bash
# På serveren
docker exec whoknows-backend ./searchstats

# Lokalt fra backend-mappen
go run ./cmd/searchstats -file logs/searches.log
```

---

## 📈 Monitoring (Prometheus og Grafana)

Appen tæller, hvordan brugerne bruger produktet, og viser tallene på `/metrics`. Prometheus henter dem hvert 15. sekund, og Grafana viser dem på dashboardet **"Who Knows – Overview"** (på engelsk, med faste farver: grøn er godt, orange er en advarsel, rød er dårligt):

| Spørgsmål | Måling |
|---|---|
| Finder brugerne det, de søger efter? | `whoknows_searches_total{results="found"/"none"}` |
| Kan brugerne logge ind og oprette sig? | `whoknows_logins_total`, `whoknows_registrations_total` |
| Hvor mange brugere har vi, og hvor mange er aktive i dag? | `whoknows_users_total`, `whoknows_active_users_today` |
| Hvor længe venter brugerne? | `whoknows_request_duration_milliseconds` |

Kør det lokalt:

```bash
docker compose --profile monitoring up --build
```

- Appen: http://localhost:8080
- Prometheus: http://localhost:9090
- Grafana: http://localhost:3000 (admin / admin)

`/metrics` kan ikke ses udefra. Nginx svarer `404` på den offentlige side. På serveren henter Prometheus tallene over det private netværk på port 9100, og Nginx tillader kun monitoring-dropletten.

**På serveren** kører monitoring på **sin egen droplet** (`whoknows-monitoring`), ikke på samme server som appen. Hvis app-dropletten går ned, kan vi stadig se, hvad der skete. Kurset kræver også, at vi selv kører monitoring og ikke bruger en managed tjeneste.

- Dropletten og dens firewall er lavet med **Terraform** (`infra/terraform/`). Den kan laves igen med `terraform apply`.
- `compose.monitoring.yml` starter Prometheus, Grafana og Nginx med HTTPS. Prometheus gemmer tallene i 30 dage (højst 1 GB).
- Prometheus henter `/metrics` fra app-dropletten over DigitalOceans **private netværk** (`10.110.0.2:9100`). Porten er ikke åben på den offentlige IP.
- Alle kan se dashboardet, men kun admin kan ændre noget. Admin-password'et står kun i `.env` på monitoring-dropletten.

Dashboardet kan ses uden login: https://monitoring.whoknows-gruppe2.dk/

---

## 🌦️ Vejr

`/weather` viser vejrudsigten for København de næste 7 dage, og `/api/weather` giver de samme data som JSON.

Data kommer fra [Open-Meteo](https://open-meteo.com/), som er gratis og ikke kræver en API-nøgle. Udsigten gemmes i 30 minutter, så vi ikke spørger Open-Meteo ved hvert besøg. Hvis Open-Meteo er nede, vises den senest hentede udsigt.

---

## 🕷️ Wikipedia-crawler

Søgemaskinen skal have noget at søge i. Crawleren henter Wikipedia-artikler fra en eller flere kategorier og gemmer dem i tabellen `pages`. Den venter mellem hvert kald, så Wikipedia ikke bliver belastet.

```bash
cd backend
DATABASE_URL="postgres://whoknows:whoknows@localhost:5432/whoknows?sslmode=disable" go run ./cmd/crawler -limit 200
```

| Flag | Standard | Betydning |
|---|---|---|
| `-db` | `DATABASE_URL` | Forbindelsen til PostgreSQL |
| `-lang` | `en` | Wikipedia-sprog (`en` eller `da`) |
| `-categories` | `Category:Programming languages,Category:Computer programming` | Kategorier adskilt med komma |
| `-limit` | `200` | Højst så mange artikler |
| `-delay` | `200ms` | Pause mellem kald |

**Crawl det, brugerne ikke finder:** med `-from-log` læser crawleren søge-loggen, finder de mest søgte søgninger uden resultater og henter de artikler, Wikipedias egen søgning finder for dem (`-top` søgninger, `-per-query` artikler pr. søgning).

På serveren ligger crawleren i app-containeren, som kender `DATABASE_URL`. Tag en backup først:

```bash
/opt/whoknows/backup-db.sh
docker exec whoknows-backend ./crawler -from-log logs/searches.log -top 30 -per-query 5
```

---

## ☁️ Serveren

Log ind (kræver en godkendt SSH-nøgle):

```bash
ssh deploy@157.245.66.153
```

Alt ligger i `/opt/whoknows`:

| Fil eller mappe | Hvad |
|---|---|
| `compose.prod.yml` | Kopieres hertil af CD og starter appen, Nginx og PostgreSQL |
| `.env` | `SESSION_KEY` og `POSTGRES_PASSWORD` (kun læsbar for `deploy`) |
| `app.db` | Den gamle SQLite-database. Bruges kun til den første import til PostgreSQL |
| `logs/searches.log` | Logning af søgninger |
| `db-backups/` | Daglige backups |
| `backup-db.sh` | Backup-scriptet (kopi af `scripts/backup-db.sh`) |
| `renew-cert.sh` | Fornyer HTTPS-certifikatet |

Nyttige kommandoer:

```bash
cd /opt/whoknows
docker compose -f compose.prod.yml ps
docker compose -f compose.prod.yml logs -f backend
docker exec -it whoknows-postgres psql -U whoknows -c "\dt"
sudo ufw status verbose
```

### Monitoring-dropletten

Lavet med Terraform. Fra `infra/terraform/` (API-tokenen i `DIGITALOCEAN_TOKEN`, aldrig i Git):

```bash
terraform init
terraform plan
terraform apply
```

På Windows kan Smart App Control blokere DigitalOcean-provideren. Kør så Terraform i Docker:

```powershell
docker run --rm -it -e DIGITALOCEAN_TOKEN -v "${PWD}:/w" -w /w hashicorp/terraform:1.14 plan
```

Repoet ligger i `/opt/whoknows-monitoring` på dropletten. Opdatér og start med:

```bash
ssh root@146.190.30.29
cd /opt/whoknows-monitoring && git pull
docker compose -f compose.monitoring.yml up -d
```

`.env` i samme mappe indeholder `GRAFANA_ADMIN_PASSWORD`. HTTPS-certifikatet er lavet med certbot og fornyes automatisk.

**Automatiske job på app-dropletten (cron):**
- **02:00:** Backup af databasen med `pg_dump` til `db-backups/`. Backups ældre end 14 dage slettes. Loggen ligger i `backup.log`.

**Kopi af backups på monitoring-dropletten:** Kl. 02:30 henter monitoring-dropletten nattens backups over det private netværk med `rsync` (`scripts/pull-backups.sh`) og gemmer dem i 60 dage i `/opt/backups/whoknows`. Så mister vi ikke data, hvis app-dropletten forsvinder. Monitoring-dropletten **henter**, og SSH-nøglen må kun læse `db-backups/`. Derfor kan en angriber på app-dropletten ikke slette kopierne. Loggen ligger i `/var/log/pull-backups.log`.

Gendan fra en kopi (på app-dropletten, efter at filen er kopieret tilbage):

```bash
gunzip -c whoknows-ÅÅÅÅ-MM-DD_HHMM.sql.gz | docker exec -i whoknows-postgres psql -U whoknows whoknows
```
- **03:30:** certbot tjekker certifikatet og fornyer det, når der er under 30 dage tilbage.

---

## 🛠️ Linter før commit (valgfrit)

Vi bruger [`prek`](https://github.com/j178/prek) sammen med `golangci-lint`, så Go-koden bliver tjekket, hver gang du laver `git commit`. Opsætningen står i `prek.toml` og `backend/.golangci.yml`. Den samme linter kører også i CI.

```bash
pip install prek
prek install
prek run --all-files
```

---

## 👥 Gruppe

DevOps-gruppe 2 på EK. Opgaver og fremdrift følges på [projekt-boardet](https://github.com/orgs/devops-gruppe-2/projects/1).
