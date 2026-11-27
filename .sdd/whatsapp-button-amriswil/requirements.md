## Problem Statement

Interessierte für die Amriswiler Teams (U12 und U14) sehen auf der Startseite die Tabelle «Amriswil – Trainingszeiten», müssen sich aber an die Ansprechperson in Arbon wenden. Die zuständige Person in Amriswil ist Manuel Nagel; für ihn gibt es keinen direkten Kontaktweg.

## Solution

Direkt über der Tabelle «Amriswil – Trainingszeiten» erscheint ein zusätzlicher grüner Button «Schreib Manuel auf WhatsApp». Ein Klick öffnet WhatsApp mit einem Chat an Manuel Nagel (+41 76 411 10 41) und der vorausgefüllten Nachricht «Hallo, ich interessiere mich für ein Probetraining in Amriswil.». Darunter stehen Name, Telefonnummer und E-Mail-Adresse (info@pirates-basketball.ch) als anklickbarer Text. Der bestehende Block über der Arbon-Tabelle (Carsten Lex) bleibt unverändert. Alle Kontaktdaten werden zentral gepflegt.

## User Stories

1. Als Interessent für Amriswil möchte ich direkt über der Amriswiler Trainingstabelle einen WhatsApp-Button sehen, damit ich die zuständige Person sofort erreiche.
2. Als Interessent möchte ich, dass der Button den Namen «Manuel» nennt, damit ich weiss, wer antwortet.
3. Als Interessent möchte ich, dass die Nachricht auf Amriswil Bezug nimmt, damit klar ist, für welchen Standort ich mich interessiere.
4. Als Interessent möchte ich die Nachricht vor dem Senden anpassen können.
5. Als Besucher am Handy möchte ich, dass sich die WhatsApp-App öffnet, und am Computer WhatsApp Web bzw. die Desktop-App.
6. Als Besucher ohne WhatsApp möchte ich unter dem Button Manuels Telefonnummer sehen und antippen können, damit ich anrufen kann.
7. Als Besucher möchte ich die E-Mail-Adresse des Vereins unter dem Button anklicken können.
8. Als Interessent für Arbon möchte ich, dass der bestehende Button über der Arbon-Tabelle unverändert bleibt und weiter zu Carsten Lex führt.
9. Als Besucher möchte ich nicht verwirrt werden: Jeder Button gehört klar zur Tabelle darunter.
10. Als Besucher am Handy möchte ich beide Blöcke gut lesbar und antippbar, ohne seitliches Scrollen.
11. Als Vereinsverantwortlicher möchte ich Name, Nummer, E-Mail und Vorlagetext je Standort an einer zentralen Stelle ändern können.
12. Als Vereinsverantwortlicher möchte ich, dass die Kontaktseite unverändert bleibt und Manuel dort nicht erscheint.
13. Als Vereinsverantwortlicher möchte ich, dass Inhalt und Darstellung der Tabellen unverändert bleiben.

## User Acceptance Tests

1. Given die Startseite, when ich zur Tabelle «Amriswil – Trainingszeiten» scrolle, then sehe ich direkt darüber einen grünen Button «Schreib Manuel auf WhatsApp».
2. Given dieser Button, when ich ihn anklicke, then öffnet sich WhatsApp in einem neuen Tab bzw. in der App mit einem Chat an +41 76 411 10 41 und der Nachricht «Hallo, ich interessiere mich für ein Probetraining in Amriswil.».
3. Given der Link des Buttons, when ich ihn prüfe, then lautet er auf die Nummer 41764111041 ohne Sonderzeichen und der Text ist korrekt kodiert (inkl. Umlaut).
4. Given der Bereich unter dem Button, when ich ihn lese, then steht dort «Manuel Nagel», «+41 76 411 10 41» und «info@pirates-basketball.ch».
5. Given die Telefonnummer am Handy, when ich darauf tippe, then startet ein Anruf an +41 76 411 10 41.
6. Given die E-Mail-Adresse, when ich darauf klicke, then öffnet sich ein neues E-Mail an info@pirates-basketball.ch.
7. Given die Startseite, when ich zur Arbon-Tabelle scrolle, then steht darüber weiterhin der Button «Schreib uns auf WhatsApp» mit Carsten Lex und seiner Nummer, mit der bisherigen Nachricht.
8. Given die Startseite, when ich sie vollständig durchsehe, then gibt es genau zwei WhatsApp-Buttons, je einen über einer Tabelle.
9. Given eine Handy-Ansicht (375 px), when ich beide Blöcke betrachte, then sind sie vollständig sichtbar, ohne seitliches Scrollen.
10. Given ich ändere Nummer, Name, E-Mail oder Vorlagetext des Amriswil-Eintrags zentral und baue neu, then zeigt der Amriswil-Block die neuen Werte und der Arbon-Block bleibt unverändert.
11. Given die Kontaktseite, when ich sie betrachte, then ist sie unverändert und enthält keinen Hinweis auf Manuel Nagel.
12. Given die Trainingszeiten-Tabellen, when ich sie mit vorher vergleiche, then sind Zeilen und Darstellung unverändert.

## Definition of Done

