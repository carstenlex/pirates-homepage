## Problem Statement

Interessierte, die ein Probetraining machen möchten, sehen auf der Startseite die Trainingszeiten, finden aber keinen schnellen Weg, den Verein direkt zu erreichen. Telefonnummer und E-Mail-Adresse stehen nur auf der Kontaktseite. Zudem sind diese Kontaktdaten dort fest im Text hinterlegt und müssten bei einer Änderung an mehreren Stellen angepasst werden.

## Solution

Direkt über der Tabelle mit den Trainingszeiten erscheint ein grüner Button «Schreib uns auf WhatsApp». Ein Klick öffnet WhatsApp mit einem Chat an die Ansprechperson und der vorausgefüllten Nachricht «Hallo, ich interessiere mich für ein Probetraining.». Unter dem Button stehen Name, Telefonnummer und E-Mail-Adresse als anklickbarer Text. Telefonnummer, E-Mail-Adresse und Vorlagetext werden an einer zentralen Stelle gepflegt und sowohl vom Button als auch von der Kontaktseite verwendet.

## User Stories

1. Als Interessent möchte ich direkt über den Trainingszeiten einen WhatsApp-Button sehen, damit ich sofort nach einem Probetraining fragen kann.
2. Als Interessent möchte ich, dass der Button klar beschriftet ist («Schreib uns auf WhatsApp»), damit ich weiss, was passiert.
3. Als Interessent möchte ich, dass WhatsApp mit einer vorausgefüllten Nachricht öffnet, damit ich nicht selbst tippen muss.
4. Als Interessent möchte ich die Nachricht vor dem Senden anpassen können, damit ich eigene Fragen stellen kann.
5. Als Besucher am Handy möchte ich, dass sich die WhatsApp-App öffnet, damit ich bequem schreiben kann.
6. Als Besucher am Computer möchte ich, dass WhatsApp Web bzw. die Desktop-App öffnet, damit ich auch dort Kontakt aufnehmen kann.
7. Als Besucher ohne WhatsApp möchte ich unter dem Button die Telefonnummer sehen, damit ich anrufen kann.
8. Als Besucher möchte ich unter dem Button die E-Mail-Adresse sehen und anklicken können, damit ich auch per E-Mail schreiben kann.
9. Als Besucher möchte ich sehen, wer die Ansprechperson ist, damit ich weiss, an wen ich mich wende.
10. Als Besucher am Handy möchte ich die Telefonnummer antippen können, damit direkt ein Anruf startet.
11. Als Besucher am Handy möchte ich, dass Button und Kontaktzeilen gut lesbar und gut antippbar sind, ohne seitliches Scrollen.
12. Als Vereinsverantwortlicher möchte ich Telefonnummer, E-Mail und Vorlagetext an einer einzigen Stelle ändern können, damit alle Seiten konsistent bleiben.
13. Als Vereinsverantwortlicher möchte ich, dass die Kontaktseite dieselben Daten verwendet wie der Button, damit keine widersprüchlichen Angaben erscheinen.
14. Als Vereinsverantwortlicher möchte ich, dass die Trainingszeiten-Tabellen selbst unverändert bleiben, damit nichts Bestehendes bricht.
15. Als Vereinsverantwortlicher möchte ich, dass das Erscheinungsbild (Farben, Wasserzeichen) erhalten bleibt, damit die Seite einheitlich wirkt.

## User Acceptance Tests

1. Given die Startseite, when ich zu den Trainingszeiten scrolle, then sehe ich direkt über der ersten Tabelle einen grünen Button «Schreib uns auf WhatsApp».
2. Given der Button, when ich ihn anklicke, then öffnet sich WhatsApp in einem neuen Tab bzw. in der App mit einem Chat an 079 943 15 56 und der vorausgefüllten Nachricht «Hallo, ich interessiere mich für ein Probetraining.».
3. Given der Button, when ich seine Adresse prüfe, then lautet sie auf die internationale Nummer +41 79 943 15 56 ohne Sonderzeichen und mit korrekt kodiertem Nachrichtentext (inkl. Umlaut).
4. Given der Bereich unter dem Button, when ich ihn lese, then steht dort «Carsten Lex», die Nummer 079 943 15 56 und die Adresse info@pirates-basketball.ch.
5. Given die Telefonnummer am Handy, when ich darauf tippe, then startet ein Anruf an +41 79 943 15 56.
6. Given die E-Mail-Adresse, when ich darauf klicke, then öffnet sich ein neues E-Mail an info@pirates-basketball.ch.
7. Given eine Handy-Ansicht (375 px), when ich die Startseite betrachte, then sind Button und Kontaktzeilen vollständig sichtbar, ohne seitliches Scrollen.
8. Given ich ändere Telefonnummer oder E-Mail an der zentralen Stelle, when die Seite neu gebaut wird, then zeigen Button, Textzeilen und Kontaktseite die neuen Werte.
9. Given die Kontaktseite, when ich sie betrachte, then zeigt sie weiterhin Vereinsadresse, E-Mail, Ansprechperson mit Telefonnummer und die Trainingshallen, mit denselben Werten wie bisher.
10. Given die Trainingszeiten-Tabellen, when ich sie mit vorher vergleiche, then sind Inhalt und Darstellung unverändert.

## Definition of Done

