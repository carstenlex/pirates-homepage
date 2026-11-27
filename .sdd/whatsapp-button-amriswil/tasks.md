> Hinweis zu den Prüfbefehlen: Die `grep`-Prüfungen laufen gegen einen **unminifizierten** Build (`hugo --gc --cleanDestinationDir`), weil der Minifier Anführungszeichen entfernt. Gezählt wird mit `grep -o … | wc -l`. Alle Befehle laufen im Projektverzeichnis. Hugo muss installiert sein (gleiche Version wie im Workflow `.github/workflows/hugo.yml`); fehlt es, sind build-abhängige Prüfungen als übersprungen zu markieren.
>
> Build-Gate: `hugo --gc --minify > build.log 2>&1; echo $?` (muss `0` ausgeben), danach `grep -ci warn build.log` (muss `0` liefern; `grep` endet dabei mit Exit-Code 1, das ist erwartet).

## Task [01-kontaktdaten-pro-tabelle]

Die kontaktdaten werden pro Standort gepflegt (Arbon, Amriswil), und jede Trainingstabelle verweist auf ihren Kontakteintrag. Der Block über der Arbon-Tabelle und die Kontaktseite sehen danach genau so aus wie vorher; Grundlage für den Amriswil-Block ist gelegt.

### Implementation steps

- [x] Die zentrale Kontaktdatei auf zwei Einträge `arbon` und `amriswil` umstellen; `arbon` enthält die bisherigen Werte plus Button-Beschriftung «Schreib uns auf WhatsApp», `amriswil` bleibt in diesem Task zunächst weg.
- [x] In der Trainingszeiten-Datendatei der ersten Tabelle den Verweis `kontakt: arbon` hinzufügen (Tabellenzeilen nicht ändern).
- [x] Das WhatsApp-Partial so umbauen, dass es einen Kontakteintrag als Parameter erhält (Button-Beschriftung aus den Daten, Pflichtfeldprüfung inkl. Beschriftung mit klarer Fehlermeldung).
- [x] Im Trainingszeiten-Partial den Aufruf von vor der Schleife in die Tabellenschleife verlegen: Block über der jeweiligen Tabelle, nur wenn die Tabelle einen Kontaktverweis hat.
- [x] Den Shortcode der Kontaktseite auf den Eintrag `arbon` umstellen.
- [ ] ~~Bauen und Startseite sowie Kontaktseite mit dem Stand vor der Änderung vergleichen.~~ *(skipped: Hugo lokal nicht installiert)*

### Acceptance criteria

- [ ] ~~`public/index.html` enthält genau einmal «Schreib uns auf WhatsApp» mit Link `https://wa.me/41799431556?text=` und kodiertem Text «Hallo, ich interessiere mich für ein Probetraining.».~~ *(skipped: Hugo lokal nicht installiert, kein Build möglich)*
- [ ] ~~Der Block steht im HTML vor der ersten `trainingszeiten-table` und enthält «Carsten Lex», `tel:+41799431556` und `mailto:info@pirates-basketball.ch`.~~ *(skipped: Hugo lokal nicht installiert, kein Build möglich)*
- [ ] ~~`public/kontakt/index.html` enthält weiterhin `mailto:info@pirates-basketball.ch`, `tel:+41799431556`, «079 943 15 56» und «Carsten Lex, Präsident».~~ *(skipped: Hugo lokal nicht installiert, kein Build möglich)*
- [ ] ~~Ein entfernter Pflichtwert (z. B. `button_text` im Eintrag `arbon`) lässt den Build mit klarer Fehlermeldung fehlschlagen; danach wird der Wert wiederhergestellt.~~ *(skipped: Hugo lokal nicht installiert, kein Build möglich)*
- [ ] ~~Der Inhalt der `<table>`-Elemente in `public/index.html` ist identisch zum Stand vor der Änderung.~~ *(skipped: Hugo lokal nicht installiert, kein Build möglich)*

### Quality gates

- [ ] ~~Build-Gate (siehe Hinweis oben) gibt 0 aus und `grep -ci warn build.log` liefert 0.~~ *(skipped: Hugo lokal nicht installiert)*
- [x] `git status --porcelain themes/` liefert keine Ausgabe.
- [x] `git diff -- data/trainingszeiten.yaml | grep -E '^[+-] +- \{'` liefert keine Ausgabe (Tabellenzeilen unverändert).
- [x] `git diff --stat -- data/hallen.yaml layouts/partials/extend-head.html content/impressum.md content/datenschutz.md` liefert keine Ausgabe.

## Task [02-whatsapp-button-amriswil]

Besucher sehen direkt über der Tabelle «Amriswil – Trainingszeiten» einen zweiten grünen Button «Schreib Manuel auf WhatsApp», der WhatsApp mit einer Amriswil-Nachricht an Manuel Nagel öffnet. Darunter stehen Name, Telefonnummer und E-Mail als anklickbarer Text.

### Implementation steps

- [ ] In der zentralen Kontaktdatei den Eintrag `amriswil` ergänzen: Name Manuel Nagel, Telefon `41764111041` (Anzeige «+41 76 411 10 41»), E-Mail info@pirates-basketball.ch, Beschriftung «Schreib Manuel auf WhatsApp», Vorlagetext «Hallo, ich interessiere mich für ein Probetraining in Amriswil.». Eine Rolle ist nicht nötig, sofern die Pflichtfeldprüfung des Partials sie nicht verlangt.
- [ ] In der Trainingszeiten-Datendatei der Amriswil-Tabelle den Verweis `kontakt: amriswil` ergänzen.
- [ ] Im projekteigenen CSS prüfen, dass zwei Blöcke untereinander sauber aussehen (Abstand), ohne neue Hex-Werte.
- [ ] Bauen und Startseite bei 375 px und 1280 px ansehen.

### Acceptance criteria

- [ ] `public/index.html` enthält genau zwei WhatsApp-Buttons: «Schreib uns auf WhatsApp» (Nummer 41799431556) und «Schreib Manuel auf WhatsApp» mit Link `https://wa.me/41764111041?text=` und korrekt kodiertem Text «Hallo, ich interessiere mich für ein Probetraining in Amriswil.» (Umlaut kodiert).
- [ ] Der Amriswil-Block steht im HTML vor der zweiten `trainingszeiten-table` (und nach der ersten Tabelle) und enthält «Manuel Nagel», «+41 76 411 10 41», `tel:+41764111041` und `mailto:info@pirates-basketball.ch`.
- [ ] Der Arbon-Block ist unverändert (Nummer, Text, Beschriftung wie nach Task 01).
- [ ] `public/kontakt/index.html` enthält weder «Manuel» noch `41764111041`.
- [ ] Der Inhalt der `<table>`-Elemente ist unverändert gegenüber dem Stand nach Task 01.
- [ ] Im Browser sind beide Blöcke bei 375 px vollständig sichtbar, ohne seitliches Scrollen, und der Amriswil-Button öffnet WhatsApp mit der vorausgefüllten Nachricht.

### Quality gates

- [ ] Build-Gate (siehe Hinweis oben) gibt 0 aus und `grep -ci warn build.log` liefert 0.
- [ ] `git status --porcelain themes/` liefert keine Ausgabe.
- [ ] `git diff -- data/trainingszeiten.yaml | grep -E '^[+-] +- \{'` liefert keine Ausgabe (Tabellenzeilen unverändert).
- [ ] `git diff -- assets/css | grep -E '^\+.*#[0-9a-fA-F]{3,6}'` liefert keine Ausgabe.
