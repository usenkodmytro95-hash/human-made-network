# Changelog

A short English summary of each prototype version, newest first. Detailed notes (in Russian): [docs/ИСТОРИЯ.md](docs/ИСТОРИЯ.md).

## 3.1 — English
* The desktop app and the phone app are available in English and Russian, with a switch on the sign-in screen and in
  "Network settings" ("Servers" tab on the phone); the default follows the system language.
* Texts stay in Russian in the code; `assets/i18n/en.tsv` translates them at display time. The same file and the same
  method are used on desktop (`src/i18n.rs`, via a small hook in the vendored egui) and on Android (`I18n.java`).
  Adding a language means adding one more dictionary file.
* Server console output is still Russian; server errors shown in the apps are translated.
* Fix: after a restart a node could diverge from the others in its state ("nodes show different states" alarm);
  node state is now saved after every record.

## 3.0 — fixes from a full review
* Nodes: a request for a missing file chunk no longer bounces between nodes; chunks are checked before writing; replayed or stale
  signed actions are rejected; posts are stored in the log by hash; chunk uploads require a signature and have hourly quotas;
  limits on custom search checks and on new nicknames per node; a joining node must answer at its own address with the same key.
* Sign-in and servers: a nickname registered without a server no longer "moves" to someone else's server; a coordination-node copy
  counts in key cross-checks only if someone with voting rights vouches for it; the group server is multi-threaded and closes
  silent connections; server invitation codes expire (`--invite-days`); one set of nickname rules everywhere.
* Courts (new networks): guilty only with at least 2 of 3 judge seats; a case opens only with at least 2 eligible judges;
  the accused's vouchers do not judge; silent judges are replaced once; only people with voting rights may testify.
* App: no unreadable messages on the dashboard; "N of M nodes responding" indicator with warnings below 2/3.

## 2.9 — sign in with a nickname only, server sets, no node splits
Nickname-only sign-in, servers optional; "server sets" shared as a file or a single line; records need 2/3 of nodes with
signed promises; split alarm; the demo now runs 4 nodes.

## 2.8 — fixes from the 2.7 review
Nodes sign a proposal only if it is signed by another network node; network rules are written once; nickname claims are signed.

## 2.7 — node vouching, fair judge selection, storage checks
A new node needs a voucher and a probation period; a node caught equivocating is excluded and its voucher loses rating;
judges are drawn using the public drand randomness beacon; storage of chunks is checked; copies of your own posts on chosen servers.

## 2.6 — coordination nodes run by volunteers, all equal
No main server: any number of equal coordination nodes, each record accepted by agreement; the app knows many nodes and
cross-checks 3–5 random ones.

## 2.5 — key cross-checking
Keys remembered per nickname, only signed encryption keys accepted, cross-checks against coordination-node copies and groups,
key links, reminders to compare safety codes.

## 2.4 — protection against key substitution
Contacts' keys are remembered on first contact and checked on every message; 24-digit safety code; trust levels; "waiting for key".

## 2.3 — servers, invitations, permissions, notifications
Joining with a nickname and an invitation only; one "My servers" list; server membership by invitation; member permissions;
native Windows notifications.

## 2.2 — courts, comments, message menu
Case search (ongoing/archive), signed comments on posts, one reaction per person, automatic "no AI" mark based on rating,
right-click message menu.

## 2.1 — everyone chooses where to store messages, "Read", system notifications

## 2.0 — delayed delivery, message storage choice, groups on a home server

## 1.9 — tasks and calendar, servers and groups, history for newcomers
Dashboard shows only messages awaiting your answer; tasks and events are forms; personal "My apps" list.

## 1.8 — search in chats, mini-apps, exchange through the server
In-chat search with filters; conversation info tabs (media, files, links, answers); conditional and repeating forms; mini-apps
that exchange data through the group's local server.

## 1.7 — forms, assignments and third-party apps
Forms and assignments in group chats with answer tables and CSV export; third-party apps with permissions; server owner rules.

## 1.6 — servers with roles, post exchange, copies
One `server` program with roles (coordination, coordination copy, public-content storage with N copies, gossip between servers).

## 1.5 — virus protection and courts by category
Courts by category (infected file, drug trade, threats of violence, harm to children); infected files blocked by hash.

## 1.4 — posts cannot be deleted on a whim
Every signed post goes into the node's log; local servers keep copies; only the author can withdraw a post.

## 1.3 — one local server, many groups

## 1.2 — courts with stages
Accusation, proceedings, secret votes with reasoning, decision.

## 1.1 — several local servers

## 1.0 and 1.0.1 — contexts, reactions, emoji, posts
Side conversations about any message, reactions that do not affect search, emoji, richer posts; network settings and filter.

## 0.3–0.9 — foundations
Hash-chained node log with signatures, vouching, courts and rating (0.3); chat, attachments, profiles (0.4); end-to-end encryption (0.5);
appeals and court deadlines (0.6); log witnesses (0.7); custom search algorithms (0.8); edit/delete, unread counts, notifications (0.9).
