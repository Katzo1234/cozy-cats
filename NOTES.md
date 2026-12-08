# Untitled Cat Game: project notes

A cozy pixel-cat toy that runs in the browser. Everything is in one file, `cozy-cats.html` (HTML, CSS and JavaScript). There is no build step and no dependencies. Fonts (Pixelify Sans, VT323) load from Google Fonts and fall back to system fonts offline.

## Run it
Open `cozy-cats.html` in a browser. To host it (and install it as a home-screen app), put it on any static host such as GitHub Pages or Netlify.

## What it does
- **Title screen:** play, clicker mode, settings, full screen. Pixel cats wander in the background.
- **Room:** 3 cats by default (1 to 5), a day/night window, lamp, radio, plant, fishbowl, yarn ball. A second Christmas room swaps in a big tree, record player and its own music.
- **Interaction:** pet or drag cats, tap the floor for a treat, tap objects. Taps only count if you did not drag.
- **Music:** four songs plus the Christmas tune, all synthesized with the Web Audio API (no audio files).
- **Meows:** five synthesized sounds, up to 6 recorded or uploaded ones, a per-cat choice, and a "same for all" option. Frequency setting from very often to never.
- **Cats tab in settings:** name, color, cosmetic (9 kinds), cosmetic color.
- **Create:** custom cat colors (body, pattern, pattern color, eyes, meow). A "from a photo" button estimates a color from a picture, and "start from" presets seed the form.
- **Decorate mode:** drag objects, add cat towers, bowls and (in clicker mode) beds, plants, scratching posts and sofas. Max 8 added items. Copy and delete icons appear on selection. Cats climb towers, eat and drink, and can be hidden while decorating.
- **Cat clicker mode:** clicking cats and treats earns fish. A shop sells boosts (paw power, toy mouse, laser pointer), decor and treats.
- **Clock:** 12 or 24 hour, or a Christmas countdown.
- **Mobile:** full screen, swipe to scroll the room, hamburger button opens the pause menu. The canvas is taller on touch screens (see `H` and `FY`).
- **Desktop:** Esc opens the pause menu. A full screen button is in the bottom bar and the pause menu.

## Code map (all inside the one `<script>` block)
- **Setup:** canvas `cv`, size constants `W`, `H`, `FY` (floor limit), helper `R()` that draws a filled rectangle.
- **Audio:** `tone`, `sched`, `schedX`, `schedY` (music), `voice` and `VOX` (meows), `playRec` and `REC` (recordings).
- **Data:** `COLORS` (cat colors), `EXTRA` (create presets), `HATS`, `PAL`, `cfg` (settings), `items2` (placed objects), `OFF` (moved room objects), `CK` (clicker state).
- **Sprites:** `SPR`, `drawCat`, `hat`, `pc` (pattern colors). Cats are drawn pixel by pixel from small text maps.
- **Rooms:** `room()` and `roomX()` (Christmas). Objects use `OBJ(i)` so they can be moved.
- **Loop:** `upd(dt)` for behavior, `draw()` for rendering.
- **Input:** one `pointerdown` handler records the tap, then `tapAct` runs it only on a clean release. `drag`, `editDown` and `edMove` handle dragging.
- **Screens:** `setMode` switches title, play and pause. `renderSet`, `renderCr`, `renderShop` build the menus.
- **Saving:** `save()` and `load()` use localStorage keys `ccg1` (main), `ccg1r` (recordings), `ccg1c` (custom colors).

## Known limits and ideas
- Saved data belongs to the page address, so a new host starts fresh.
- Recording needs microphone permission, which some embedded views block.
- The photo color feature is a rough estimate, not exact.
- Clicker prices and rewards are first guesses and may need tuning.
- Ideas not built yet: per-cat meows saved for photo colors, more rooms, seasonal items, an offline service worker.
