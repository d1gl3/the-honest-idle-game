# The Honest Idle Game

Ein Idle-Game, das seine eigenen Manipulationsmechaniken offenlegt, während sie wirken.

*In English: [README.md](README.md) — das Spiel selbst ist zweisprachig.*

Das ganze Spiel steckt in `index.html` — eingebettetes CSS, Vanilla-JavaScript, keine
Frameworks, keine Build-Tools, keine externen Abhängigkeiten, keine Netzwerk-Requests.
Doppelklick auf die Datei genügt, ein Server ist nicht nötig.

## Was drin ist

**Schicht 1 — das Idle-Game.** Eine Fabrik für Aufmerksamkeit, Ressource: Impulse.
Klick-Button, sechs Generatoren (Reiz, Gewohnheit, Schleife, Trigger, Ritual, System),
Prestige über Synapsen, Offline-Progression bis acht Stunden.

**Schicht 2 — der Beipackzettel.** Einunddreißig Mechaniken wirken zuerst und werden
danach seziert.

*Grundlagen:* Zahlenrausch, Ofenblick (Zeigarnik), variable Belohnung (Skinner),
Verlust-Timer (Kahneman/Tversky), Streak (Commitment), FOMO-Event (Knappheit), Sunk Cost.

*Belohnung und Zufall:* Beinahe-Treffer mit gefälschter Quote, als Gewinn getarnter
Verlust, Automat mit Mitleidszähler, Verhältnisplan statt Zeitplan, heimlich
nachgeregelte Trefferquote.

*Zeit und Rhythmus:* Energie mit Rückkehrterminen, Login-Kalender mit Rücksetzer,
Saison mit Ablaufdatum, künstliche Wartezeit mit Beschleunigen-Knopf, überlaufender
Zwischenspeicher.

*Fortschritt und Besitz:* vorgefüllte Stempelkarte, Zielgradient in den Balken, Katalog
mit Lücken, Erfolgsliste, selbst benannte Anlage (IKEA-Effekt).

*Sozial:* erfundene Mitspieler, parasoziale Figur, ein Nachbar mit konstantem Vorsprung,
Rangliste mit Gummiband.

*Aufmerksamkeit und Geld:* Premiumwährung, übertriebene Rückmeldung, blinkender
Fenstertitel, endloser Verlauf ohne Stopp-Signal, künstliche Wartungsausfälle
(Need-Frustration).

Jeder Zettel nennt seine Quelle, zeigt die echte Statistik des Spielers und bleibt im
Archiv nachlesbar. Wo die Forschungslage schwach ist — Zeigarnik-Gedächtnisvorteil,
66-Tage-Regel, Phantomvibrieren, parasozialer Kaufeffekt, Bildschirmzeit und
Wohlbefinden — sagt der Zettel das ausdrücklich dazu.

Erfundene Zahlen entstehen aus einem deterministischen Pseudozufall, damit das
Glashaus-Panel sie nachrechnen statt nur behaupten kann — es sagt sogar vorher, was der
nächste Zug am Automaten bringt, und nennt die tatsächliche Trefferquote, während der
Geschenk-Button noch den Nennwert zeigt.

**Klarheit** ist die Meta-Währung fürs Verstehen. Man kauft damit keine Produktion,
sondern schaltet Teile des Spiels ab — bis hin zum Glaskasten-Modus und zum Abspann.

## Sprache

Das Spiel liegt vollständig auf Deutsch und Englisch vor — Oberfläche, alle 31
Beipackzettel samt Quellen, Shop, Spiegel-Bericht, Meldungen und Fenstertitel.
Die Startsprache richtet sich nach der Browsersprache, der Umschalter sitzt oben
rechts, und die Wahl wird im Spielstand gespeichert. Zahlen- und Datumsformate
wechseln mit (Dezimalkomma gegen Dezimalpunkt).

Technisch bleibt das deutsche Original die Vorlage: Das Objekt `EN` legt sich als
Auflage darüber. Fehlt dort ein Eintrag, erscheint weiterhin der deutsche Text,
statt dass eine Lücke entsteht.

## Daten

Alles liegt ausschließlich im `localStorage` des Browsers. Es gibt keinen Server und
keine Anfrage nach außen. Der Spiegel-Tab wertet diese lokalen Daten aus; „Spielstand
löschen“ entfernt sie vollständig.

## Entwicklung und Test

