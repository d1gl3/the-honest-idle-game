# The Honest Idle Game

Ein Idle-Game, das seine eigenen Manipulationsmechaniken offenlegt, während sie wirken.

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
lichtenberger.dev. Verlinkt ist die Seite aus dem Spiel-Footer und aus dem Artikel;
im Container ist sie zusätzlich ohne Endung unter `/impressum` erreichbar. Der Link
im Spiel ist relativ, damit er auch beim Öffnen per Doppelklick funktioniert.

## Container und Deployment

Für den Betrieb auf einem Server liegt ein Container bei: nginx auf Alpine,
darin nur `index.html` und der Artikel. Der Prozess läuft als Benutzer `nginx`
auf Port 8080, das Dateisystem ist schreibgeschützt (`read_only`), nur `/tmp`
ist beschreibbar, alle Capabilities sind entzogen.

Die ausgelieferte Content-Security-Policy erlaubt `'unsafe-inline'` für Skript
und Stil — beides steht ja in der Datei — sowie `data:` für das per Canvas
gezeichnete Favicon, und sonst nichts. `connect-src 'none'` heißt: Kein `fetch`,
kein XHR, kein WebSocket. Damit ist die Behauptung des Spiels, dass kein Byte
das Gerät verlässt, nicht mehr nur eine Zusage im Footer, sondern eine Regel,
die der Browser durchsetzt.

**Routing über Traefik.** `docker-compose.yml` veröffentlicht keinen Port,
sondern hängt sich in ein bestehendes Traefik-Netz und beschreibt sich über
Labels: HTTPS-Router auf `honest-idle-game.org`, Weiterleitung von HTTP auf
HTTPS, Weiterleitung von `www.` auf die nackte Domain, HSTS am TLS-Abschluss.
Beide Namen müssen per DNS auf den Server zeigen.

```sh
cp .env.example .env          # Domain, Netzname, Certresolver anpassen
docker network create traefik # nur falls das Netz noch nicht existiert
docker compose up -d --build
```

Zum Ausprobieren ohne Traefik genügt der nackte Container:

```sh
docker build -t honest-idle-game .
docker run --rm -p 8080:8080 honest-idle-game
# http://localhost:8080  und  http://localhost:8080/healthz
```

`/healthz` antwortet mit `ok` und wird auch vom `HEALTHCHECK` des Images
benutzt.

## Artikel

`blog/the-honest-idle-game.html` beschreibt das Projekt aus
medienpsychologischer Sicht: alle 31 Effekte kurz erklärt, der Faktencheck der
Quellen und eine geprüfte Literaturliste.
