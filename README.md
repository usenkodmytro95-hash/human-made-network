# No-AI Network (Сеть без ИИ)

**English** · [Русский](README.ru.md)

A prototype social network for people and projects that do not use artificial intelligence.
Prototype version **3.1**. This is a working title; the network's final name has not been chosen yet.
The apps work in English and Russian: pick the language on the sign-in screen or in "Network settings" (on the phone, the "Servers" tab); by default it follows the system language.

> ⚠️ This is a prototype. The code has not had an independent security audit. Do not rely on it for truly
> confidential communication until the community has reviewed it.

## The idea

The network has two parts that work differently.

1. **Small networks of close people.** A group's messages and files are stored on a server owned by the group itself
   (an ordinary home computer). Messages are signed and end-to-end encrypted.
2. **A shared network of nodes.** Equal nodes run by volunteers connect the small networks: a directory
   "nickname → key → server", a public feed, search, courts and reputation. A record is accepted only when 2/3 of the
   nodes have signed it, so no single node can decide for everyone.

## Network rules

1. All content must be made without AI. Using AI, bots, other people's work as your own, or harming people lowers your rating.
2. The network's code is open.
3. Registration needs no personal data, only a nickname. The nickname is a cryptographic key; the secret key never leaves the device.
4. Rating and voting rights. A newcomer receives their first points through a court, with someone vouching for them. Judges are a
   verifiable random sample of people with voting rights, and an appeal goes to a different panel. A low rating does not block
   anyone; it removes voting rights and serves as a mark for others.
5. Search does not depend on money, views or likes, only on how well content matches the query and on its qualities.
   Anyone can write their own search algorithm (a Rhai formula running in a sandbox).
6. There is no censorship, but everyone has a personal filter for unwanted content, and only they can see its settings.

## What's inside

| Program | What it does |
|---|---|
| `hub` | Shared network node: nickname directory, hash-chained log, feed, search, courts, rating |
| `group-server` | A small group's server: messages and files, joining by invitation |
| `server` | Server with roles: public-content server (stores posts in chunks with N copies), copy of a coordination node |
| `public-server`, `coord-copy` | Standalone programs for the same roles |
| `client` | Desktop app (egui): dashboard, chat, feed, profile, courts, logs, mini-apps |
| `viewer` | Separate process for video, camera and HTML preview (no JS, no network, no access to keys) |
| `demo-seed`, `demo-app`, `demo-forge`, `demo-delete` | Demo data and attack demonstrations (log forgery, deletion) |
| `android/` | Android 5.0+ app (Java, built without Gradle) |

The library lives in `src/`: `proto.rs` (keys and signed envelopes), `seal.rs` (encryption), `chain.rs` (log),
`civic.rs` (courts and rating), `fed.rs` (node agreement), `search.rs` (custom search algorithms), `witness.rs` (log witnesses).
How to run and build: [docs/RUNNING.md](docs/RUNNING.md). Version history: [CHANGELOG.md](CHANGELOG.md)
(detailed notes in Russian: [docs/ИСТОРИЯ.md](docs/ИСТОРИЯ.md)).

## Quick start on Windows (prebuilt)

1. Download the archive from **Releases** and unpack it anywhere.
2. Run `demo.bat`: four network nodes, two groups and public-content servers start, demo users are created
   (anna, boris, gleb in "family"; vera, dina in "friends") and their windows open.
3. `stop.bat` stops everything; `demo-reset.bat` deletes the demo data.

Microsoft Edge WebView2 is required (already included in Windows 10 and 11). The programs are not code-signed,
so Windows may warn about an unknown publisher: "More info" → "Run anyway".
Testing on two computers, through a public address and on a phone is described in [docs/RUNNING.md](docs/RUNNING.md).

## Building from source

Requires Rust 1.85+ (https://rustup.rs).

```sh
cargo build --release
cargo test --release      # 36 tests: end-to-end network tests and unit tests
```

On Linux, the preview window (`wry`) and audio need development packages:

```sh
sudo apt install pkg-config libgtk-3-dev libwebkit2gtk-4.1-dev libxdo-dev libasound2-dev
```

Windows build from Linux: `scripts/make-release.sh` (cross-compiles for `x86_64-pc-windows-gnu`,
needs `gcc-mingw-w64-x86-64`). It produces a folder for Releases with `bin/`, `assets/` and the `.bat` scripts.

Android: `android/build.sh` (aapt, javac, ProGuard, dalvik-exchange, apksigner, BouncyCastle; see the script).
The APK signing key is set with the `KEYSTORE` and `KEYSTORE_PASS` variables and is never committed.

## Open questions

* Key recovery and key change, password protection for the key.
* Rating recovery, the cost of a false accusation of AI use, criteria for "made with AI".
* The drand randomness signature (BLS) is not verified yet.
* Encryption has no forward secrecy yet (MLS later).
* There is no iPhone app yet.

The numbers in the rules (points, number of judges and vouchers, deadlines) are provisional.

## License

The code is licensed under [GNU AGPL-3.0-or-later](LICENSE): anyone may use, modify and distribute it, but anyone who runs
a modified server for other people must publish their changes.

Third-party materials keep their own licenses; see [NOTICE.md](NOTICE.md).
