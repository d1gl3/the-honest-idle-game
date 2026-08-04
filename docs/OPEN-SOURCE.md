# Das Repository gefahrlos öffentlich machen

Eine Liste zum Abarbeiten. Die Punkte 1 bis 4 gehören **vor** das Umschalten der
Sichtbarkeit, alles ab 5 danach oder direkt im Anschluss.

---

## Vorher

### 1. Standardzweig auf `main` setzen

*Settings → General → Default branch → Switch to another branch → `main`*

Der Standardzweig steht derzeit auf `claude/skinner-idle-game-0f1kej`. Das ist
der Zweig, den GitHub jedem Besucher zuerst zeigt, gegen den Pull Requests
standardmäßig gehen und den `git clone` auscheckt. Solange er falsch steht,
sieht ein Fremder nicht den Stand, der auch ausgeliefert wird — und `deploy.yml`
läuft ohnehin nur auf `main`.

### 2. Deploy-Werte hinterlegen

*Settings → Secrets and variables → Actions*

`deploy.yml` liest Host, Benutzer, Pfad und Port nicht mehr aus der Datei,
sondern aus den Repository-Einstellungen. Sie müssen einmal gesetzt werden,
sonst überspringt der Workflow den Deploy (mit einer Notiz, die den fehlenden
Namen nennt):

| Name             | Reiter                    | Wert                                  |
| ---------------- | ------------------------- | ------------------------------------- |
| `DEPLOY_HOST`    | Secrets **oder** Variables | `217.154.81.233`                      |
| `DEPLOY_USER`    | Secrets **oder** Variables | `deploy`                              |
| `DEPLOY_PATH`    | Secrets **oder** Variables | `/home/deploy/the-honest-idle-game`  |
| `DEPLOY_PORT`    | Secrets **oder** Variables | *(nur falls sshd nicht auf 22 läuft)* |
| `DEPLOY_SSH_KEY` | Secrets                   | privater SSH-Schlüssel von `deploy`   |

> **Achtung nach der Umbenennung des Repositories.** `DEPLOY_PATH` ist ein
> Verzeichnis auf dem Server, kein Verweis auf GitHub — es wird nicht
> mitumbenannt. Auf dem Host liegt weiterhin
> `/home/deploy/the-honnest-idle-game`, mit dem alten Doppel-n. Zwei Wege:
>
> * **Nichts tun** und `DEPLOY_PATH` auf den alten Pfad setzen. Der
>   Verzeichnisname muss zu nichts passen; der Deploy läuft unverändert weiter.
> * **Mitziehen**, dann aber in dieser Reihenfolge:
>
>   ```sh
>   cd /home/deploy/the-honnest-idle-game
>   docker compose down                     # zuerst! siehe unten
>   cd /home/deploy
>   mv the-honnest-idle-game the-honest-idle-game
>   ```
>
>   Das `down` ist nicht optional. Compose leitet den Projektnamen aus dem
>   Verzeichnisnamen ab. Wird nur umbenannt, hält Compose den laufenden Stapel
>   für ein fremdes Projekt und scheitert beim nächsten `up -d` daran, dass der
>   Name `honest-idle-game` schon vergeben ist — der Container selbst heißt
>   wegen `container_name` unverändert so.

> **Das GHCR-Abbild braucht kein Zutun.** `deploy.yml` bildet den Namen aus
> `${{ github.repository }}`, folgt der Umbenennung also von selbst. Existiert
> das Paket unter dem neuen Namen noch nicht, legt der `build`-Auftrag es beim
> nächsten Push auf `main` an — und er läuft vor dem `deploy`-Auftrag, der es
> zieht. Das alte Paket bleibt daneben liegen, bis es jemand löscht.

### Secret oder Variable?

Der Workflow nimmt für die ersten vier beides: `${{ secrets.X || vars.X }}`,
ein gesetztes Secret gewinnt. Der Unterschied ist nicht, wer die Einstellungen
sehen darf — in *Settings* kommt ohnehin nur, wer Schreibrechte hat, ein
Beitragender aus dem Netz also nie. Der Unterschied liegt im **Protokoll**:

* **Variablen** erscheinen in den Actions-Logs im Klartext. Die Logs eines
  öffentlichen Repositories kann jeder lesen, auch ohne Konto.
