## Problem Statement

Der Verein hat einen Hauptsponsor (Raiffeisen) und möchte zusätzlich die Partner Jugend und Sport (J+S), Cool and Clean sowie IG Sport Arbon verlinken. Auf der neuen Webseite erscheint bisher keiner davon. Der Hauptsponsor erhält keine sichtbare Gegenleistung, und Interessierte finden die Partner nicht über die Vereinsseite.

## Solution

Auf jeder Seite der Webseite erscheint im Footer ein Sponsoren-Banner. Raiffeisen wird als Hauptsponsor mit grossem Logo prominent dargestellt. Daneben stehen in kleinerer, einheitlicher Grösse die Logos der Partner Jugend und Sport, Cool and Clean und IG Sport Arbon. Alle Logos sind anklickbar und führen auf die jeweilige Webseite (Öffnen in neuem Tab). Die Logos stammen von der bisherigen Vereinsseite pirates-basketball.ch. Sponsoren, Logos und Links werden zentral gepflegt, sodass spätere Ergänzungen ohne Eingriff in das Seitenlayout möglich sind.

## User Stories

1. Als Hauptsponsor möchte ich mit meinem Logo auf jeder Seite im Footer sichtbar sein, damit meine Unterstützung des Vereins wahrgenommen wird.
2. Als Hauptsponsor möchte ich prominenter als andere Partner dargestellt werden, damit mein Status als Hauptsponsor erkennbar ist.
3. Als Besucher möchte ich auf das Raiffeisen-Logo klicken können, damit ich zur Webseite des Hauptsponsors gelange.
4. Als Besucher möchte ich die Logos von Jugend und Sport, Cool and Clean und IG Sport Arbon sehen, damit ich weiss, mit wem der Verein zusammenarbeitet.
5. Als Besucher möchte ich jedes Partner-Logo anklicken können, damit ich weiterführende Informationen erhalte.
6. Als Besucher möchte ich, dass externe Links in einem neuen Tab öffnen, damit ich die Vereinsseite nicht verlasse.
7. Als Besucher am Handy möchte ich, dass das Banner gut lesbar ist und nicht seitlich scrollt, damit ich die Logos antippen kann.
8. Als Besucher möchte ich das Banner auf allen Seiten (Startseite, Über uns, Kontakt, Impressum, Datenschutz) finden, damit die Sponsoren überall präsent sind.
9. Als Besucher mit Screenreader möchte ich, dass jedes Logo einen sprechenden Alternativtext hat, damit ich die Sponsoren erkenne.
10. Als Besucher möchte ich, dass die Logos im dunklen Erscheinungsbild der Seite gut erkennbar sind (kein weisses Logo auf weissem Grund, keine harten Kästen).
11. Als Besucher möchte ich, dass die Logos scharf dargestellt werden, auch auf hochauflösenden Bildschirmen.
12. Als Besucher möchte ich, dass das Banner die Ladezeit der Seite nicht spürbar verlängert.
13. Als Vereinsverantwortlicher möchte ich Sponsoren, Logos und Links an einer zentralen Stelle pflegen, damit ich keine Layout-Dateien anfassen muss.
14. Als Vereinsverantwortlicher möchte ich später weitere Sponsoren oder Partner ergänzen können, ohne das Layout zu ändern.
15. Als Vereinsverantwortlicher möchte ich, dass bestehende Footer-Links (Impressum, Datenschutz) unverändert funktionieren.
16. Als Vereinsverantwortlicher möchte ich, dass beim Bauen der Seite ein fehlendes Logo als Fehler gemeldet wird, damit kein kaputtes Banner veröffentlicht wird.

## User Acceptance Tests

