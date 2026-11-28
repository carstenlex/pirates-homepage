> Hinweis zu den Prüfbefehlen: Die `grep`-Prüfungen laufen gegen einen **unminifizierten** Build (`hugo --gc --cleanDestinationDir`), weil der Minifier Anführungszeichen entfernt. Alle Befehle laufen im Projektverzeichnis. Hugo ist installiert (gleiche Version wie im Workflow `.github/workflows/hugo.yml`).
>
> Build-Gate: `hugo --gc --minify > build.log 2>&1; echo $?` (muss `0` ausgeben), danach `grep -ci warn build.log` (muss `0` liefern; `grep` endet dabei mit Exit-Code 1, das ist erwartet).
>
> Die Logos liegen bereits unter `assets/img/sponsoren/` (`raiffeisenlogorgb.png`, `jugendundsportwhite.png`, `cool-clean.png`, `ig-sport-arbon-logo.jpeg`).

## Task [01-hauptsponsor-im-footer]

Auf jeder Seite erscheint unterhalb des Footer-Menüs ein Sponsoren-Banner mit dem Raiffeisen-Logo als Hauptsponsor. Das Logo liegt auf einer hellen Kachel (lesbar im dunklen Erscheinungsbild), ist anklickbar und öffnet die Raiffeisen-Webseite in einem neuen Tab. Sponsorendaten werden zentral gepflegt, ein fehlendes Logo lässt den Build fehlschlagen. Das Theme bleibt unverändert.

### Implementation steps

- [x] Zentrale Datendatei `data/sponsoren.yaml` anlegen mit dem Eintrag `hauptsponsor` (Name «Raiffeisen», URL `https://www.raiffeisen.ch`, Logo `img/sponsoren/raiffeisenlogorgb.png`, relativ zu `assets/`).
- [x] Ein Sponsoren-Partial anlegen, das den Hauptsponsor ausgibt: Logo über `resources.Get`, Breite/Höhe aus der Ressource, `loading="lazy"`, Link mit `target="_blank"` und `rel="noopener noreferrer"`, `alt` aus dem Namen. Fehlendes Logo oder fehlender Pflichtwert bricht mit `errorf` und klarer Meldung ab (Vorbild: Beiträge-Partial).
- [x] Die Footer-Erweiterung anlegen, die das Sponsoren-Partial einbindet (vom Theme am Ende des Footers eingebunden).
- [x] Styling mit Klassenpräfix `sponsoren-` in `assets/css/custom.css`: zentrierte Anordnung, Logo auf heller Kachel (weisser Hintergrund, abgerundet, Innenabstand), Breitenbegrenzung für den Hauptsponsor, kein seitliches Scrollen bei 375 px.
- [ ] ~~Mit `hugo server` Startseite, Über uns und Kontakt im dunklen Modus (Desktop und 375 px) prüfen.~~ *(skipped: kein Browser verfügbar)*

### Acceptance criteria

- [x] Nach `hugo --gc --cleanDestinationDir` enthalten `public/index.html`, `public/about/index.html`, `public/kontakt/index.html`, `public/impressum/index.html` und `public/datenschutz/index.html` jeweils genau einen Link `href="https://www.raiffeisen.ch"` mit `target="_blank"` und `rel="noopener noreferrer"`.
- [x] Das Logo-`<img>` im Banner hat `alt="Raiffeisen"`, `width`/`height` und eine URL, die mit dem `baseURL`-Pfad (`/pirates-homepage/`) beginnt; die Datei existiert in `public/`.
- [x] Das Banner steht im HTML nach den Footer-Links «Impressum» und «Datenschutz», die weiterhin vorhanden sind: In `public/index.html` (unminifiziert) ist die Zeilennummer von `raiffeisen.ch` (`grep -n`) grösser als die von `/impressum/` und `/datenschutz/`.
- [x] Das Logo ist scharf und lädt effizient: Das `<img>` hat `loading="lazy"`, und die intrinsische Breite der Logo-Datei beträgt mindestens das Doppelte der in `custom.css` festgelegten maximalen Anzeigebreite (Stories 11 und 12).
- [ ] ~~Das Raiffeisen-Logo ist im dunklen Erscheinungsbild auf einer hellen Kachel klar erkennbar; bei 375 px kein seitliches Scrollen (manuell)~~ *(skipped: kein Browser verfügbar; `grep -c sponsoren- custom.css` = 3, CSS: weisse Kachel, max-width 100%)*
- [x] Wird in `data/sponsoren.yaml` der Logo-Pfad auf eine nicht vorhandene Datei gesetzt, bricht `hugo` mit einer Fehlermeldung ab, die den Pfad nennt; danach wird der Wert wiederhergestellt.