- Alle User Acceptance Tests sind bestanden.
- Die Seite baut ohne Fehler und ohne Warnungen.
- Beide Blöcke sind am Computer (1280 px) und am Handy (375 px) im Browser geprüft.
- Kontaktdaten beider Standorte sind nur an einer zentralen Stelle hinterlegt.
- Keine Regression beim bestehenden Arbon-Block, der Kontaktseite, den Tabellen und dem Wasserzeichen.
- Das Theme-Verzeichnis ist unverändert.

## Out of Scope

- Manuel Nagel auf der Kontaktseite oder im Impressum.
- Eigene E-Mail-Adresse für Manuel.
- Änderungen an Tabelleninhalten, Hallen oder Hallenadressen.
- Gruppen-/Kanal-Links, Kontaktformular, Klick-Tracking.
- Weitere Standort-Buttons für künftige Tabellen.

## Further Notes

- Die Telefonnummer von Manuel Nagel wird bewusst öffentlich gezeigt (Entscheidung des Vereins).
- Annahme: Der Block steht jeweils direkt über der Tabellenüberschrift (wie beim Arbon-Block), nicht zwischen Überschrift und Tabelle. Bei Bedarf anpassen.
- Das Arbon-Kontaktmodell (flache Datei) wird dafür auf mehrere Einträge erweitert; sichtbares Verhalten des Arbon-Blocks und der Kontaktseite bleibt gleich.
- Stand der Vorgängerfunktion `whatsapp-button-trainingszeiten`: Task 02 (Kontaktseite nutzt zentrale Daten) ist noch nicht abgeschlossen und im Arbeitsverzeichnis uncommittet; dieses Feature setzt darauf auf.

---

## Technical Annex
> Written against codebase as of: 2026-11-27 (commit e9e0850)

### Architectural Decisions

Feature-Slug: `whatsapp-button-amriswil`. Hugo/Blowfish, Theme nicht verändern.

**Datenmodell (`data/kontakt.yaml`)**
- Von flachen Feldern auf mehrere Einträge umstellen, z. B. Schlüssel `arbon` (Carsten Lex, Präsident, bisherige Werte, `button_text: "Schreib uns auf WhatsApp"`) und `amriswil` (Manuel Nagel, `telefon_anzeige: "076 411 10 41"` bzw. «+41 76 411 10 41» wie gewünscht angezeigt, `telefon_international: "41764111041"`, `email: info@pirates-basketball.ch`, `whatsapp_text: "Hallo, ich interessiere mich für ein Probetraining in Amriswil."`, `button_text: "Schreib Manuel auf WhatsApp"`).
- Zuordnung zur Tabelle: in `data/trainingszeiten.yaml` optionaler Schlüssel `kontakt: arbon` / `kontakt: amriswil` je Tabelle (neben `titel`/`id`).

**Partial**
- `layouts/partials/kontakt-whatsapp.html` bekommt den Eintrag als Parameter (Dict mit Schlüssel) statt `hugo.Data.kontakt` direkt zu lesen; `button_text` kommt aus den Daten. Fehlende Einträge/Pflichtfelder (inkl. `button_text`) → `errorf`.
- `layouts/partials/trainingszeiten.html`: Einbindung in der `range .tabellen`-Schleife über der `<section>`-Überschrift bzw. vor der Tabelle, bedingt über `with .kontakt`. Der bisherige einmalige Aufruf vor der Schleife entfällt (Arbon-Block wird über `kontakt: arbon` an der ersten Tabelle erzeugt, sichtbar identisch).

**Kontaktseite**
- Shortcode `layouts/shortcodes/kontakt.html` auf den Eintrag `arbon` umstellen (`hugo.Data.kontakt.arbon`); Ausgabe unverändert.

**CSS**
- `.kontakt-whatsapp` wird wiederverwendet; zusätzlicher Abstand zwischen zwei Blöcken prüfen. Keine neuen Hex-Werte.

**Nicht ändern**: `themes/`, `data/hallen.yaml`, Tabellenzeilen in `data/trainingszeiten.yaml`, `layouts/partials/extend-head.html`, `content/impressum.md`, `content/datenschutz.md`.

### Automated Testing Decisions

- Keine Testsuite; Verifikation über Hugo-Build und Prüfbefehle gegen `public/` (Vorbild `scripts/check-hero.sh`). **Voraussetzung:** Hugo ist lokal derzeit nicht installiert, der Build muss in einer Umgebung mit Hugo (gleiche Version wie `.github/workflows/hugo.yml`) laufen.
- Prüfungen am gebauten HTML:
  - `hugo --gc --minify` Exit 0, keine Warnungen.
  - `public/index.html` enthält genau zwei WhatsApp-Buttons: `https://wa.me/41799431556?text=…` und `https://wa.me/41764111041?text=Hallo%2C+ich+interessiere+mich+f%C3%BCr+ein+Probetraining+in+Amriswil.` (gleichwertig kodiert).
  - Position: Amriswil-Button liegt vor «Amriswil – Trainingszeiten» bzw. vor der zweiten `trainingszeiten-table`, Arbon-Button vor der ersten.
  - `tel:+41764111041`, `mailto:info@pirates-basketball.ch`, «Manuel Nagel» vorhanden; `public/kontakt/index.html` enthält «Manuel» nicht.
  - Der Inhalt der `<table>`-Elemente ist vor/nach identisch.
  - `git status --porcelain themes/` ohne Ausgabe.
- Manuelle Sichtprüfung bei 375 px und 1280 px.