1. Given die Startseite, when ich zum Seitenende scrolle, then sehe ich im Footer ein Sponsoren-Banner mit den Logos von Raiffeisen, Jugend und Sport, Cool and Clean und IG Sport Arbon.
2. Given das Banner, when ich die Logos vergleiche, then ist das Raiffeisen-Logo deutlich grösser bzw. hervorgehoben gegenüber den drei Partner-Logos, und die Partner-Logos sind untereinander gleich gross.
3. Given das Raiffeisen-Logo, when ich es anklicke, then öffnet sich die Webseite von Raiffeisen in einem neuen Tab.
4. Given jedes Partner-Logo (Jugend und Sport, Cool and Clean, IG Sport Arbon), when ich es anklicke, then öffnet sich die jeweilige Webseite (jugendundsport.ch, coolandclean.ch, sportarbon.ch) in einem neuen Tab.
5. Given die Seiten Über uns, Kontakt, Impressum und Datenschutz, when ich jeweils zum Seitenende scrolle, then erscheint dasselbe Sponsoren-Banner.
6. Given ein Smartphone-Bildschirm (ca. 375 px Breite), when ich das Banner ansehe, then sind alle Logos vollständig sichtbar (die Partner-Logos dürfen auf mehrere Zeilen umbrechen), es gibt kein seitliches Scrollen, und die Logos lassen sich antippen.
7. Given das dunkle Erscheinungsbild, when ich das Banner ansehe, then sind alle Logos klar erkennbar.
8. Given einen Screenreader, when das Banner vorgelesen wird, then werden die Namen «Raiffeisen», «Jugend und Sport», «Cool and Clean» und «IG Sport Arbon» genannt.
9. Given die Footer-Links Impressum und Datenschutz, when ich sie anklicke, then funktionieren sie wie bisher.
10. Given ein neuer Sponsor wird zentral ergänzt (Name, Logo, Link), when die Seite neu gebaut wird, then erscheint er im Banner ohne weitere Änderung.
11. Given ein in der zentralen Pflege genanntes Logo fehlt, when die Seite gebaut wird, then bricht der Bau mit einer verständlichen Fehlermeldung ab.

## Definition of Done

- Alle User Acceptance Tests sind bestanden.
- Das Banner erscheint auf allen Seiten und ist am Handy und am Computer korrekt dargestellt.
- Raiffeisen ist erkennbar als Hauptsponsor hervorgehoben.
- Alle vier Links führen auf die korrekten Zielseiten und öffnen in neuem Tab.
- Die Logos werden mit Zustimmung bzw. im Rahmen der bisherigen Verwendung auf pirates-basketball.ch eingesetzt.
- Die Seite baut ohne Fehler und Warnungen.
- Kein Rückschritt bei bestehenden Footer-Elementen und Seiten.
- README ist ergänzt, falls die Pflege der Sponsoren dokumentiert werden soll.

## Out of Scope

- Eigene Unterseite «Sponsoren» mit Beschreibungstexten oder Sponsoring-Paketen.
- Sponsoren auf der Startseite ausserhalb des Footers (z. B. Hero oder Spielplan).
- Rotierende bzw. animierte Logos.
- Statistiken zu Klicks auf Sponsoren.
- Weitere Sponsoren und Partner, die heute nicht genannt wurden.
- Mehrsprachigkeit des Banners.

## Further Notes

- **Geklärt: Ziel-URLs.** Raiffeisen `https://www.raiffeisen.ch`, J+S `https://www.jugendundsport.ch`, Cool and Clean `https://www.coolandclean.ch`, IG Sport Arbon `https://www.sportarbon.ch`. HTTPS wurde geprüft: beide Seiten antworten mit Status 200.
- **Geklärt: Name.** «Sportregion Avon» entfällt. Das Logo heisst schlicht «Jugend und Sport» und verlinkt auf die nationale Seite.
- **Geklärt: Logo-Dateien.** Liegen unter `assets/img/sponsoren/`: `raiffeisenlogorgb.png`, `jugendundsportwhite.png`, `cool-clean.png`, `ig-sport-arbon-logo.jpeg`.
- **Geklärt: Darstellung.** Die Logos haben dunkle Schrift (J+S, IG Sport Arbon) bzw. rote Schrift (Raiffeisen) und teils weissen Hintergrund (IG Sport Arbon als JPEG, nicht transparent). Im dunklen Erscheinungsbild erhält deshalb jedes Logo eine helle Kachel. Die Logos sind sehr breit (Seitenverhältnis ca. 4:1 bis 6:1), daher Begrenzung über die Breite, nicht nur die Höhe.
- Der Skill `sdd-clarify` stand nicht zur Verfügung. Die Klärung erfolgte im Gespräch.

---

