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

## Artikel

`blog/the-honest-idle-game.html` beschreibt das Projekt aus
medienpsychologischer Sicht: alle 31 Effekte kurz erklärt, der Faktencheck der
Quellen und eine geprüfte Literaturliste.
