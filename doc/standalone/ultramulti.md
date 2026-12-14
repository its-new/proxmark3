# ULTRAMULTI — All Standalone Modes, Chosen from the Client

> **Author:** BoomCoder
> **Frequency:** LF and HF (whichever mode is selected)
> **Hardware:** PM5 only

[Back to Standalone Modes Index](../../armsrc/Standalone/readme.md#individual-mode-documentation) | [Source Code](../../armsrc/Standalone/ultramulti.c) | [Development Guide](../../armsrc/Standalone/readme.md#developing-standalone-modes)

---

## What

Builds every standalone mode into one PM5 firmware image. One of them is selected from the client and runs when the button is held, or with `hw standalone`. The choice is stored on the device, so it survives power cycles and firmware updates.

## Why

Normally a single standalone mode is chosen at compile time (`STANDALONE=...`), so changing mode means rebuilding and reflashing. The PM5 has room for all of them, so this mode includes them all and lets you pick one from the client instead.

## How

1. **Build and flash** the firmware with `STANDALONE=ULTRAMULTI` (see [Build](#build)).
2. **List the modes** built into the firmware. The selected one is marked `*`:
   ```
   hw standalone list
   ```
3. **Select a mode** by name, not case sensitive. It is stored on the device straight away:
   ```
   hw standalone select -m hf_mattyrun
   ```
4. **Run it**: hold the button, or use `hw standalone`. The selected mode then behaves exactly as if it had been built on its own, including its own button handling and LEDs. See its own page for how to use it.
5. **Check the selection** at any time:
   ```
   hw standalone select
   ```

Until a mode is selected, the default is `LF_SAMYRUN`, the same as a firmware built without `STANDALONE=`.

## Client Commands

| Command | Description |
|---------|-------------|
| `hw standalone` | Run the selected mode (`-a` and `-b` are passed to it as before) |
| `hw standalone help` | List the subcommands |
| `hw standalone list` | List the modes built in, with their descriptions |
| `hw standalone select` | Show the selected mode, and whether it is stored on the device |
| `hw standalone select -m <name>` | Select a mode and store it on the device |

With firmware built without ULTRAMULTI, `list` and `select` report that the firmware has a single standalone mode.

## Storage

The selection is stored by name in SPIFFS, in the file `ultramulti.cfg` (visible with `mem spiffs tree`).

- If the file is missing (never set, or SPIFFS was wiped), the default `LF_SAMYRUN` is used.
- If the stored mode is not in the running firmware (e.g. a build with a different mode list), the default is used and `hw standalone select` says so.
- If the selection cannot be stored, `hw standalone select -m` warns that it only applies until power off.

## Build

```
make PLATFORM=PM5 STANDALONE=ULTRAMULTI
```

Other platforms are refused at build time. The same works with CMake:

```
cmake -DPLATFORM=PM5 -DSTANDALONE=ULTRAMULTI ..
```

### Which modes are included

Every mode in `STANDALONE_MODES` (`armsrc/Standalone/Makefile.hal`) is included, except:

- the modes in `STANDALONE_ULTRAMULTI_IGNORE`: `ULTRAMULTI`, `DANKARMULTI` (a more limited loader) and `LF_SKELETON` (a template);
- the modes the build cannot support. For example, `HF_CARDHOPPER` and `HF_REBLAY` relay over the RDV4 Bluetooth add-on (`WITH_FPC_USART_HOST`), which the PM5 cannot have, so they are never included. The PM5's BWM wireless link and CEP port are different interfaces these modes do not use.

A mode added to or removed from `STANDALONE_MODES` is picked up with no change to ULTRAMULTI.

### Build options

| Option | Default | Effect |
|--------|---------|--------|
| `STANDALONE_ULTRAMULTI_IGNORE` | `ULTRAMULTI DANKARMULTI LF_SKELETON` | Modes to leave out. Keep `ULTRAMULTI` in the list |
| `DEFAULT_STANDALONE` | `LF_SAMYRUN` | Mode used until another is selected |

For example, to leave out `HF_COLIN` and default to `HF_MATTYRUN`:

```
make PLATFORM=PM5 STANDALONE=ULTRAMULTI \
     STANDALONE_ULTRAMULTI_IGNORE="ULTRAMULTI DANKARMULTI LF_SKELETON HF_COLIN" \
     DEFAULT_STANDALONE=HF_MATTYRUN
```

With CMake, give the same options with `-D`, and `STANDALONE_ULTRAMULTI_IGNORE` as a CMake list (`-DSTANDALONE_ULTRAMULTI_IGNORE="ULTRAMULTI;DANKARMULTI;LF_SKELETON;HF_COLIN" -DDEFAULT_STANDALONE=HF_MATTYRUN`).

## How It Works

- Every included mode defines `RunMod()` and `ModInfo()`. The build renames them for each mode's source file (`RunMod_hf_mattyrun`, ...), so they can all be linked into one image.
- `Standalone/ultramulti_gen.sh` generates the mode table at build time (`ultramulti_modes.h`, in the build directory). Each mode's description is the first line its `ModInfo()` prints.
- `ultramulti.c` provides the real `RunMod()`, which runs the selected mode, and handles the client's `CMD_STANDALONE_CFG` requests (info, list entries, select).
