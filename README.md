# Darts Wars

Private Dart-Scoring-App mit Bots, Trainingsspielen, Statistik und Kamera-Erkennung (Testfunktion).

- `app.html`: Quelle der App. Daraus wird auch die Version auf claude.ai veröffentlicht.
- `build.py`: baut daraus `index.html` für GitHub Pages und aktualisiert die Version in `sw.js`.
- `manifest.webmanifest`, `sw.js`, `icon-*.png`: machen die App installierbar und offline nutzbar.

- `Darts Wars starten.cmd`: startet die App am PC in einem eigenen Fenster (braucht Python und Edge).

## Drei USB-Kameras am PC

1. Autodarts Desktop schließen (immer nur ein Programm kann die Kameras benutzen) und in Windows den Kamerazugriff erlauben.
2. Spiel starten, Kamera-Symbol antippen, dann je Kamera bei leerer Scheibe vier Drähte am äußeren Doppelring antippen: 20/1, 6/10, 3/19, 11/14.
3. Werfen. Nach dem Ziehen der Darts geht es automatisch weiter. Falsches Feld: Rückgängig und auf der Scheibe antippen.

Nach einer Änderung an `app.html`:

```
python build.py
git add -A
git commit -m "Update"
git push
```

Alle Spieldaten (Statistik, Einmessung der Kamera) bleiben nur auf dem jeweiligen Gerät im Browser gespeichert.
