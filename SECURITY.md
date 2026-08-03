# Sicherheit

## Was hier überhaupt angreifbar ist

Das Spiel ist eine einzelne HTML-Datei ohne Abhängigkeiten, ohne Build-Schritt und
ohne Backend. Es verarbeitet keine Eingaben von außen, speichert alles im
`localStorage` des Browsers und stellt selbst keine Netzwerkanfragen. Die
ausgelieferte Content-Security-Policy setzt `connect-src 'none'` durch.

Interessant sind daher vor allem:

* die Auslieferung (`docker/nginx.conf`, `Dockerfile`, `docker-compose.yml`) —
  Kopfzeilen, Rechte im Container, Traefik-Routing,
* die Workflows unter `.github/workflows/` — Rechte des Tokens, Umgang mit dem
  Deploy-Schlüssel,
* alles, was die Zusage „nichts verlässt dein Gerät“ unterlaufen könnte.

## Melden

Bitte **kein öffentliches Issue** für Sicherheitslücken. Zwei Wege:

1. **GitHub Security Advisory** — auf der Registerkarte *Security* →
   *Report a vulnerability*. Das ist der bevorzugte Weg, weil die Meldung
   privat bleibt, bis eine Fassung mit Behebung existiert.
2. **E-Mail** an `webmaster@paullich.de`.

Eine Rückmeldung kommt in der Regel innerhalb von sieben Tagen. Dies ist ein
Freizeitprojekt einer Einzelperson; es gibt kein Prämienprogramm und keine
zugesicherte Behebungsfrist.

## Unterstützte Fassungen

Gepflegt wird ausschließlich der Stand auf `main`. Ältere Commits und ältere
Container-Marken bekommen keine Nachbesserungen.

---

# Security (English)

The game is a single HTML file: no dependencies, no build step, no backend, no
outbound requests. The attack surface worth reporting is the delivery stack
(nginx config, Dockerfile, compose file), the GitHub Actions workflows, and
anything that could undermine the promise that no data leaves the device.

Please do **not** open a public issue. Use *Security → Report a vulnerability*
on GitHub, or email `webmaster@paullich.de`. Expect a reply within about seven
days. This is a one-person hobby project: no bounty, no guaranteed fix window.
Only the current state of `main` is maintained.
