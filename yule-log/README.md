# Yule Log

A cozy fireplace to leave playing on Christmas day: burning logs, glowing embers, rising sparks, a crackling fire and soft Christmas carols. It runs in the browser and can be installed as an app. Everything is in `index.html`, with no build step and no audio or image files: the room is painted in code, the flames are a WebGL shader, and every sound is made with the Web Audio API.

## Use it
- Open `index.html`, press **Light the fire**. Sound needs that one tap (browsers don't allow sound before you interact).
- Move the mouse or tap to show the controls: music on/off, next song, fire volume, music volume, full screen. They hide again after a few seconds, along with the cursor.
- Keys: **M** music, **N** next song, **F** full screen.
- The screen is kept awake while it's open (where the browser supports it). Volumes and the music setting are remembered.
- The start screen counts the sleeps until Christmas, and says Merry Christmas on the day.

## Install as an app
Host the folder (GitHub Pages, Netlify or any static host), open it, then use "Add to Home Screen" on a phone or the install button in the address bar on a computer. It works offline after the first visit. When you change it, bump `VERSION` in `sw.js`.

## How it works (all in the one `<script>`)
- **Scene:** drawn once in a 1600 x 1000 virtual space (`OP` opening, `BW` back wall, `FR` flame area), scaled to cover the screen. Tall phone screens show more wall (with a wreath) and floor (with a rug).
- **Lighting:** each layer (`makeLayer`) is painted once in full colour, then multiplied by a bright and a dim light map. Every frame draws the dim copy and the bright one over it at a flickering strength `F`, so the whole room breathes with the fire.
- **Logs:** `paintLog` draws bark, charcoal crackle and an end with growth rings, plus a separate glow layer of hot cracks that pulses.
- **Flames:** the fragment shader `FS` makes rising noise shaped by six fuel spots (`SRC`, animated each frame). Drawn additively behind the front logs, plus a faint pass in front.
- **Embers and sparks:** `EMB` coals glow under the grate; `SP` sparks rise and drift. A loud pop in the audio throws a burst of sparks and a flare of light (`yulepop` event).
- **Fire sound:** a low brown-noise rumble, a soft roar, and hundreds of tiny generated crackle clicks scheduled in bursts, with occasional pops and steam hisses (`fireSched`).
- **Music:** six public-domain carols in `SONGS` (melody `mel` and chords `ch`, written as `note/beats`). Each play uses one of three arrangements (soft electric piano, music box, flute) over bass, a warm pad and a gentle arpeggio, with reverb and a slowing at the end. Songs are shuffled and play in a loop.
- **Background play:** sound is scheduled a few seconds ahead when the tab is hidden so it doesn't stutter.

## Limits
- iPhones and iPads pause web audio when the screen locks or you switch apps. Leave it open on screen (it keeps the screen awake).
- Older devices without WebGL get a simpler flame.