### Quality gates

- [x] Build-Gate (siehe Hinweis oben) gibt 0 aus und `grep -ci warn build.log` liefert 0.
- [x] Das Theme bleibt unverändert: `git -C themes/blowfish status --porcelain` vor Beginn des Tasks notieren und danach prüfen, dass die Ausgabe identisch ist (das Theme ist bereits als geändert markiert, `M themes/blowfish`).
- [x] `git diff --stat -- hugo.toml data/trainingszeiten.yaml data/kontakt.yaml content/` liefert keine Ausgabe.

## Task [02-partner-logos]

Im Banner erscheinen unter bzw. neben dem Hauptsponsor die Partner Jugend und Sport, Cool and Clean und IG Sport Arbon. Sie sind untereinander gleich gross, kleiner als Raiffeisen, anklickbar (neuer Tab) und brechen auf kleinen Bildschirmen auf mehrere Zeilen um.

### Implementation steps

- [x] In `data/sponsoren.yaml` die Liste `partner` mit drei Einträgen ergänzen (Jugend und Sport `https://www.jugendundsport.ch`, Cool and Clean `https://www.coolandclean.ch`, IG Sport Arbon `https://www.sportarbon.ch`, jeweils mit Logo-Pfad).
- [x] Das Sponsoren-Partial erweitern: Partner in einer Schleife ausgeben, gleiche Link- und Logo-Regeln und gleiche Pflichtfeldprüfung wie beim Hauptsponsor. Eine leere oder fehlende Partnerliste ist erlaubt.
- [x] Styling ergänzen: Partner mit einheitlicher Höhe/Breitenbegrenzung auf heller Kachel, Umbruch ohne Überlauf, Hauptsponsor sichtbar grösser.
- [ ] ~~Mit `hugo server` Desktop und 375 px im dunklen Modus prüfen; breite Logos (4:1 bis 6:1) dürfen nicht abgeschnitten oder verzerrt werden.~~ *(skipped: kein Browser verfügbar)*

### Acceptance criteria

- [x] Auf allen fünf Seiten (Start, Über uns, Kontakt, Impressum, Datenschutz) enthält das gebaute HTML je einen Link zu `https://www.raiffeisen.ch`, `https://www.jugendundsport.ch`, `https://www.coolandclean.ch` und `https://www.sportarbon.ch`, alle mit `target="_blank"` und `rel="noopener noreferrer"`.
- [x] Jedes Logo-`<img>` im Banner hat ein nicht leeres `alt` (Raiffeisen, Jugend und Sport, Cool and Clean, IG Sport Arbon) sowie `width` und `height`.
- [x] Das Raiffeisen-Logo ist sichtbar grösser als die drei Partner-Logos, die untereinander gleich gross sind: In `custom.css` ist die maximale Anzeigegrösse des Hauptsponsors grösser als die der Partner, und alle drei Partner nutzen dieselbe Regel (Sichtprüfung am Desktop in `hugo server`).
- [ ] ~~Bei 375 px Viewport-Breite sind auf Startseite und Kontaktseite alle Logos vollständig sichtbar, umbrechen bei Bedarf und es gibt kein seitliches Scrollen (manuell in `hugo server` geprüft).~~ *(skipped: kein Browser verfügbar; CSS: flex-wrap, max-width 100%)*
- [x] Für alle Partner-Logos beträgt die intrinsische Breite mindestens das Doppelte der maximalen Anzeigebreite aus `custom.css`, und alle `<img>` tragen `loading="lazy"`.
- [x] Ein probeweise in `data/sponsoren.yaml` ergänzter Partner (z. B. mit URL `https://example.org/test`) erscheint nach dem Neubauen: `grep -c 'https://example.org/test' public/index.html` liefert 1, ohne Änderung an Layout-Dateien. Danach wird der Eintrag entfernt und `git diff --stat data/sponsoren.yaml` zeigt nur die beabsichtigten Partner-Einträge.

