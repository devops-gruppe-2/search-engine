# Service Level Agreement (SLA) – Who Knows

Gælder for: https://whoknows-gruppe2.dk
Leverandør: devops-gruppe-2
Gyldig fra: 11-12-2026

Vi lover ikke mere, end vi kan holde. Systemet er nyt og kører på én server (én DigitalOcean-droplet i Amsterdam), så vores løfter er derefter.

---

## 1. Service Scope (hvad er dækket)

**Dækket:**
| Funktion | Hvor |
|---|---|
| Søgning i artikler (web og API) | `/`, `/search`, `/api/search` |
| Opret bruger, log ind, log ud og skift password | `/register`, `/login`, `/api/register`, `/api/login`, `/api/logout`, `/change-password`, `/api/change-password` |
| Vejrsiden | `/weather`, `/api/weather` |
| Offentligt monitoring-dashboard | https://monitoring.whoknows-gruppe2.dk/ |

**Ikke dækket:**
- **Planlagt vedligehold**, fx opdatering og genstart af serveren. Det varsles mindst 24 timer før på GitHub Discussions og sker så vidt muligt mellem kl. 22 og 06.
- **Korte afbrydelser under deploy** (under 1 minut), når en ny version startes.
- **Friske vejrdata fra Open-Meteo.** Hvis deres tjeneste er nede, viser vejrsiden den senest hentede udsigt. Det tæller ikke som nedetid hos os.
- Fejl hos DigitalOcean, one.com (DNS) eller Let's Encrypt, som vi ikke selv kan rette.

---

## 2. Performance Metrics (hvad vi lover)

| Måling | Løfte | Målt periode |
|---|---|---|
| **Oppetid** | **99 %** | Pr. kalendermåned |
| **Svartid** | **95 % af alle sider svarer på under 500 ms** (p95) | Pr. kalendermåned |

99 % oppetid betyder, at siden højst må være nede i **ca. 7 timer og 18 minutter pr. måned**.

Vi lover ikke 99,9 % (ca. 44 minutter), fordi vi kun har én server. Én fejl, der sker om natten, kan tage flere timer at rette.

**Sådan måles det:**
- **Oppetid:** En Postman-monitor kalder siden hver time udefra. Prometheus på en separat server (monitoring-dropletten) henter tal fra appen hvert 15. sekund. Hvis appen ikke svarer, bliver `up` 0.
- **Svartid:** Appen måler, hvor lang tid hver request tager (`whoknows_request_duration_milliseconds`), og Grafana viser p95 pr. side.

---

## 3. Response and Resolution (hvor hurtigt vi reagerer)

| Alvor | Eksempel | Vi svarer inden | Rettet inden |
|---|---|---|---|
| **Kritisk** | Siden er nede, ingen kan logge ind, data er lækket | 4 timer (hverdage kl. 08–22) | 1 dag |
| **Høj** | En vigtig funktion virker ikke, fx søgning giver fejl | 1 dag | 3 dage |
| **Lav** | Kosmetiske fejl, stavefejl, små forbedringer | 1 uge | Næste release |

Fejl meldes som et **issue** på GitHub: https://github.com/devops-gruppe-2/search-engine/issues

"Svarer" betyder, at vi har set fejlen og skrevet tilbage. "Rettet" betyder, at en rettelse er deployet, eller at der er en midlertidig løsning.

Efter en kritisk fejl skriver vi en kort **post-mortem** (hvad skete der, hvorfor, hvad gør vi for at det ikke sker igen) i `docs/aendringslog.md`. Vi leder efter årsager, ikke efter skyldige.

---

## 4. Security Measures (beskyttelse)

