# Windows port

> [!WARNING]
> ### UNTESTED. USE AT YOUR OWN RISK.
>
> The author has never run this build on Windows. Anti-cheat may detect
> the DLL injection or import table patching.

A single GUI EXE that carries the speedhack DLL inside it. On startup
the EXE extracts the DLL to `%TEMP%`. When you click **Inject into
game** it finds the running game and injects the DLL. After that,
**Set** and **OFF** write the chosen speed to the control file the DLL
polls.

## Get the EXE

Download [`uma_speed_trainer.exe`](https://github.com/CateDesu/UmaSpeedTrainer/releases/latest/download/uma_speed_trainer.exe)
from the [latest release](https://github.com/CateDesu/UmaSpeedTrainer/releases/latest).

If you would rather build it yourself, see [Build](#build) below.

## Use

1. Start Umamusume: Pretty Derby normally through Steam.
2. Run `uma_speed_trainer.exe`.
3. Click **Inject into game**.
4. Set the speed and click **Set**. Click **OFF** before any loading
   screen or server call.

## Build

Cross compile from Linux:

```
sudo pacman -S mingw-w64-gcc        # CachyOS / Arch
sudo apt install gcc-mingw-w64      # Debian / Ubuntu
cd windows
make
```

On Windows with MSYS2:

```
pacman -S mingw-w64-x86_64-gcc make
cd windows
make CC=gcc WINDRES=windres
```

You get `uma_speed_trainer.exe` and a standalone `uma_hook.dll` next
to it.

## What it hooks

The DLL walks every loaded module in the game and rewrites Import
Address Table entries for these functions:

* `QueryPerformanceCounter` (this is the big one for Unity)
* `GetTickCount`
* `GetTickCount64`
* `timeGetTime`

Modules that get loaded later than the injection time will not be
patched. For Unity that is usually fine because `UnityPlayer.dll`
loads very early.

## Caveats

* Anti cheat may detect the IAT writes. Uma Musume on Windows ships
  with anti cheat. The Linux build slips past because Wine is the
  layer that gets confused, not the game. On real Windows the anti
  cheat sees the patched IAT directly.
* This code has never been run on real Windows by the author.
  Open an issue if it works or breaks.
