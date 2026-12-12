# Running and building

Русская версия: [ЗАПУСК.md](ЗАПУСК.md). The apps' interface is in Russian; button names below are translated, with the original in quotes where it helps.

## Demo on one computer (Windows)

1. Download the archive from Releases and unpack it anywhere.
2. Double-click `demo.bat`. It starts four network nodes (ports 7000–7003), two groups ("family" and "friends"),
   a copy of the coordination node and public-content servers, creates five demo users
   (anna, boris, gleb in "family"; vera, dina in "friends") and opens the windows of Anna, Vera and Gleb.
3. Try it: in Anna's window open "Чат" (Chat) → vera (photo, voice message, video circle), "Вся группа" (Whole group: music,
   video, an HTML invitation, a sample "program"), Vera's profile, the feed and the courts.
4. `new-user.bat` opens a window for a new user: server `http://127.0.0.1:7101`, invitation code `family`.
5. `stop.bat` stops everything; `demo-reset.bat` deletes the demo data (`data-demo\` and `profiles-demo\`).

Other demos: `demo-servers.bat` (servers with roles), `demo-log-forgery.bat` (an attempt to forge a node's log and the witnesses' alarm),
`demo-deletion.bat` (a post cannot be deleted on a whim), `demo-mini-app.bat` (a third-party mini-app), `demo-newcomer.bat`
(a window for one more new person in the demo).

Video, the camera and the HTML preview need Microsoft Edge WebView2, which is already part of Windows 10 and 11
(keep `bin\WebView2Loader.dll` next to the programs). The programs are not code-signed, so Windows may warn about
an unknown publisher: "More info" → "Run anyway".

## Two computers on different networks (Tailscale)

Tailscale is a free program that connects computers into a private network over the internet without router setup.

1. Install Tailscale on both computers (https://tailscale.com/download) and join the same tailnet
   (one account, or invite a friend). A computer's Tailscale address looks like `100.x.x.x`.
2. Computer 1: `1-host-server.bat` starts a network node and the group server "home" and shows the addresses and an invitation code.
3. Computer 2:
   * `2-client-only.bat` joins the same group (nickname, addresses and code from computer 1);
   * or `2-own-group.bat` creates its own group, for messaging between groups.
4. To add another equal network node: `4-volunteer-node.bat` (addresses of running nodes and this node's own address).

Data for this mode is kept in `data-net-v3\` and `profiles-net-v3\`.

## Public address for testing

`3-host-public.bat` downloads Cloudflare's official `cloudflared` (no account needed), starts a node and a group server
and opens public HTTPS addresses `https://…trycloudflare.com` for them. The addresses and the invitation code are copied
to the clipboard and to `data-public-v3\connection.txt`. Treat the invitation code like a password. The addresses change on every
start; new invitations are issued in the app: "Серверы" (Servers) → "Пригласить на сервер" (Invite to server).

## Phone (Android)

`noai-3.1.apk` from Releases is an app for Android 5.0 and newer. Copy it to the phone, open it and allow
installing from this source. Connecting works as on a computer: a nickname, then servers or a server set.
The key is stored only on the phone; "Выйти и удалить ключ" (Log out and delete key) in the profile erases it. There is no iPhone app yet.

## Building from source

Requires Rust 1.85+ (https://rustup.rs).

```sh
cargo build --release
cargo test --release      # 36 tests: end-to-end network tests and unit tests
```

On Linux, install the development packages:

```sh
sudo apt install pkg-config libgtk-3-dev libwebkit2gtk-4.1-dev libxdo-dev libasound2-dev libxkbcommon-x11-0
```

Windows archive from Linux: `scripts/make-release.sh` (needs `rustup target add x86_64-pc-windows-gnu`
and the `gcc-mingw-w64-x86-64` package). Output: `dist/noai-<version>-windows-x64.zip`.

Android: `android/build.sh` (aapt, javac, ProGuard, dalvik-exchange, apksigner, zipalign, BouncyCastle; paths are in the script).
The signing key is set with the `KEYSTORE` and `KEYSTORE_PASS` variables and is never committed.

## Code layout

* `src/proto.rs`: keys, signed envelopes, message types, file manifest.
* `src/seal.rs`: end-to-end encryption of messages and files.
* `src/chain.rs`: hash-chained log; `src/witness.rs`: log witnesses.
* `src/fed.rs`: agreement between network nodes (2/3 signatures); `src/civic.rs`: courts, vouching, rating.
* `src/search.rs`: custom search algorithms (sandboxed Rhai); `src/trust.rs`: remembering and cross-checking keys.
* `src/api.rs`: client calls to servers; `src/srv.rs`: shared server code.
* `src/bin/hub.rs`, `group-server.rs`, `server.rs`: servers; `src/bin/client/`: desktop app (egui); `src/bin/viewer.rs`: preview window.
* `android/`: Android app; `examples/`: sample mini-apps.
* `tests/network.rs`: end-to-end tests.