- **HTTPS** med certifikat fra Let's Encrypt, som fornyes automatisk. Browseren tvinges til https (HSTS).
- **Passwords gemmes med bcrypt** og aldrig i klartekst.
- **Sikre cookies** til login-sessionen (HttpOnly, Secure, SameSite=Lax).
- **Security headers** (Content-Security-Policy, X-Frame-Options m.fl.) på alle sider.
- **Firewall:** kun port 22, 80 og 443 er åbne. Databasen og `/metrics` kan ikke nås fra internettet.
- **fail2ban** blokerer IP-adresser, der prøver at gætte SSH-passwords.
- **SSH-login kræver en godkendt nøgle.**
- **Trivy** scanner Docker-images og afhængigheder for kendte sårbarheder i CI. **Dependabot** opdaterer afhængigheder.
- **SonarCloud** tjekker koden for fejl og sikkerhedsproblemer.
- **Daglige backups** af databasen kl. 02:00. De kopieres til en anden server kl. 02:30 og gemmes i 60 dage. Gendannelse er testet.
- **Hemmeligheder** (passwords, nøgler) står kun på serveren og i GitHub Secrets, aldrig i Git.

---

## 5. Compliance Standards (regler)

**GDPR:**
- Vi gemmer kun det nødvendige: **brugernavn, e-mail og password** (bcrypt).
- Data ligger i **EU** (DigitalOcean, Amsterdam).
- Søge-loggen gemmer **ikke** brugernavn eller IP-adresse.
- Vi deler ikke data med andre og bruger ingen tracking eller reklame-cookies.
- Du kan få din bruger slettet ved at oprette et issue. Vi sletter inden 30 dage.

**Licenser:**
- Artiklerne kommer fra Wikipedia (CC BY-SA 4.0).
- Vejrdata kommer fra Open-Meteo (CC BY 4.0).

**Tilgængelighed:**
- Vi har rettet de fejl, Lighthouse og WAVE fandt (labels på felter, `<main>` og fejlbeskeder, som skærmlæsere kan læse
op). Tests i `backend/accessibility_test.go` sikrer, at de ikke kommer igen. Vi lover ikke fuld WCAG-overholdelse.

**Det mangler vi (vi er ærlige om det):**
- Der er ingen knap til selv at slette sin bruger.
- Nginx' adgangslog gemmer IP-adresser. De bruges kun til fejlfinding og sikkerhed.

---

## 6. Compensation (bod)

Ikke med i denne SLA. Professionelle SLA'er giver typisk penge tilbage, når løftet brydes, og jo længere nedetiden er, jo mere. Who Knows er gratis, så det giver ikke mening her.

---

## 7. SLI og SLO (interne mål)

| | Hvad det er | Hvem det er til |
|---|---|---|
| **SLI** (indicator) | Det, vi **måler** | Os |
| **SLO** (objective) | Det **mål**, vi selv sigter efter. Strengere end SLA'en | Os |
| **SLA** (agreement) | Det, vi **lover** brugerne | Brugerne |

SLO'erne er strengere end SLA'en. Så opdager vi problemer, **før** vi bryder løftet til brugerne.

| SLI (hvad vi måler) | Sådan måles det (Prometheus) | SLO (vores mål) | SLA (løftet) |
|---|---|---|---|
| **Tilgængelighed:** andel af tiden, hvor appen svarer | `avg_over_time(up{job="whoknows-app"}[30d])` | **99,5 %** | 99 % |
| **Svartid:** p95 for alle sider | `histogram_quantile(0.95, sum by (le) (rate(whoknows_request_duration_milliseconds_bucket[30d])))` | **under 300 ms** | under 500 ms |
| **Fejlrate:** andel af svar, der er serverfejl (5xx) | `(sum(rate(whoknows_http_responses_total{status=~"5.."}[30d])) or vector(0)) / sum(rate(whoknows_http_responses_total[30d]))` | **under 1 %** | – |
| **Login virker:** andel af logins, der ikke fejler hos os | `1 - (sum(increase(whoknows_logins_total{result="error"}[30d])) or vector(0)) / sum(increase(whoknows_logins_total[30d]))` | **over 99 %** | – |

**Fejlbudget:** En SLO på 99,5 % giver os et fejlbudget på 0,5 % pr. måned, altså **ca. 3 timer og 39 minutter**. Er budgettet brugt op, laver vi ikke nye features, før systemet er stabilt igen. Vi retter fejl og gør systemet mere stabilt først.

Forespørgslerne er testet i vores Prometheus. `or vector(0)` gør, at fejlraten viser 0 i stedet for ingenting, når der ikke har været fejl.

Prometheus på monitoring-dropletten har kun data fra 10-12-2026, hvor monitoring blev flyttet. Tidligere målte vi p95 til omkring 150 ms.
