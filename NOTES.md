# Untitled Cat Game: project notes

A cozy pixel-cat toy that runs in the browser and installs as an app. The game is one file, `index.html` (HTML, CSS and JavaScript). There is no build step and no dependencies. Fonts (Pixelify Sans, VT323) load from Google Fonts and fall back to system fonts offline.

## Files
- `index.html`: the whole game.
- `manifest.webmanifest` and `icons/`: let phones and computers install it as an app ("Add to Home Screen" or the install button in the address bar).
- `sw.js`: service worker. Keeps an offline copy and gets new versions. The page is always fetched fresh when online, so a new `index.html` reaches everyone the next time they open the app.
- `release.sh`: run before publishing. Stamps a new version into `index.html` (`APP_VERSION`, shown in settings) and `sw.js` (`VERSION`). Changing `sw.js` is what makes an open copy show the "a new version is ready" banner.

## Run it
Open `index.html` in a browser (offline copy and install only work when hosted). To host it, put the folder on a static host such as GitHub Pages or Netlify.

## Publish an update
1. Change the game.
2. Run `./release.sh`.
3. Upload or push the folder. Installed apps update on their next launch, or show the update banner if they are open.

## What it does
- **Title screen:** play, clicker mode, settings, full screen. Pixel cats wander in the background.
- **Toolbar** (bottom of the room): menu, cats, rooms, decorate, create, music, full screen (desktop).
- **Menu:** back to the room (or clicker), my cats, rooms, decorate, create, achievements, settings, how to play, quit. Every panel has a close button; Esc closes panels on desktop.
- **How to play** card shows the first time you play (`cfg.seen`) and is in the menu.
- **Hover labels** (mouse only): clickable objects show a label like "lamp: on or off" (no outline).
- **Room:** 3 cats by default (1 to 5), a day/night window, lamp, radio, plant, fishbowl, yarn ball. Six rooms, picked from pictures in the rooms panel, each with its own music: cozy, Christmas (tree, record player), sunroom (bird feeder, wind chime, plants, tea; cats nap in the sun patch by day) and library (bookshelf, fireplace, rainy window, globe; cats nap by a lit fire), spooky (jack-o-lanterns, cauldron, candles, a spider and a ghost; only October 1 to November 7) and snowy cabin (wood stove, kettle, mittens, cocoa, snow globe; only December to February). Rooms out of season show a picture and when they come back.
- **Interaction:** pet or drag cats, tap the floor for a treat, tap objects. Taps only count if you did not drag.
- **Music:** four songs plus the Christmas tune, all synthesized with the Web Audio API (no audio files).
- **Meows:** five synthesized sounds, up to 6 recorded or uploaded ones, a per-cat choice, and a "same for all" option. Frequency setting from very often to never.
- **My cats:** pick a cat card, add a cat (up to 5) or remove one. Name, color, hat, hat color, meow. "Make a new color" opens Create for that cat and puts the color on the cat when saved.
- **Create:** custom cat colors (fur, pattern, pattern or shading color, second patch color for calico, eyes, meow). "Start from a color" seeds the form.
- **Color from a photo:** shows the photo, makes a guess (ignores the background by leaving out colors that fill the photo's edges, then groups the remaining colors and picks fur, pattern and pattern type), and lets you tap the photo to fix fur, pattern or eyes.
- **Decorate mode:** a tray at the bottom lists every item with its name (locked items show how many clicker fish unlock them). Drag objects, copy or delete the selected one. Max 8 added items. Hide cats, reset room (tap twice), done. The room shrinks a little so the tray never covers it.
- **Cat clicker mode:** its own screen, not a room. One big, detailed version of one of your cats (arrows switch cats) on a plain background, with the shop always open beside it (below it on phones). Shop tabs: boosts (`UPG`: paw power, toy mouse, laser pointer, cat tree, fish pond, cat café), treats (`TRT`: tuna 2x for 30 s, cake 5x for 15 s), room decor (unlocks items for decorate mode), backgrounds (`BGS`). A golden fish swims by every 45 to 95 seconds for a bonus. Coming back pays half the fish you would have earned, for up to 8 hours. Space or Enter taps the cat.
- **Weather:** rain, snow, clouds or sun outside every window (the Christmas room always snows). It changes every 4 to 10 minutes based on the month, or you can fix it in the rooms panel.
- **Friendships:** each cat has a friendship with you (0 to 100: new friend, friendly, pal, best friend, soulmate) that grows when you pet it, drop treats it eats, play with the yarn or refill bowls. Cats also make friends with each other by hanging out, napping near each other, playing with the yarn together and visiting each other; best friends nap side by side. Best friends sometimes bring you a present to tap (worth clicker fish). Hearts show on name labels and in my cats, which also lists each cat's cat friends. In the clicker, each heart makes taps 10% stronger.
- **Create menu:** new cat color, color from a photo, share colors, dress up cats, decorate, photo mode, your meows.
- **Share colors:** makes a link (`?cat=` plus a code). Opening the link offers to add the color. You can also paste a link or code in the share panel.
- **Photo mode:** hides the buttons, lets you arrange cats, then takes a 6x size picture with an optional polaroid frame (cat names and the date). Save downloads it; share uses the phone's share sheet where available.
- **Achievements:** 17 goals. Each gives fish, a hat (beanie, flower crown, halo, witch hat: locked in the hat list until earned) or a clicker background (hearts, sunset, rainbow, ocean).
- **Clock:** 12 or 24 hour, or a Christmas countdown.
- **Mobile:** full screen, swipe to scroll the room, toolbar at the bottom. The canvas is taller on touch screens (see `H` and `FY`).
- **Desktop:** Esc opens the menu. Full screen is in the toolbar, title screen and settings.

## Code map (all inside the one `<script>` block)
- **Setup:** canvas `cv`, size constants `W`, `H`, `FY` (floor limit), helper `R()` that draws a filled rectangle.
- **Audio:** `tone`, `sched`, `schedX`, `schedY` (music), `voice` and `VOX` (meows), `playRec` and `REC` (recordings).
- **Data:** `COLORS` (cat colors; built-ins end at `NB`, custom colors follow, and `load()` shifts saved indexes if `NB` grows), `EXTRA` (create presets), `HATS`, `PAL`, `cfg` (settings), `items2` (placed objects), `OFF` (moved room objects), `CK` (clicker state).
- **Big cat hats:** `bigHat` draws each hat at full size with shading and an outline.
- **Sprites:** `SPR`, `drawCat`, `hat`, `pc` (pattern colors). Cats are drawn pixel by pixel from small text maps. Patterns `pt`: 0 solid, 1 tabby, 2 spots, 3 patches, 4 tuxedo, 5 calico, 6 points, 7 tabby & white.
- **Rooms:** `room()` dispatches to `roomX()` (Christmas), `roomS()` (sunroom), `roomL()` (library). `ROOMS`, `ROOMSONG`, `ROOMBG`, `HITS` (clickable areas per room) and `lit()` are per-room tables. Objects use `OBJ(i)` so they can be moved.
- **Clicker:** `CK` (fish, levels `lv`, unlocks `unl`, chosen cat, background, boost), `bcImg(c,st)` (the big cat, cached; `st.pose` is sit, walk with frame `st.f` 0-3, or sleep; `gSit`/`gWalk`/`gSleep` build the body regions and `cPaint` colours them: flat colours, one hard shadow band, contour lines, outline; `FACE` draws eyes, nose, whiskers and the hat), `ckEnter` (away earnings), `ckTap`, `goldFish`, `renderCk` (shop), `mult`, `rate`, `pwr`.
- **Loop:** `upd(dt)` for behavior, `draw()` for rendering.
- **Input:** one `pointerdown` handler records the tap, then `tapAct` runs it only on a clean release. `drag`, `editDown` and `edMove` handle dragging.
- **Screens:** `setMode` switches title, play and pause. `openPanel(id)` shows a panel over the room and `closePanel` goes back (create goes back to my cats, photo goes back to create). `renderSet`, `renderCats`, `renderCr`, `renderPh`, `renderCk` build the panels. `ICONS` holds the toolbar and menu pixel icons.
- **Seasonal rooms and weather:** `roomH` (spooky), `roomW` (snowy cabin), `inSeason`, `wxRoll`, `wxNow`, `wxDraw` (called inside each window).
- **Friendships:** `FL`, `BL` (level names), `befriend`, `bond`, `social` (cat visits another cat), `bondTick`, `giftTick`, `drawGift`. Data: `cfg.cats[i].fr`, `cfg.cats[i].id`, `cfg.bonds` (keyed by the two cat ids).
- **Achievements:** `ACH` (id, name, goal, progress, reward), `ST` (counters), `ACHD` (done), `achCheck`, `achTick`, `renderAch`, `hatOK`.
- **New panels:** `renderRooms`, `renderMk` (create), `renderSh` and `dec2`/`enc` (share codes), `photoMode` and `snap`. `back` holds a function that reopens the panel a sub-panel came from.
- **Photo colors:** `openPhoto`, `autoColor`, `kmeans`, `sample`.
- **App:** service worker registration and the update banner are at the end of the script.
- **Saving:** `save()` and `load()` use localStorage keys `ccg1` (main), `ccg1r` (recordings), `ccg1c` (custom colors). `noSave` stops saving right before a reload after loading a save.
- **Menus:** the room shows only a ☰ button in the top right (`#tbar`, `t-menu`). The main menu has my cats, rooms, create, music (opens the `#mp` song popup), achievements, settings and how to play. My cats has tabs (`ctab`): cats, friendships (`renderFr`), meows (`meowTab`: meow frequency and recordings). Rooms has room, weather and clock. Create has decorate, colors, sharing, photo mode and meows. Settings is one page: volume sliders, account, full screen.
- **Volume:** `cfg.vol` {mu, sx, me} from 0 to 1 (0.8 = normal). `initAudio` makes gain nodes `musG` (music), `sfxG` (sound effects) and `meG` (meows); `tone()` plays into `tOut`, which `sched()` points at `musG` while scheduling music. `applyVol` sets the gains.
- **Accounts:** Google sign-in with Firebase (project `cozy-cats-96cea`, config `FBC`). The SDK loads from gstatic only when someone signs in (or was signed in before: localStorage `ccg1u`). Saves go to Firestore `saves/<uid>` as `{v,m,c,r,t}` (the same strings as localStorage; recordings are left out if everything is over 900 KB). `cloudPut` runs every 30 s and when the page is hidden, and first checks the account: if another device saved since this one last synced (`ccg1s`), it asks which save to keep (`openCl`). First sign-in on a device with its own progress also asks. `useCloud` loads the account save and reloads. Security rules are in `firestore.rules` (paste them into the Firestore Rules tab). Tests can replace Firebase with `window.FBSTUB`.
- **Stray cats:** new players start with one cat (`cfg.n` 1). `strayTick` sends a stray every 150 to 280 seconds while there are fewer than 5 cats. Tapping it (`strayFeed`) feeds it once per visit, and trust 3 runs `adopt()`. Saved in `cfg.stray` (color, name, trust).
- **Friendship behavior:** level 0 cats are shy (they sometimes run off when petted, wait before treats and stay near the edges). Higher levels meow more, nap longer, eat more, purr (`purr()`) and come to say hi where you last pointed (`ptr`). `renderFr` is the friendships panel; `FLDO` explains each level.
- **Clicker shop:** a drawer (`#cks`) that is closed by default so the cat can be big. The `#ckshop` button opens it (`shopOpen`), and `#ckbadge` shows how many things you can afford (`shopN`). The button is a pull-up tab at the bottom (full width on phones) and the shop slides up from the bottom; Esc or the X closes it. The purr streak (`#ckcombo`) and boost line always keep their space so the cat never moves.
- **Clicker goals:** `GOALS` (text, progress, target, fish reward) are done in order (`CK.g`). Upgrades (`UPG[k][5]`), decor (`DECO[k][2]`) and backgrounds (`BGS[i].g`) unlock after a goal. Taps: `tapVal` = paw power × golden bells × friendship × purr streak (`CK.combo`, up to 2×) + catnip share of the per-second rate. Old saves catch up on goals silently.
- **Music:** `SONGN` lists songs. `MELS` holds the carols (6 deck the halls, 7 we wish you a merry christmas, 8 silent night) played by `schedM`; song 9 lofi nap is in `schedY`. In the Christmas room the carols take turns (`XMS`).
- **Yule log mode:** `setMode('yule')` (title button `#yul`, pause button `#m-yule`). It draws a 384×336 pixel world (`yWC`; y runs from -`OY` to `YH`+`OB` so phones in portrait fill the screen) onto the fullscreen `#yc` canvas; `#c` is hidden. `yPaint` paints the room once into a back layer and a front layer (logs, andirons, the bed's rim); `yBake` makes a dim and a lit copy of each, and the lit one is drawn over at a flickering alpha (`yFl`). The flames are a cooling-map fire (`yFireStep`, 40 steps a second) cut into dithered colour bands (`YFP`). Every 70 to 150 seconds (first after 20) a random cat walks in and naps in the bed (`yVisit`), and the camera eases out (`yCam`, `yBlit`). The visiting cat walks in with the walk frames, sits a few seconds, curls up asleep (sleep pose: face, belly, paws and tail toward you; breathing swells the belly; drawn 6px higher so it shows over the bed rim), wakes, and walks out flipped. Sound: `yAud` plays a quiet low rumble plus sharp crackles in bursts (`yCrk`/`yPop`, tiny decaying noise clicks) into `yOut`, which skips the music lowpass; the occasional pop adds a low thump and throws sparks. Music is ×0.4 in this mode, slowed 1.3× and plays `YUL` (silent night, snowy evening, deck the halls, we wish you a merry christmas), switching songs with `nextYule`; the old music setting comes back on leaving. No menus: tapping or any key shows `#yui` for 4 s (Esc opens the menu). It also keeps the screen awake (`yLock`). Music lookahead is longer when the tab is hidden (`LA`) so it doesn't stutter in the background.

- **Phone screen (upright / sideways):** on phones the room is 192×140 upright and 192×108 sideways (`H` is fixed at load, so switching layout reloads: `oriReload` saves, keeps the mode in sessionStorage `ccg1r` and goes back to it). The setting is localStorage `ccg1o`: `auto` (follow how the phone is held, reloads when it turns), `up` or `side`; `SIDE` and `body.side` say which layout is in use, and `lockOri` locks the orientation where the browser allows it (Android full screen). Wide, short screens get two-column title buttons and menus and the clicker cat beside its numbers (the `orientation:landscape and max-height:540px` CSS block).

## Known limits and ideas
- iPhones can't lock the screen sideways from a web page, so "sideways" there means: turn the phone (with rotation lock off).
- Saved data belongs to the page address, so a new host starts fresh.
- Recording needs microphone permission, which some embedded views block (including the claude.ai preview).
- The photo guess works best with the cat filling the middle of the picture. Tapping the photo always fixes it.
- Clicker prices and goals were rebalanced so taps matter more; they may still need tuning.
- If the game is open on two devices at the same time, the one that saves second asks which save to keep.
- An online gallery of everyone's shared colors would need a small server; share links work without one.
- Ideas not built yet: app store versions (PWABuilder can wrap the hosted app for Google Play, the Microsoft Store and the App Store, and those versions still update themselves because they load the hosted site).
