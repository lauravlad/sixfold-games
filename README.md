# Tile Games

Browser games: a daily memory game and two puzzles that mix sudoku and mahjong. They are plain HTML files with no build step, so they run on any phone or computer.

- **Memory Lane** (`memory-lane.html`): a gentle memory game made for older players. Each day of the year has its own challenge of about 15 minutes: three outings (morning, midday and afternoon), then evening questions about the whole day. The outings are a market stall, a seaside walk, a Chicago L ride on the Red, Blue and Brown Lines, a walk in the park, a day at the zoo, baking day and packing for a trip. In each round you remember a short list, answer a quick sum, then pick what you remember. List lengths adjust to the player. It uses large text, has no timers, can read lists aloud, and saves progress so you can stop and carry on later. The old `market-day.html` link redirects here.
- **Sixfold** (`sixfold.html`): an endless game. Place numbered, suited tiles on a 6×6 grid without repeating a number in any row, column or 2×3 box. A full group clears, and clearing a group in one suit scores a flush. The Daily wall mode gives every player the same tiles each day.
- **Tile Pile Sudoku** (`tile-pile-sudoku.html`): fill a 6×6 sudoku using tiles dug out of a stacked pile. You can only take a tile when nothing covers it and its left or right side is open.

## Play

Open `index.html` in a browser, or serve the folder with GitHub Pages.

## iPhone app

`ios/` holds Memory Lane as an iPhone and iPad app. It plays offline, sends an optional daily reminder, and uses gentle haptics. Run `ios/sync-web.sh` to copy the latest pages in, then open `ios/MemoryLane.xcodeproj` in Xcode.

## Checks

Run `tools/check.sh` before pushing. It catches script errors that would leave a page blank.