* **Secrets** werden dort zu `***` maskiert.

Daraus folgt die Empfehlung je Wert:

| Wert            | Empfehlung | Warum                                                     |
| --------------- | ---------- | --------------------------------------------------------- |
| `DEPLOY_PORT`   | **Secret** | Ein abweichender SSH-Port ist von außen nur durch Scannen zu finden. Genau das, was man nicht verschenkt. |
| `DEPLOY_HOST`   | Variable   | Die A-Records von `honest-idle-game.de` nennen den Server ohnehin. Als Secret schadet er aber auch nicht. |
| `DEPLOY_PATH`   | Variable   | Ein Pfad auf einer Maschine, auf die man ohne Schlüssel nicht kommt. |
| `DEPLOY_USER`   | Variable   | **Nicht als Secret**, siehe unten.                         |

> **Kurze, alltägliche Werte gehören nicht in Secrets.** Die Maskierung ersetzt
> jedes Vorkommen der Zeichenkette im Protokoll. Wäre `deploy` ein Secret,
> würde GitHub das Wort überall schwärzen — in Schrittnamen, in Pfaden, in der
> Ausgabe von `docker compose`. Aus dem Protokoll würde ein Sternenfeld, in dem
> kein Fehler mehr zu finden ist. Dasselbe gilt für einen Port wie `22`: eine
> zweistellige Zahl kommt in Logs überall vor. Ein *abweichender* Port wie
> `2222` ist unauffällig genug, um als Secret zu taugen — `22` selbst ist es
> nicht, und muss es auch nicht sein, weil er die Vorgabe ist und ohnehin nicht
> gesetzt wird.

Secrets werden Pull Requests **aus Forks** nicht mitgegeben — das ist der
Schutz, auf dem der nächste Punkt aufbaut.

### 3. Token-Rechte auf Lesen beschränken

*Settings → Actions → General → Workflow permissions*

* **Read repository contents and packages permissions** auswählen (nicht
  „Read and write“).
* **Allow GitHub Actions to create and approve pull requests** abwählen.

`deploy.yml` fordert sich die Schreibrechte, die es braucht, selbst an
(`packages: write` im `build`-Job); `ci.yml` erklärt sich ausdrücklich als
`contents: read`. Die großzügige Vorgabe wird also von keinem Workflow gebraucht
und würde nur die Folgen eines eingeschleusten Schritts vergrößern.

### 4. Fork-Pull-Requests bremsen

*Settings → Actions → General → Fork pull request workflows from outside
collaborators* → **Require approval for all external contributors**

Ohne das läuft der Docker-Build der CI bei jedem Fremden sofort los. Die CI
verwendet `pull_request` (nicht `pull_request_target`) und bekommt deshalb keine
Secrets zu sehen — aber Rechenzeit auf fremden Zuruf ist trotzdem nichts, was man
verschenken muss.

> Merkregel für später: `pull_request_target` und `workflow_run` laufen mit den
> Secrets des Zielrepositories und dürfen niemals Code aus dem Fork ausführen.
> Hier kommt beides nicht vor, und das sollte so bleiben.

---

## Umschalten

*Settings → General → Danger Zone → Change repository visibility → Public*

Danach ist der komplette Verlauf lesbar, nicht nur der aktuelle Stand. Der wurde
geprüft: kein Schlüssel, kein Token, kein `.env` und keine Zugangsdaten in
irgendeinem Commit. `.env.example` gab es zwischenzeitlich, sie enthielt nur
Vorgabewerte und ist längst wieder entfernt. Es sind zwei Autoren im Verlauf,
beide gewollt.

Was ohnehin öffentlich ist und bleibt: der Name, die Anschrift, die
Telefonnummer und die E-Mail-Adresse aus `impressum.html`. Die stehen nach § 5
ECG / § 25 MedienG dort und sind über die Live-Seite bereits erreichbar; die
Öffnung des Repositories fügt dem nichts hinzu.

---

## Danach

### 5. Beschreibung, Themen, Website

*Repository-Startseite → Zahnrad neben „About“*

Beschreibung, Link auf <https://honest-idle-game.de>, und Themen wie
`idle-game`, `dark-patterns`, `game-design`, `media-psychology`,
`vanilla-javascript`, `single-file`, `no-tracking`. Themen sind der Weg, über
den das Projekt gefunden wird.

