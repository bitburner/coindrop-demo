# COINDROP

A realtime demoscene production for **CoinDrop**, a 150 BPM chiptune dubstep track.

**35 KB of HTML. 0 textures. 0 meshes.** Every frame is computed from math: six raymarched
distance-field scenes, one post-processing shader and Web Audio, all in a single file.

## Watch it

- **Online:** enable GitHub Pages for this repo (Settings → Pages → Deploy from branch `main`, folder `/`), then open `coindrop.html` on the Pages URL.
- **Locally:** double-click `play.bat` on Windows, or run `python -m http.server` in this folder and open `http://localhost:8000/coindrop.html`.
  Browsers block reading the WAV from `file://`. If you open the HTML directly, drag `CoinDrop.wav` onto the page.

Press **Start Fullscreen**. Headphones or a subwoofer are recommended.

| Key | Action |
|---|---|
| F | Fullscreen |
| Space | Pause |
| ← / → | Seek 4 bars |
| H | FPS / resolution stats |

## The parts

| Time | Part | What you see |
|---|---|---|
| 0:00 | Boot | Startup terminal, a pixelated coin that sharpens to full detail, the logo appearing one letter per beat |
| 0:25 | Freefall | Falling down a shaft of coin stacks lined with spectrum-driven LED walls |
| 0:51 | The Vault | A fractal gold "cathedral" of nested spheres (Apollonian gasket) with beat-synced veins |
| 1:17 | High Score | A synthwave canyon built from the song's own spectrogram, collectible coins and a sine-scroller greeting |
| 1:42 | Coin Drop | Coins rain onto a black mirror floor; every landing is on a beat |
| 2:08 | Overdrive | An endless twisting Menger sponge; the camera snaps 45° every two beats |
| 2:21 | Montage | Scene cuts every two beats |
| 2:33 | Outro | A coin spins down like Euler's disk, landing on the downbeat. GAME OVER |

## How it works

- **Sync:** the timeline is authored against the track's structure (150 BPM, a new section every 16 bars).
  On load, the demo scans the decoded audio to find where the kicks sit in the beat grid.
  A live FFT drives the spectrum walls, the canyon heights and the beat pulses.
- **Rendering:** WebGL2. Each scene is a full-screen fragment shader that raymarches a signed distance field,
  rendered into an FP16 buffer at adaptive resolution to hold 60 fps.
- **Post:** mip-chain bloom, chromatic aberration, ACES tonemapping, beat-synced glitch and pixelation, scanlines, grain.
  Text is drawn to a 480×270 canvas and composited with a hard alpha threshold for a pixel-font look.

## Credits

Code & visuals: Claude · Music: CoinDrop

Greetings to every scener who ever squeezed a universe into four kilobytes.
