# Third-party materials / Сторонние материалы

| What | Where | License |
|---|---|---|
| Inter typeface (The Inter Project Authors) | `assets/fonts/` | SIL Open Font License 1.1, see `assets/fonts/OFL.txt` |
| Twemoji images (© Twitter, Inc. and other contributors) | `assets/emoji/` | CC-BY 4.0, see `assets/emoji/LICENSE.txt` |
| tiny_http 0.12 with a fix for a race in its thread pool | `vendor/tiny_http/` | MIT or Apache-2.0, see the license files there |
| egui 0.38 (Emil Ernerfeldt and contributors) with a hook that translates labels (3.1) | `vendor/egui/` | MIT or Apache-2.0 (see its `Cargo.toml` and https://github.com/emilk/egui) |
| BouncyCastle (Android build only, not in the repository) | — | Bouncy Castle License (MIT-style) |

## Demo media / Демо-медиа (`assets/demo/`)

| File | Source | Author | License |
|---|---|---|---|
| `photo.jpg` | "coffee" sample image, scikit-image (https://github.com/scikit-image/scikit-image) | Rachel Michetti | CC0 1.0 |
| `avatar.png` | "chelsea" sample image, scikit-image, cropped | Stefan van der Walt | CC0 1.0 |
| `music.mp3` | Brahms, Hungarian Dance No. 5, via Musopen (https://musopen.org/music/43805-hungarian-dance-no-5-in-f-sharp-minor-woo-1-string-orchestra-arr/), first 30 s | US Army Strings | Public Domain |
| `voice.wav` | LibriSpeech SLR12 (https://www.openslr.org/12/), utterance 198-209-0000, "Sense and Sensibility", ch. 18, first 7 s | read by Heather Barnett (LibriVox) | CC-BY 4.0 |
| `video.mp4`, `circle.mp4` | "Sintel" (https://durian.blender.org/), short excerpts, re-encoded; the circle is a square crop | © copyright Blender Foundation, durian.blender.org | CC-BY 3.0 |

Files were shortened, resized or re-encoded for the demo; no other changes.
Файлы укорочены, уменьшены или перекодированы для демо, других изменений нет.

Rust dependencies are pulled in through `Cargo.toml` and come with their own licenses.
The example with a test TLS key (`ssl.rs`, `ssl-*.pem`) was removed from `vendor/tiny_http/examples/`; it is not needed for the build.

---

Шрифт Inter — OFL 1.1; смайлики Twemoji — CC-BY 4.0; tiny_http — MIT или Apache-2.0 (с исправлением гонки в пуле потоков);
egui — MIT или Apache-2.0 (с крюком для перевода надписей);
BouncyCastle — только в сборке Android. Пример с тестовым TLS-ключом из `vendor/tiny_http/examples/` удалён.
