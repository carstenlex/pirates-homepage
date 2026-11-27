> Hinweis zu den Prüfbefehlen: Die `grep`-Prüfungen laufen gegen einen **unminifizierten** Build (`hugo --gc --cleanDestinationDir`), weil der Minifier Anführungszeichen entfernt. Gezählt wird mit `grep -o … | wc -l`. Alle Befehle laufen im Projektverzeichnis.
>
> Reihenfolge je Task: zuerst unminifizierter Build und `grep`-Prüfungen, danach das Build-Gate: `hugo --gc --minify > build.log 2>&1; echo $?` (muss `0` ausgeben), danach `grep -ci warn build.log` (muss `0` liefern; `grep` endet dabei mit Exit-Code 1, das ist erwartet).

## Task [01-whatsapp-button-ueber-trainingszeiten]

Besucher sehen auf der Startseite direkt über der ersten Trainingszeiten-Tabelle einen grünen Button «Schreib uns auf WhatsApp», der WhatsApp mit der vorausgefüllten Nachricht an die Ansprechperson öffnet. Darunter stehen Name, anklickbare Telefonnummer und anklickbare E-Mail-Adresse. Die Kontaktdaten (Name, Telefonnummer anzeigen/international, E-Mail, Vorlagetext) stammen aus einer zentralen Datendatei.

### Implementation steps

- [x] Zentrale Datendatei für Kontaktdaten anlegen (Name, Rolle, Telefon zur Anzeige, Telefon international nur Ziffern, E-Mail, WhatsApp-Vorlagetext), Stil analog zur bestehenden Hallen-Datendatei.
- [x] Neues Partial für den Kontaktblock erstellen: WhatsApp-Button mit `wa.me`-Link (Text URL-kodiert, neuer Tab, `rel="noreferrer"`), darunter Zeile mit Name, `tel:`- und `mailto:`-Link. Fehlende Daten oder Felder lösen einen Build-Fehler aus (analog zum Hallen-Schlüssel-Check).
- [x] Partial einmalig vor den Trainingszeiten-Tabellen einbinden (nicht innerhalb der Tabellen-Schleife); Tabellen-Markup unverändert lassen.
- [x] Im projekteigenen CSS einen kommentierten Block für den Kontaktblock ergänzen: grüner Button über eine CSS-Variable, Mindesthöhe ca. 44 px, Umbruch auf schmalen Bildschirmen, passend zum Dark-Scheme.
- [ ] ~~Bauen und mit `hugo server` bei 375 px und 1280 px ansehen.~~ *(skipped: Hugo ist in der Umgebung nicht installiert; Browserprüfung daher nicht möglich.)*

### Acceptance criteria

- [ ] ~~`public/index.html` enthält genau einmal «Schreib uns auf WhatsApp» und einen Link `https://wa.me/41799431556?text=` mit korrekt kodiertem Text «Hallo, ich interessiere mich für ein Probetraining.» (Umlaut kodiert).~~ *(skipped: Hugo ist nicht installiert, daher wurde kein `public/`-Build erzeugt.)*
- [ ] ~~`public/index.html` enthält im Kontaktblock «Carsten Lex», `tel:+41799431556`, «079 943 15 56» und `mailto:info@pirates-basketball.ch`.~~ *(skipped: Hugo ist nicht installiert, daher wurde kein `public/`-Build erzeugt.)*
- [ ] ~~Im HTML steht der Kontaktblock vor der ersten Trainingszeiten-Tabelle (Position von «Schreib uns auf WhatsApp» kleiner als die der ersten `trainingszeiten-table`).~~ *(skipped: Hugo ist nicht installiert, daher wurde kein `public/`-Build erzeugt.)*
- [ ] ~~Das Ändern eines Werts in der zentralen Datendatei (z. B. der E-Mail) wirkt sich nach einem Neubau im Kontaktblock aus; ein entfernter Pflichtwert lässt den Build mit klarer Fehlermeldung fehlschlagen.~~ *(skipped: Hugo ist nicht installiert, daher konnte kein Neubau bzw. Fehlerfall ausgeführt werden.)*
- [ ] ~~Die Trainingszeiten-Tabellen sind unverändert: Der Vergleich der `<table>`-Inhalte vor und nach der Änderung ist identisch.~~ *(skipped: Hugo ist nicht installiert, daher konnte kein Vorher-/Nachher-Build verglichen werden.)*
- [ ] ~~Im Browser sind Button und Kontaktzeilen bei 375 px vollständig sichtbar, ohne seitliches Scrollen, und der Button öffnet WhatsApp mit der vorausgefüllten Nachricht.~~ *(skipped: Browserprüfung nicht verfügbar.)*

### Quality gates

- [ ] ~~`hugo --gc --minify > build.log 2>&1; echo $?` gibt 0 aus, und `grep -ci warn build.log` liefert 0.~~ *(skipped: Hugo ist in der Umgebung nicht installiert; `hugo` endet mit Exit-Code 127.)*
- [x] `git status --porcelain themes/` liefert keine Ausgabe.
- [x] `git diff --stat -- data/trainingszeiten.yaml data/hallen.yaml layouts/partials/extend-head.html` liefert keine Ausgabe.
- [x] `git diff -- assets/css | grep -E '^\+.*#[0-9a-fA-F]{3,6}'` zeigt Hex-Werte nur in der Definition der Button-Farbvariable.

## Task [02-kontaktseite-nutzt-zentrale-daten]

Die Kontaktseite bezieht Ansprechperson, Telefonnummer und E-Mail-Adresse aus derselben zentralen Datendatei wie der Button, sodass die Angaben nur an einer Stelle gepflegt werden. Inhalt und Darstellung der Kontaktseite bleiben sonst unverändert.

### Implementation steps

- [ ] Shortcode erstellen, der E-Mail-Zeile und Ansprechperson-Zeile (Name, Rolle, Mobilnummer als `tel:`-Link) aus der zentralen Datendatei ausgibt (Vorbild: bestehender `download`-Shortcode).
- [ ] In der Kontaktseite die fest eingetragene E-Mail- und Telefonzeile durch den Shortcode ersetzen; Vereinsadresse und Trainingshallen bleiben unverändert.
- [ ] Bauen und die Kontaktseite vor/nach der Änderung vergleichen.

### Acceptance criteria

- [ ] `public/kontakt/index.html` enthält weiterhin `mailto:info@pirates-basketball.ch`, `tel:+41799431556`, «079 943 15 56», «Carsten Lex, Präsident», «Tennisstrasse 12» und alle fünf Hallennamen.
- [ ] `grep -c 'info@pirates-basketball.ch\|41799431556\|079 943 15 56' content/kontakt.md` liefert 0.
- [ ] Nach Änderung der E-Mail-Adresse in der zentralen Datendatei und Neubau zeigen Startseite (Button-Block) und Kontaktseite beide die neue Adresse; danach wird der Wert zurückgesetzt.
- [ ] Der sichtbare Text der Kontaktseite (ohne Markup) ist identisch zu vorher.

### Quality gates

- [ ] ~~`hugo --gc --minify > build.log 2>&1; echo $?` gibt 0 aus, und `grep -ci warn build.log` liefert 0.~~ *(skipped: Hugo ist in der Umgebung nicht installiert; `hugo` endet mit Exit-Code 127.)*
- [x] `git status --porcelain themes/` liefert keine Ausgabe.
- [ ] `git diff --stat -- content/impressum.md content/datenschutz.md content/news/ data/` zeigt keine Änderungen ausser an der zentralen Kontaktdatei.