- Alle User Acceptance Tests sind bestanden.
- Die Seite baut ohne Fehler und ohne Warnungen.
- Button und Kontaktzeilen sind am Computer (1280 px) und am Handy (375 px) im Browser geprüft.
- Telefonnummer, E-Mail und Vorlagetext sind nur an einer Stelle hinterlegt.
- Keine Regression bei Trainingszeiten, Kontaktseite, Wasserzeichen und übrigen Seiten.
- Das Theme-Verzeichnis ist unverändert.

## Out of Scope

- Ein schwebender Button auf allen Seiten oder im Header.
- Ein WhatsApp-Gruppen- oder Kanal-Link.
- Ein Kontaktformular.
- Tracking oder Statistik der Klicks.
- Änderungen an Adressen, Hallen oder Inhalten der Trainingszeiten.
- Eine zusätzliche separate E-Mail-Schaltfläche.

## Further Notes

- Das Grün des Buttons soll sich am WhatsApp-Grün orientieren; die genaue Farbe wird in der Sichtprüfung bestätigt.
- Die Telefonnummer wird bewusst öffentlich gezeigt (bereits auf der Kontaktseite).
- Offen: Soll der Bereich auch in der Handy-Ansicht über jeder Tabelle stehen oder nur einmal über der ersten? Annahme: einmal, über der ersten Tabelle.

---

## Technical Annex
> Written against codebase as of: 2026-11-27 (commit b955d69)

### Architectural Decisions

Feature-Slug: `whatsapp-button-trainingszeiten`. Hugo-Seite mit Blowfish-Theme (nicht verändern).

**Zentrale Daten**
- Neue Datei `data/kontakt.yaml` mit: `name` (Carsten Lex), `rolle` (Präsident), `telefon_anzeige` (079 943 15 56), `telefon_international` (41799431556, nur Ziffern), `email` (info@pirates-basketball.ch), `whatsapp_text` (Hallo, ich interessiere mich für ein Probetraining.). Vorbild: bestehende `data/hallen.yaml`.

**Partial**
- Neues Partial `layouts/partials/kontakt-whatsapp.html`: gibt einen Container mit Button `<a href="https://wa.me/{{ telefon_international }}?text={{ whatsapp_text | urlquery }}" target="_blank" rel="noreferrer">Schreib uns auf WhatsApp</a>` aus, darunter eine Zeile mit Name, `tel:+{{ … }}`-Link und `mailto:`-Link. `errorf`, falls `hugo.Data.kontakt` oder ein Feld fehlt (analog zum Hallen-Schlüssel-Check in `trainingszeiten.html`).
- Einbindung in `layouts/partials/trainingszeiten.html` vor dem ersten `range .tabellen` (innerhalb von `<div class="trainingszeiten …">`), nicht innerhalb der Schleife, damit der Block nur einmal erscheint. Die Tabellen-Markup bleibt unverändert.

**Kontaktseite**
- `content/kontakt.md` bezieht Telefon und E-Mail aus `data/kontakt.yaml`. Markdown kann Daten nicht direkt lesen; dafür ein Shortcode `layouts/shortcodes/kontakt.html` (Parameter `feld` bzw. Ausgabe der Ansprechperson-/E-Mail-Zeilen), Vorbild: `layouts/shortcodes/download.html`. Der Text der Seite bleibt sonst identisch.

**Styling**
- In `assets/css/custom.css` kommentierter Block für `.kontakt-whatsapp` (Button, Zeilen). Button-Farbe als CSS-Variable (z. B. `--whatsapp-green`) definiert; Hex-Wert nur dort. Mindesthöhe ca. 44 px für Antippbarkeit, `display:inline-flex`, Umbruch der Kontaktzeile auf schmalen Bildschirmen, kein horizontales Scrollen. Schriftfarben/Hintergründe passend zum bestehenden Dark-Scheme (`assets/css/schemes/pirates.css`).

**Nicht ändern**: `themes/`, Datenstruktur `data/trainingszeiten.yaml` und `data/hallen.yaml`, Wasserzeichen in `layouts/partials/extend-head.html`.

### Automated Testing Decisions

- Keine automatisierte Testsuite im Projekt; Verifikation über den Hugo-Build und Prüfbefehle gegen `public/` (Vorbild: `scripts/check-hero.sh`, `scripts/check-ueber-uns.sh`). Optional ein `scripts/check-whatsapp.sh`.
- Gute Prüfungen testen nur sichtbares Verhalten im gebauten HTML:
  - `hugo --gc --minify` endet mit Exit-Code 0 ohne Warnungen.
  - `public/index.html` enthält `https://wa.me/41799431556?text=Hallo%2C+ich+interessiere+mich+f%C3%BCr+ein+Probetraining.` (bzw. gleichwertig kodiert), `tel:+41799431556` und `mailto:info@pirates-basketball.ch`.
  - Der Button steht im HTML vor der ersten Tabelle und kommt genau einmal vor.
  - `public/kontakt/index.html` enthält weiterhin `tel:+41799431556` und `mailto:info@pirates-basketball.ch`.
  - Telefonnummer und E-Mail kommen im Quellcode ausserhalb von `data/kontakt.yaml` (und `content/impressum.md`/`datenschutz.md`, sofern vorhanden) nicht mehr hart kodiert vor.
  - `git status --porcelain themes/` ohne Ausgabe.
- Manuelle Sichtprüfung bei 375 px und 1280 px (Lesbarkeit, Zeilenumbruch, Farbe).
