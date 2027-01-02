## Replays

Module ID: REPLAYS

### Description:

Records every round into `data/replay/round-<round id>.replay` (`<unix time>.replay` with no
database), with the chat log, so it can be watched again later in byond-re's replay viewer. Admins with +DEBUG get three verbs: start, stop and
status.

The compiled icons go into `data/replay/icons.pack`, one file every round shares, and a round holds
a short pointer in place of each icon the pack already has. A round recorded this way opens only in
byond-re's `replay-native` viewer, with the pack beside it.

`replay_recorder.dll` and `libreplay_recorder.so` sit at the repo root. byond-re's
`crates/replay-recorder/build_production.ps1 -Tree <this repo>` builds both. `code/replay_recorder.dm`
is a copy of byond-re's `crates/replay-recorder/replay_recorder.dm`: copy it again when the
libraries change.

The recorder's library has a copy of byond-tracy linked in, and this module never starts it. When
dmeow is loaded with its own byond-tracy, the recorder's tick shows up in dmeow's capture. Never
call `auxtools_init` on the recorder's library beside dmeow: both copies install the same hooks.

The recorder only runs on BYOND 516.1687 and refuses anything else, so `dependencies.sh` and
`.tgs.yml` pin that build.

Chat sent with `confidential = TRUE` is left out of recordings. So is chat written straight to a
client with `<<` or `SEND_TEXT` instead of `to_chat`.

### TG Proc/File Changes:

- `.gitignore`: tracks `libreplay_recorder.so`
- `code/game/world.dm`
  - `/world/New()`: starts recording
  - `/world/Reboot()`, `/world/Del()`: stops recording
- `code/modules/asset_cache/transports/asset_transport.dm`
  - `/datum/asset_transport/proc/register_asset()`: tells the recorder each asset's URL
- `code/modules/client/client_procs.dm`
  - `/client/New()`, `/client/Destroy()`: login and logout events
- `code/modules/mob/login.dm`
  - `/mob/Login()`: which mob a client controls

### Modular Overrides:

- `modular_oculis/master_files/code/modules/mob/mob.dm`
  - `/mob/living/carbon/human/fully_replace_character_name()`: replay viewer shows the real name after a rename

### Defines:

- N/A

### Included files that are not contained in this module:

- `replay_recorder.dll`, `libreplay_recorder.so` at the repo root

### Credits:

Lucy, XeonMations
