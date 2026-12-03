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

`.github/workflows/publish.yml` läuft bei jedem Push auf `main`, bei manuellem
Auslösen und wöchentlich nach Zeitplan. Er baut nur das Abbild, legt es in GHCR
ab (`ghcr.io/d1gl3/the-honest-idle-game`) und prüft es mit Trivy auf behebbare
CRITICAL/HIGH-Schwachstellen. Jeder Lauf bekommt eine eigene Marke, die nie
überschrieben wird:

| Auslöser               | Marke                          |
| ---------------------- | ------------------------------ |
| Push auf `main`        | `sha-<commit>`                 |
| Zeitplan oder manuell  | `rebuild-<UTC-Zeitstempel>`    |

Über den wöchentlichen Neubau kommen Alpine-Sicherheitsupdates ins Abbild, auch
wenn sich am Spiel nichts geändert hat. `latest` wird der Bequemlichkeit halber
weiter geschoben, im Betrieb benutzt es aber niemand.

**Das Deployment liegt nicht in diesem Repository.** Welche Marke auf dem Server
läuft, ist in einem eigenen Ansible-Repository festgeschrieben; live geht eine
neue Version, indem dort die Marke geändert wird. Hier gibt es keinen
SSH-Schlüssel, keine Hostadresse und kein `DEPLOY_*`-Secret mehr. Ein Fork kann
also nicht versehentlich gegen fremde Infrastruktur laufen, und die öffentlichen
Logs verraten nichts über den Server. `docker-compose.yml` bleibt als Beispiel,
wie man den Container hinter Traefik betreibt.

`.github/workflows/ci.yml` läuft auf allen anderen Zweigen und in Pull Requests:
Abbild bauen, Container starten, alle Pfade abklopfen (Spiel, Impressum, Artikel,
Bilder, `/healthz`, 404), die Sicherheitskopfzeilen prüfen — darunter
ausdrücklich `connect-src 'none'`, damit die Zusage des Spiels nicht
unbemerkt aus der Auslieferung fällt — und nachsehen, dass der Prozess nicht als
root läuft.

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