`index.html?debug=1` blendet ein Dev-Panel ein: Zeitraffer ×60, Sprung um einen Tag,
Ressourcen-Cheats und ein manueller Auslöser für jede der sieben Mechaniken. Ohne den
Parameter ist davon nichts sichtbar.

## Impressum

`impressum.html` enthält die Angaben nach § 5 ECG / § 25 MedienG, im Aufbau wie auf
lichtenberger.dev. Verlinkt ist die Seite aus der festen Leiste am unteren Rand
des Spiels und aus dem Artikel; im Container ist sie zusätzlich ohne Endung unter
`/impressum` erreichbar. Der Link im Spiel ist relativ, damit er auch beim Öffnen
per Doppelklick funktioniert.

## Container und Deployment

Für den Betrieb auf einem Server liegt ein Container bei: nginx auf Alpine,
darin nur `index.html`, das Impressum und der Artikel. Der Prozess läuft als
Benutzer `nginx`
auf Port 8080, das Dateisystem ist schreibgeschützt (`read_only`), nur `/tmp`
ist beschreibbar, alle Capabilities sind entzogen.

Die ausgelieferte Content-Security-Policy erlaubt `'unsafe-inline'` für Skript
und Stil — beides steht ja in der Datei — sowie `data:` für das per Canvas
gezeichnete Favicon, und sonst nichts. `connect-src 'none'` heißt: Kein `fetch`,
kein XHR, kein WebSocket. Damit ist die Behauptung des Spiels, dass kein Byte
das Gerät verlässt, nicht mehr nur eine Zusage im Footer, sondern eine Regel,
die der Browser durchsetzt.

**Routing über Traefik.** `docker-compose.yml` veröffentlicht keinen Port,
sondern hängt sich in das bestehende Traefik-Netz des Hosts und beschreibt sich
über Labels. Ein Router bedient beide Domains gleichberechtigt, `www.` wird je
Domain auf die nackte Adresse weitergeleitet, HSTS sitzt am TLS-Abschluss.

Zum Ausprobieren ohne Traefik genügt der nackte Container:

```sh
docker build -t honest-idle-game .
docker run --rm -p 8080:8080 honest-idle-game
# http://localhost:8080  und  http://localhost:8080/healthz
```

`/healthz` antwortet mit `ok` und wird auch vom `HEALTHCHECK` des Images
benutzt.

## Auslieferung über GitHub Actions

Derselbe Host und dasselbe Traefik wie bei lichtenberger.dev.

`.github/workflows/deploy.yml` läuft bei jedem Push auf `main` und bei manuellem
Auslösen:

1. **build** — baut das Abbild und legt es in GHCR ab
   (`ghcr.io/d1gl3/the-honest-idle-game`, Marken `latest` und `sha-<commit>`).
   Dafür genügt der eingebaute `GITHUB_TOKEN`.
2. **deploy** — kopiert `docker-compose.yml` per SSH auf den Host, meldet sich
   dort an GHCR an, `docker compose pull`, `up -d`. Anschließend wird gewartet,
   bis der Container den Zustand `healthy` meldet; bleibt er aus, schlägt der
   Lauf fehl und zeigt die letzten Logzeilen.

Solange `DEPLOY_SSH_KEY` fehlt, wird der zweite Schritt sauber übersprungen
statt rot zu scheitern — das Abbild landet trotzdem in GHCR.

`.github/workflows/ci.yml` läuft auf allen anderen Zweigen und in Pull Requests:
Abbild bauen, Container starten, alle Pfade abklopfen (Spiel, Impressum, Artikel,
Bilder, `/healthz`, 404), die Sicherheitskopfzeilen prüfen — darunter
ausdrücklich `connect-src 'none'`, damit die Zusage des Spiels nicht
unbemerkt aus der Auslieferung fällt — und nachsehen, dass der Prozess nicht als
root läuft.

### Einmalige Einrichtung

**1. DNS** — alle vier Namen auf den Host zeigen lassen:

```
honest-idle-game.de.       A   217.154.81.233
www.honest-idle-game.de.   A   217.154.81.233
honest-idle-game.com.      A   217.154.81.233
www.honest-idle-game.com.  A   217.154.81.233
```

**2. Host** — Verzeichnis für den Dienst anlegen, der Benutzer `deploy` und das
Netz `traefik` existieren bereits von lichtenberger.dev:

```sh
sudo -u deploy mkdir -p /home/deploy/the-honest-idle-game
```

