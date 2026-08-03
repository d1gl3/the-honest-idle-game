# Mitarbeit

Danke fürs Hinsehen. Ein paar Dinge vorweg, damit niemand Arbeit umsonst macht.

## Die Grundregeln des Projekts

Sie sind nicht verhandelbar, weil ohne sie der Gegenstand des Projekts verloren
geht:

1. **Eine Datei.** Das ganze Spiel steht in `index.html` — CSS und JavaScript
   eingebettet. Kein Framework, kein Build-Schritt, kein Paketmanager, keine
   externe Abhängigkeit. Doppelklick auf die Datei muss weiterhin genügen.
2. **Keine Netzwerkanfragen.** Kein `fetch`, kein XHR, kein WebSocket, keine
   Schriftart und kein Bild von einem fremden Host. Die ausgelieferte CSP setzt
   `connect-src 'none'` durch, und die CI prüft, dass diese Zeile nicht
   verschwindet. Ein Beitrag, der das aufweicht, wird abgelehnt.
3. **Keine Telemetrie, keine Cookies, kein Tracker.** Der Spielstand liegt im
   `localStorage`, sonst nirgends.
4. **Jede Mechanik wird offengelegt.** Wer eine Manipulationsmechanik einbaut,
   baut auch den Beipackzettel dazu: was sie tut, warum sie wirkt, mit Quelle.
   Ist die Forschungslage dünn, sagt der Zettel das ausdrücklich.
5. **Zweisprachig.** Deutsch ist die Vorlage im Markup, Englisch legt sich über
   das Objekt `EN` darüber. Neue Texte brauchen beides.

## Praktisch

* Zweig von `main` abzweigen, Pull Request gegen `main`.
* Commit-Betreffzeilen auf Deutsch, im Imperativ oder als knappe Aussage, wie
  im bestehenden Verlauf.
* `index.html?debug=1` blendet das Dev-Panel ein: Zeitraffer, Tagessprung,
  Ressourcen-Cheats, manuelle Auslöser für jede Mechanik.
* Vor dem Pull Request lokal gegenprüfen:

  ```sh
  docker build -t hig:test .
  docker run --rm -p 8080:8080 hig:test
  # http://localhost:8080  und  http://localhost:8080/healthz
  ```

  Die CI baut denselben Container, klopft alle Pfade ab, prüft die
  Sicherheitskopfzeilen und dass der Prozess nicht als root läuft.

## Inhaltliche Beiträge

Korrekturen an den Quellenangaben sind besonders willkommen — falsch zitierte
Forschung wäre in genau diesem Projekt der schlimmste denkbare Fehler. Bitte mit
Beleg (DOI oder Link) im Pull Request.

## Lizenz

Beiträge stehen unter der MIT-Lizenz dieses Repositories. Mit dem Öffnen eines
Pull Requests erklärst du dich damit einverstanden.
