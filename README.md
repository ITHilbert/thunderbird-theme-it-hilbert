# Thunderbird-Theme IT-Hilbert

Zwei Themes nach dem Corporate Design der IT-Hilbert GmbH.

| Datei | Variante |
|---|---|
| `it-hilbert-hell-1.0.2.xpi` | Hell: Titelleiste Navy `#073259`, Werkzeugleiste Weiß, Ordnerbereich Eisblau `#e8f4fc`, Icons Hilbert-Blau `#0062a1` |
| `it-hilbert-dunkel-1.0.1.xpi` | Dunkel: Flächen Navy `#073259` / `#04213b`, Schrift Weiß, Icons Hellblau `#bbe2f4`, Akzente Cyan `#2ba8db` |

Rechts in der Titelleiste liegt dezent das Punktraster der Bildmarke (`images/punktraster.svg`). In der Add-on-Verwaltung erscheint die Bildmarke als Symbol.

## Installieren

1. Die `.xpi`-Datei unter [Releases](https://github.com/ITHilbert/thunderbird-theme-it-hilbert/releases) herunterladen.
2. Thunderbird öffnen, **Extras → Add-ons und Themes** (Strg+Umschalt+A).
3. Zahnrad-Symbol → **Add-on aus Datei installieren …**
4. Die gewünschte `.xpi`-Datei wählen und bestätigen.
5. Unter **Themes** zwischen „IT-Hilbert“ und „IT-Hilbert Dunkel“ wechseln.

## Ändern und neu bauen

Farben stehen in `src-hell/manifest.json` und `src-dunkel/manifest.json`. Nach einer Änderung die Version erhöhen und bauen:

```powershell
.\build.ps1
```

## Warum `experiment.css`?

Thunderbird (geprüft mit 153) schaltet bei einer dunklen Titelleiste den ganzen Fensterinhalt auf das dunkle Farbschema. Die Angabe `color_scheme: light` im Manifest ändert daran nichts. Ohne Gegenmaßnahme wäre die Nachrichtenliste beim hellen Theme dunkelgrau, und die Ordnernamen wären kaum lesbar.

`experiment.css` (über `theme_experiment` im Manifest eingebunden) setzt deshalb:

- **hell:** Inhalt zurück auf das helle Schema; Titelleiste, Reiterleiste und die Leiste links bleiben Navy. Nachrichtenkopf, Anhangleiste, Schnellfilter und Verfassen-Fenster bekommen dunkle Schrift (Thunderbird nimmt dort sonst die weiße Schrift der Titelleiste).
- **dunkel:** Nachrichtenliste und Leiste links in Navy `#04213b` statt Schwarz/Grau.

Thunderbird verlangt für `theme_experiment` keine Signatur.

**Nach einem Update des Themes Thunderbird neu starten.** Thunderbird hält `experiment.css` im Cache. Ohne Neustart greifen Änderungen daran nicht.
