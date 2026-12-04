# Tile Games / Memory Lane

Browser games published with GitHub Pages at https://lauravlad.github.io/sixfold-games/ (public repo
lauravlad/sixfold-games, served from `main` /). Each game is one self-contained HTML file with no build step.

- `memory-lane.html`: the main project. A daily memory game for older players (about 15 minutes a day).
- `sixfold.html`: an endless sudoku-and-mahjong tile game, offered in Memory Lane as a relaxing extra after the day's challenge.
- `tile-pile-sudoku.html`: a sudoku you fill from a stacked pile of tiles.
- `index.html`: the menu. `market-day.html` redirects to Memory Lane (its old name).
- `ios/`: the Memory Lane iPhone app (SwiftUI + WKWebView). The game pages ship inside the app so it plays offline.
- `drafts/`: unpublished experiments (an arcade game, Ring Runner).

## Before every push

Run `tools/check.sh`. It syntax-checks each page and runs its script once in a fake browser. This catches
load-time errors that leave a blank page, which has happened before.

## iPhone app

- Run `ios/sync-web.sh` after changing `memory-lane.html` or `sixfold.html`. The app has its own copies in `ios/MemoryLane/Web/`.
- Open `ios/MemoryLane.xcodeproj` in Xcode. Bundle id `com.lauravlad.memorylane`. Set the signing team in Xcode before running on a phone or uploading.
- Inside the app the page talks to Swift through `window.webkit.messageHandlers.lane`, with messages `{type:'haptic', kind}` and `{type:'reminder', hour, doneToday}`.
  - The page shows the Daily reminder card only when that bridge exists, so the website is unchanged.
  - Reminders are rebuilt for the next 14 days every time the home screen shows. A finished day gets no reminder.
- The icon is drawn by `ios/tools/make-icon.swift`. Run `swift ios/tools/make-icon.swift <out.png>`.

## Design rules for Memory Lane (older audience)

- Text is 16px at the smallest, and body text is 20px. Use Atkinson Hyperlegible, no italics, no all-capitals, and no pale grey text.
- Contrast: text at least 4.5:1, aiming for 7:1. Tile and card borders at least 3:1. Avoid blue and yellow as the main cue.
- Buttons are at least 56–64px tall. No timers. One main action per screen. Plain, friendly wording.
- Difficulty is called "Level 1" to "Level 5", never Easy or Hard.
- Art: original pictures in an artist's style (Miró, Chagall, Kandinsky, Varo, Carrington, Tanning, Sage). Never copies of real paintings, and softened so the style isn't too obvious.
- The Chicago L outing uses real Red, Blue and Brown Line stations in route order, with landmark drawings. The Brown Line Loop order was written from memory and should be checked against a CTA map.
- Don't claim medical benefits. The game says it's "a friendly daily exercise, not a medical test".
- Check every change on a 320px-wide screen for overlapping or overflowing text.
