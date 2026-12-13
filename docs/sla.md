# SLA – Who Knows

Gælder for https://whoknows-gruppe2.dk fra 11-12-2026. Vi har kun én server, så vi lover ikke for meget.

## Hvad er med
- **Med:** søgning, login, opret bruger, vejr og [dashboardet](https://monitoring.whoknows-gruppe2.dk/).
- **Ikke med:** planlagt vedligehold, korte pauser når vi deployer, og fejl hos andre (DigitalOcean, Open-Meteo).

## Hvad vi lover
| | SLA (vi lover) | SLO (vores mål) | SLI (sådan måler vi) |
|---|---|---|---|
| Oppetid | 99 % pr. måned | 99,5 % | Prometheus: `up` |
| Svartid | 95 % under 500 ms | under 300 ms | Prometheus: p95 |
| Serverfejl | – | under 1 % | Prometheus: 5xx-svar |

## Hvor hurtigt vi retter fejl
| Fejl | Vi svarer | Rettet |
|---|---|---|
| Kritisk (siden er nede) | 4 timer (hverdage) | 1 dag |
| Høj (en funktion virker ikke) | 1 dag | 3 dage |
| Lav (små fejl) | 1 uge | Næste version |

Fejl meldes som [issue på GitHub](https://github.com/devops-gruppe-2/search-engine/issues).

## Sikkerhed
HTTPS, bcrypt, firewall (kun 22, 80 og 443), fail2ban, SSH kun med nøgle, Trivy og SonarCloud i CI, og backup hver nat til en anden server.

## GDPR
Vi gemmer kun brugernavn, e-mail og password (hash). Data ligger i EU. Søge-loggen gemmer ikke navn eller IP. Vil du slettes, så opret et issue.

## Bod
Ingen. Siden er gratis.
