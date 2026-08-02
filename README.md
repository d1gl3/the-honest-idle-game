# Skinner

Ein Idle-Game, das seine eigenen Manipulationsmechaniken offenlegt, während sie wirken.

Das ganze Spiel steckt in `index.html` — eingebettetes CSS, Vanilla-JavaScript, keine
Frameworks, keine Build-Tools, keine externen Abhängigkeiten, keine Netzwerk-Requests.
Doppelklick auf die Datei genügt, ein Server ist nicht nötig.

## Was drin ist

**Schicht 1 — das Idle-Game.** Eine Fabrik für Aufmerksamkeit, Ressource: Impulse.
Klick-Button, sechs Generatoren (Reiz, Gewohnheit, Schleife, Trigger, Ritual, System),
Prestige über Synapsen, Offline-Progression bis acht Stunden.

**Schicht 2 — der Beipackzettel.** Zweiundzwanzig Mechaniken wirken zuerst und werden
danach seziert.

*Grundlagen:* Zahlenrausch, Ofenblick (Zeigarnik), variable Belohnung (Skinner),
Verlust-Timer (Kahneman/Tversky), Streak (Commitment), FOMO-Event (Knappheit), Sunk Cost.

*Belohnung und Zufall:* Beinahe-Treffer mit gefälschter Quote, als Gewinn getarnter
Verlust, Automat mit Mitleidszähler.

*Zeit und Rhythmus:* Energie mit Rückkehrterminen, Login-Kalender mit Rücksetzer,
Saison mit Ablaufdatum.

*Fortschritt:* vorgefüllte Stempelkarte (Endowed Progress), Zielgradient in den Balken,
Katalog mit Lücken, Erfolgsliste.

*Sozial und Aufmerksamkeit:* erfundene Mitspieler, eine parasoziale Figur,
Premiumwährung, übertriebene Rückmeldung, blinkender Fenstertitel.

Jeder Zettel nennt seine Quelle, zeigt die echte Statistik des Spielers und bleibt im
Archiv nachlesbar. Wo die Forschungslage schwach ist — Zeigarnik-Gedächtnisvorteil,
66-Tage-Regel, Phantomvibrieren, parasozialer Kaufeffekt — sagt der Zettel das
ausdrücklich dazu.

Alle Erweiterungen zusammen bringen rund fünf Prozent Mehreinkommen; sie verändern das
Spielgefühl, nicht die Kurve. Erfundene Zahlen entstehen aus einem deterministischen
Pseudozufall, damit das Glashaus-Panel sie nachrechnen statt nur behaupten kann — es
sagt sogar vorher, was der nächste Zug am Automaten bringt.

**Klarheit** ist die Meta-Währung fürs Verstehen. Man kauft damit keine Produktion,
sondern schaltet Teile des Spiels ab — bis hin zum Glaskasten-Modus und zum Abspann.

## Daten

Alles liegt ausschließlich im `localStorage` des Browsers. Es gibt keinen Server und
keine Anfrage nach außen. Der Spiegel-Tab wertet diese lokalen Daten aus; „Spielstand
löschen“ entfernt sie vollständig.

## Entwicklung und Test

`index.html?debug=1` blendet ein Dev-Panel ein: Zeitraffer ×60, Sprung um einen Tag,
Ressourcen-Cheats und ein manueller Auslöser für jede der sieben Mechaniken. Ohne den
Parameter ist davon nichts sichtbar.