Der Verzeichnisname muss zu nichts passen — er landet in `DEPLOY_PATH` und wird
sonst nirgends gebraucht. Auf dem bestehenden Host heißt er noch
`the-honnest-idle-game`, aus der Zeit vor der Umbenennung des Repositories;
[docs/OPEN-SOURCE.md](docs/OPEN-SOURCE.md) sagt, wie man ihn gefahrlos mitzieht
oder warum man es lassen kann.

**3. Secrets und Variablen** — unter *Settings → Secrets and variables →
Actions*. Der vorhandene Deploy-Schlüssel kann weiterverwendet werden; er muss
nur in diesem Repository noch einmal hinterlegt werden, denn Secrets gelten je
Repository:

| Name              | Art                        | Wert                                              |
| ----------------- | -------------------------- | ------------------------------------------------- |
| `DEPLOY_SSH_KEY`  | Secret                     | **privater** SSH-Schlüssel des Benutzers `deploy`  |
| `DEPLOY_HOST`     | Secret oder Variable       | Adresse des Zielhosts                             |
| `DEPLOY_USER`     | Secret oder Variable       | `deploy`                                          |
| `DEPLOY_PATH`     | Secret oder Variable       | `/home/deploy/the-honest-idle-game`              |
| `DEPLOY_PORT`     | Secret oder Variable       | *(optional)* SSH-Port, falls nicht 22             |

Alles gilt **je Repository**. Fehlt eines der vier Pflichtfelder, überspringt der
Workflow den Deploy mit einer Notiz, die den fehlenden Namen nennt — das Abbild
landet trotzdem in GHCR. Läuft sshd auf dem Host nicht auf 22, muss `DEPLOY_PORT`
hier eigens gesetzt werden, auch wenn ein anderes Repository denselben Host schon
erfolgreich beliefert — sonst bricht `scp` mit `dial tcp …:22: i/o timeout` ab.
Der Workflow prüft die Erreichbarkeit deshalb vorab und sagt es deutlich, statt in
einen Zeitablauf zu laufen.

Die vier lesen sich als `${{ secrets.X || vars.X }}`; ein gesetztes Secret
gewinnt. Als Secret werden sie in den Actions-Logs maskiert, als Variable stehen
sie dort im Klartext — und Logs eines öffentlichen Repositories kann jeder lesen.
Welcher Wert wohin gehört und warum ausgerechnet `DEPLOY_USER` **kein** Secret
sein sollte, steht in [docs/OPEN-SOURCE.md](docs/OPEN-SOURCE.md).

Aus der Datei sind sie in jedem Fall verschwunden, damit ein öffentliches
Repository keine fertige Landkarte des Servers mitliefert und ein Fork nicht
versehentlich gegen fremde Infrastruktur läuft.

> Das GHCR-Paket wird beim Deploy mit dem `GITHUB_TOKEN` des Laufs gezogen und
> funktioniert deshalb auch, solange es privat ist.

## Artikel

`blog/the-honest-idle-game.html` beschreibt das Projekt aus
medienpsychologischer Sicht: alle 31 Effekte kurz erklärt, der Faktencheck der
Quellen und eine geprüfte Literaturliste.

## Unterstützen

<https://buymeacoffee.com/d1gl3>

Freiwillig und folgenlos. Es gibt dafür keine Währung im Spiel, keinen Vorteil,
kein Abzeichen und keine Erwähnung im Abspann — ein Spiel, das Monetarisierung
seziert, sollte sie nicht durch die Hintertür einführen. Der Link sitzt in der
festen Leiste am unteren Rand, neben Impressum und Quelltext, und ist bewusst
leise gehalten: keine Grafik, kein Blinken, kein Einblenden nach der zehnten
Minute.

Er ändert auch nichts an der Zusage des Spiels. Ein Link sendet nichts; erst der
Klick öffnet eine neue Seite. `Referrer-Policy: no-referrer` sorgt dafür, dass
buymeacoffee.com dabei nicht erfährt, woher der Besuch kam, und die CSP bleibt
unangetastet — `connect-src 'none'` gilt weiterhin, es wird kein Abzeichen und
kein Skript von dort nachgeladen.

## Open Source

Lizenz: [MIT](LICENSE). Regeln für Beiträge: [CONTRIBUTING.md](CONTRIBUTING.md).
Sicherheitsmeldungen: [SECURITY.md](SECURITY.md).

Was im Repository eingestellt sein muss, damit die Öffnung gefahrlos ist, steht
in [docs/OPEN-SOURCE.md](docs/OPEN-SOURCE.md) — Sichtbarkeit, Standardzweig,
Token-Rechte, Fork-Pull-Requests, Secret Scanning.
