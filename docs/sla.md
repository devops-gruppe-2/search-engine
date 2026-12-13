# SLA – Who Knows

**Side:** https://whoknows-gruppe2.dk
**Gruppe:** devops-gruppe-2
**Gælder:** fra 11-12-2026 og til eksamen er slut

Who Knows kører på én server hos DigitalOcean og bliver lavet af studerende ved siden af studiet. Derfor lover vi kun det, vi kan holde.

---

## 1. Hvad er dækket

| Med | Hvor |
|---|---|
| Søgning | `/`, `/search` og `/api/search` |
| Brugere | Opret bruger, log ind, log ud og skift password |
| Vejr | `/weather` og `/api/weather` |
| Dashboard | https://monitoring.whoknows-gruppe2.dk/ |

**Ikke med:**
- Planlagt vedligehold. Vi siger til på GitHub Discussions, før det sker.
- Korte pauser (under 1 minut), når vi deployer en ny version.
- Fejl hos andre, som vi ikke selv kan rette: DigitalOcean, one.com, Let's Encrypt og Open-Meteo.
- Om søgeresultaterne er rigtige. Artiklerne kommer fra Wikipedia.

---

## 2. Hvad vi lover

| Måling | Løfte | Sådan måler vi |
|---|---|---|
| **Oppetid** | 99 % pr. måned (højst ca. 7 timers nedetid) | Prometheus spørger appen hvert 15. sekund fra en anden server |
| **Svartid** | 95 % af siderne svarer på under 500 ms | Appen måler, hvor lang tid hver side tager |

Vi lover ikke 99,9 % (kun 44 minutters nedetid), fordi vi kun har én server. Går den ned om natten, kan det tage flere timer at rette.

---

## 3. Hvor hurtigt vi reagerer

Fejl meldes som et [issue på GitHub](https://github.com/devops-gruppe-2/search-engine/issues).

| Fejl | Eksempel | Vi svarer | Rettet |
|---|---|---|---|
| **Kritisk** | Siden er nede, eller data er lækket | 4 timer (hverdage 08–22) | 1 dag |
| **Høj** | Søgning eller login virker ikke | 1 dag | 3 dage |
| **Lav** | Stavefejl eller små fejl | 1 uge | Næste version |

Efter en kritisk fejl skriver vi i ændringsloggen, hvad der skete, og hvad vi har gjort, så det ikke sker igen.

---

## 4. Sikkerhed

- HTTPS med certifikat fra Let's Encrypt
- Passwords gemmes som hash med bcrypt, aldrig i klartekst
- Sikre cookies og security headers
- Firewall: kun port 22, 80 og 443 er åbne udefra
- SSH kun med nøgle, og fail2ban stopper folk, der gætter passwords
- CI tjekker koden med lint, tests, Trivy og SonarCloud, før den kommer på serveren
- Backup af databasen hver nat, som kopieres til en anden server. Vi har testet, at den kan gendannes.
- Hemmeligheder står aldrig i Git

---

## 5. Regler

**GDPR**
- Vi gemmer kun brugernavn, e-mail og password (hash).
- Data ligger i EU (Amsterdam).
- Søge-loggen gemmer ikke navn eller IP-adresse.
- Vil du slettes, så opret et issue. Vi sletter inden 30 dage, som GDPR kræver.

**Licenser:** Artikler fra Wikipedia (CC BY-SA 4.0). Vejr fra Open-Meteo (CC BY 4.0).

**Det mangler vi:** Der er ingen knap til at slette sin bruger, og Nginx gemmer IP-adresser i sin log.

---

## 6. Bod

Ingen. Who Knows er gratis. En SLA for et firma ville normalt give penge tilbage, når løftet bliver brudt.

---

## 7. SLI og SLO

| | Hvad er det | Eksempel |
|---|---|---|
| **SLI** | Det, vi måler | Hvor mange procent af tiden svarer appen? |
| **SLO** | Vores eget mål | 99,5 % |
| **SLA** | Det, vi lover brugerne | 99 % |

SLO'en er strengere end SLA'en. Så kan vi se, at noget er galt, **før** vi bryder løftet til brugerne.

| SLI (vi måler) | SLO (vores mål) | SLA (vi lover) | Hvor kan man se det |
|---|---|---|---|
| Oppetid | 99,5 % | 99 % | Dashboardet: *Uptime* |
| Svartid (p95) | under 300 ms | under 500 ms | Dashboardet: *Response time* |
| Serverfejl (5xx) | under 1 % | – | Dashboardet: *Server errors* |
| Login virker | over 99 % | – | Dashboardet: *Logins per hour* |

**Fejlbudget:** En SLO på 99,5 % betyder, at vi må være nede ca. 3 timer og 40 minutter om måneden. Bruger vi mere end det, stopper vi med nye features og retter fejl først.

<details>
<summary>Sådan måler vi det i Prometheus</summary>

| SLI | Forespørgsel |
|---|---|
| Oppetid | `avg_over_time(up{job="whoknows-app"}[30d])` |
| Svartid | `histogram_quantile(0.95, sum by (le) (rate(whoknows_request_duration_milliseconds_bucket[30d])))` |
| Serverfejl | `(sum(rate(whoknows_http_responses_total{status=~"5.."}[30d])) or vector(0)) / sum(rate(whoknows_http_responses_total[30d]))` |
| Login | `1 - (sum(increase(whoknows_logins_total{result="error"}[30d])) or vector(0)) / sum(increase(whoknows_logins_total[30d]))` |

</details>
