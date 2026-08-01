# Skinner

Ein Idle-Game, das seine eigenen Manipulationsmechaniken offenlegt, während sie wirken.

Das ganze Spiel steckt in `index.html` — eingebettetes CSS, Vanilla-JavaScript, keine
Frameworks, keine Build-Tools, keine externen Abhängigkeiten, keine Netzwerk-Requests.
Doppelklick auf die Datei genügt, ein Server ist nicht nötig.

## Was drin ist

**Schicht 1 — das Idle-Game.** Eine Fabrik für Aufmerksamkeit, Ressource: Impulse.
Klick-Button, sechs Generatoren (Reiz, Gewohnheit, Schleife, Trigger, Ritual, System),
Prestige über Synapsen, Offline-Progression bis acht Stunden.

**Schicht 2 — der Beipackzettel.** Sieben Mechaniken wirken zuerst und werden danach
seziert: Zahlenrausch, Ofenblick (Zeigarnik), variable Belohnung (Skinner), Verlust-Timer
(Kahneman/Tversky), Streak (Commitment), FOMO-Event (Knappheit), Sunk Cost. Jeder Zettel
zeigt die echte Statistik des Spielers und bleibt im Archiv nachlesbar.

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
