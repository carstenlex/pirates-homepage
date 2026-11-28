#!/usr/bin/env bash
# Build-Pruefung fuer das Sponsoren-Banner im Footer.
# Baut bewusst OHNE --minify (der Minifier entfernt Anfuehrungszeichen) in ein temporaeres Verzeichnis
# ausserhalb des Projekts und prueft das gebaute HTML aller Seiten.
set -u
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT" || exit 1
OUT="$(mktemp -d)"
trap 'rm -rf "$OUT"' EXIT
FAIL=0
BASE="/pirates-homepage/"
LINKS="https://www.raiffeisen.ch https://www.jugendundsport.ch https://www.coolandclean.ch https://www.sportarbon.ch"

if ! log="$(hugo --gc --destination "$OUT" 2>&1)"; then
  echo "FEHLER Build fehlgeschlagen:"; echo "$log"; exit 1
fi
if echo "$log" | grep -q WARN; then echo "FEHLER Build-Warnungen:"; echo "$log" | grep WARN; exit 1; fi

check_page() { # name datei
  local name="$1" f="$OUT/$2" errs="" url a n imgs src lastmenu first
  if [ ! -f "$f" ]; then echo "FEHLER $name: Datei $2 fehlt"; FAIL=1; return; fi
  for url in $LINKS; do
    a=$(grep -oE "<a [^>]*href=\"?$url\"?[^>]*>" "$f")
    n=$(printf '%s' "$a" | grep -c .)
    if [ "$n" -ne 1 ]; then errs="$errs Link $url ${n}x (erwartet 1);"; continue; fi
    echo "$a" | grep -q 'target="\?_blank' || errs="$errs $url ohne target=_blank;"
    echo "$a" | grep -q 'rel="noopener noreferrer"' || errs="$errs $url ohne rel=noopener noreferrer;"
  done
  imgs=$(grep -oE '<img [^>]*class="?sponsoren-logo[^>]*>' "$f")
  n=$(printf '%s' "$imgs" | grep -c .)
  [ "$n" -eq 4 ] || errs="$errs Logos=$n (erwartet 4);"
  while IFS= read -r img; do
    [ -n "$img" ] || continue
    echo "$img" | grep -qE 'alt="[^"]+"' || errs="$errs Logo ohne alt;"
    src=$(echo "$img" | sed -E 's/.*src="?([^" >]+).*/\1/')
    case "$src" in "$BASE"*) ;; *) errs="$errs Logo-URL $src ohne $BASE;"; continue;; esac
    [ -f "$OUT/${src#$BASE}" ] || errs="$errs Logo-Datei $src fehlt;"
  done <<< "$imgs"
  lastmenu=$(grep -nE "href=\"?${BASE}(impressum|datenschutz)/" "$f" | tail -1 | cut -d: -f1)
  first=$(grep -n 'class="\?sponsoren-link' "$f" | head -1 | cut -d: -f1)
  if [ -z "$lastmenu" ] || [ -z "$first" ]; then errs="$errs Footer-Links oder Banner fehlen;"
  elif [ "$first" -le "$lastmenu" ]; then errs="$errs Banner steht vor den Footer-Links;"; fi
  if [ -z "$errs" ]; then echo "OK    $name"; else echo "FEHLER $name:$errs"; FAIL=1; fi
}

check_page "Start" index.html
check_page "Ueber uns" about/index.html
check_page "Kontakt" kontakt/index.html
check_page "Impressum" impressum/index.html
check_page "Datenschutz" datenschutz/index.html
exit $FAIL