### 6. Nicht Gebrauchtes abschalten

*Settings → General → Features*

Wiki, Projects und Discussions sind ungenutzt. Offen und leer wirken sie
verwahrlost; Discussions kann man später gezielt einschalten, wenn Fragen
kommen. Issues bleiben an — sie sind der Kanal für Fehlermeldungen und für
Korrekturen an den Quellenangaben.

### 7. `main` schützen

*Settings → Rules → Rulesets → New branch ruleset*, Ziel `main`

* Löschen verbieten,
* Force-Push verbieten,
* Statusprüfung `container` (und `compose`) als erforderlich eintragen.

Das Ergebnis ist bescheiden, aber es sichert genau das, worauf sich das Projekt
verlässt: Die CI prüft, dass `connect-src 'none'` in der Auslieferung steht.
Fällt diese Zeile heraus, ist die zentrale Zusage des Spiels nur noch eine
Behauptung. Ein Ruleset sorgt dafür, dass so etwas nicht ungeprüft auf `main`
landet — auch nicht durch die eigene Hand um zwei Uhr nachts. Wer allein
arbeitet, sollte sich selbst als Bypass eintragen, statt auf den Schutz zu
verzichten.

### 8. Secret Scanning und Push Protection einschalten

*Settings → Advanced Security*

* **Secret scanning** — durchsucht auch den bestehenden Verlauf.
* **Push protection** — blockiert einen Push, der einen erkannten Schlüssel
  enthält, bevor er im Verlauf steht. Der wertvollste Schalter der ganzen Liste,
  weil er den Fehler verhindert statt ihn zu melden.
* **Private vulnerability reporting** — dadurch funktioniert der in
  `SECURITY.md` beschriebene Weg *Security → Report a vulnerability*.

Für öffentliche Repositories ist das alles kostenlos.

### 9. GHCR-Paket sichtbar machen

*Paketseite → Package settings → Change visibility → Public*

Das Abbild `ghcr.io/d1gl3/the-honest-idle-game` ist privat. Der Deploy zieht es
mit dem `GITHUB_TOKEN` des Laufs und funktioniert deshalb weiter — aber niemand
sonst kann es ziehen. Wer nur spielen will, soll `docker run` benutzen können,
ohne sich anzumelden.

Dabei auch *Manage Actions access* prüfen: Das Repository braucht Schreibzugriff
auf das Paket, sonst scheitert der Build-Schritt.

### 10. Der „Sponsor“-Knopf

`.github/FUNDING.yml` liegt im Repository und trägt `buy_me_a_coffee: d1gl3`.
GitHub blendet den Knopf ein, sobald das Repository öffentlich ist. Falls er
ausbleibt: *Settings → General → Features → Sponsorships* einschalten.

---

## Nachlauf, wenn Zeit ist

* **Actions auf Commit-SHA festnageln.** `appleboy/ssh-action@v1.2.0` und
  `appleboy/scp-action@v0.1.7` bekommen den privaten Deploy-Schlüssel zu sehen.
  Ein Tag ist verschiebbar: Wird das Konto dahinter übernommen und der Tag
  umgehängt, läuft beim nächsten Deploy fremder Code mit dem Schlüssel. Ein SHA
  ist es nicht. Also `appleboy/ssh-action@<40-stelliger-sha> # v1.2.0`
  schreiben — den SHA von der Releases-Seite der Action holen. Für die
  `actions/*`- und `docker/*`-Schritte gilt dasselbe, dort ist der Druck kleiner.
  Danach hält Dependabot (`.github/dependabot.yml`, Ökosystem
  `github-actions`) die Pins aktuell.
* **Deploy-Schlüssel eingrenzen.** In `~/.ssh/authorized_keys` des Benutzers
  `deploy` lässt sich der Schlüssel auf `command="…"` und `from="…"`
  einschränken, damit ein abhandengekommener Schlüssel nicht gleich eine Shell
  ist. GitHub-Runner haben keine festen IP-Bereiche, `from=` hilft also nur
  begrenzt; `command=` schon.
* **CODEOWNERS**, falls jemals mehr als eine Person mitarbeitet.