### Quality gates

- [x] Build-Gate (siehe Hinweis oben) gibt 0 aus und `grep -ci warn build.log` liefert 0.
- [x] `git diff --stat -- hugo.toml data/trainingszeiten.yaml data/kontakt.yaml content/` liefert keine Ausgabe.
- [x] Das Theme bleibt unverändert: `git -C themes/blowfish status --porcelain` liefert dieselbe Ausgabe wie vor Beginn des Tasks.

## Task [03-sponsoren-build-pruefung]

Ein Prüfskript im Ordner `scripts/` stellt automatisiert sicher, dass das Sponsoren-Banner auf allen Seiten korrekt gebaut wird. Die Pflege der Sponsoren ist im README beschrieben.

### Implementation steps

- [x] Ein Skript `scripts/check-sponsoren.sh` nach dem Vorbild der vorhandenen Prüfskripte (`scripts/check-hero.sh`, `scripts/check-ueber-uns.sh`) anlegen: baut die Seite in ein temporäres Zielverzeichnis ausserhalb des Projekts und prüft das gebaute HTML. Anders als die Geschwister-Skripte baut es bewusst **ohne** `--minify`, weil der Minifier Anführungszeichen entfernt und die Muster sonst nicht greifen.
- [x] Das Skript prüft pro Seite (Start, Über uns, Kontakt, Impressum, Datenschutz) die vier Links, `target`/`rel`, nicht leeres `alt`, Logo-Datei vorhanden unter dem `baseURL`-Pfad.
- [x] Das Skript prüft, dass das Banner nach den Footer-Links Impressum und Datenschutz steht, und beendet sich mit Exit-Code 1 und klarer Meldung bei jeder Abweichung.
- [x] Im README einen kurzen Abschnitt ergänzen: Ablage der Logos, Aufbau von `data/sponsoren.yaml`, Hinweis auf das Prüfskript.

### Acceptance criteria

- [x] `bash scripts/check-sponsoren.sh` endet bei intaktem Stand mit Exit-Code 0 und gibt pro Seite eine OK-Zeile aus.
- [x] Wird in `data/sponsoren.yaml` ein Partner-Link absichtlich geändert (z. B. falsche URL), endet das Skript mit Exit-Code 1 und nennt Seite und fehlenden Link; danach wird der Wert wiederhergestellt.
- [x] Wird `alt` eines Logos entfernt oder `target="_blank"` aus dem Partial genommen, meldet das Skript den Fehler (kurz geprüft, danach zurückgesetzt).
- [x] Das README beschreibt, wie ein weiterer Sponsor hinzugefügt wird (Logo ablegen, Eintrag in `data/sponsoren.yaml`).

### Quality gates

- [x] `bash -n scripts/check-sponsoren.sh` meldet keine Syntaxfehler.
- [x] Build-Gate (siehe Hinweis oben) gibt 0 aus und `grep -ci warn build.log` liefert 0.
- [x] Das Skript hinterlässt keine Spuren im Projekt: `git status --porcelain` liefert vor und nach einem Lauf des Skripts dieselbe Ausgabe.