## Technical Annex
> Written against codebase as of: 2026-11-28 (commit 8056f5f)

### Architectural Decisions

- **Einhängepunkt:** Das Blowfish-Theme ruft in `themes/blowfish/layouts/partials/footer.html` am Ende `partials/extend-footer.html` auf, sofern vorhanden. Neu wird `layouts/partials/extend-footer.html` im Projekt angelegt (Theme bleibt unverändert). Es bindet das Sponsoren-Partial ein.
- **Hinweis:** Der Theme-Aufruf nutzt `partialCached` ohne Variante. Das ist hier unkritisch, solange das Banner seitenunabhängig ist.
- **Neues Partial:** `layouts/partials/sponsoren.html`, nach dem Muster von `layouts/partials/beitraege.html` (liest `hugo.Data`, löst Logos über `resources.Get` auf, bricht mit `errorf` ab, wenn ein Logo fehlt).
- **Zentrale Daten:** `data/sponsoren.yaml`. Vorschlag für das Schema:
  ```yaml
  hauptsponsor:
    name: Raiffeisen
    url: https://www.raiffeisen.ch
    logo: img/sponsoren/raiffeisenlogorgb.png
  partner:
    - name: Jugend und Sport
      url: https://www.jugendundsport.ch
      logo: img/sponsoren/jugendundsportwhite.png
    - name: Cool and Clean
      url: https://www.coolandclean.ch
      logo: img/sponsoren/cool-clean.png
    - name: IG Sport Arbon
      url: https://www.sportarbon.ch
      logo: img/sponsoren/ig-sport-arbon-logo.jpeg
  ```
- **Logos:** Ablage unter `assets/img/sponsoren/` (analog zu `assets/img/kulturlegi.png`), Pfade im YAML relativ zu `assets/`. Über `RelPermalink` stimmt der `baseURL`-Unterpfad (`/pirates-homepage/`) automatisch (vgl. Commit «PDF-Links beruecksichtigen baseURL-Unterpfad»).
- **Links:** `target="_blank"` mit `rel="noopener noreferrer"`. Der Alternativtext kommt aus `name`.
- **Styling:** Neue Klassen in `assets/css/custom.css` (Präfix `sponsoren-`), Flex-Layout. Hauptsponsor mit grösserer Maximalhöhe, Partner mit einheitlicher Höhe, mobil umbrechend ohne Overflow. Farben über die vorhandenen Variablen des Schemas `pirates` (`assets/css/schemes`).
- **Dark Mode:** Standarderscheinung ist dunkel (`defaultAppearance = "dark"`). Jedes Logo liegt auf einer hellen Kachel (abgerundeter weisser Hintergrund mit Innenabstand), weil mindestens das JPEG einen weissen Hintergrund hat.
- **Position im Footer:** Das Theme bindet `extend-footer.html` nach dem Footer-Menü (Impressum/Datenschutz) ein. Das Banner steht daher unterhalb davon, ohne Theme-Override. Ein Platz oberhalb des Menüs bräuchte ein eigenes `layouts/partials/footer.html` und ist nicht vorgesehen.

### Automated Testing Decisions

- Ein guter Test prüft nur das beobachtbare Ergebnis (gebautes HTML), nicht die Template-Interna.
- Im Projekt existiert keine Testinfrastruktur für Templates. Vorbild ist die Build-Prüfung aus Commit 701ce32 (siehe `scripts/`).
- Vorschlag: Build-Prüfung (Integrationstest) per Skript in `scripts/`, die nach `hugo` im Ordner `public/` prüft:
  - Auf `index.html`, `about/index.html`, `kontakt/index.html`, `impressum/index.html`, `datenschutz/index.html` kommen alle vier Sponsor-Links vor.
  - Alle Links tragen `target="_blank"` und `rel="noopener noreferrer"`.
  - Jedes `<img>` im Banner hat ein nicht leeres `alt`.
  - Logo-URLs beginnen mit dem `baseURL`-Pfad und die Dateien existieren in `public/`.
- Ein fehlendes Logo wird bereits vom `errorf` im Partial beim Build erkannt (UAT 11).
- Visuelle Prüfung (Mobil 375 px, Dark Mode, Hauptsponsor grösser) erfolgt manuell über `hugo server`.
