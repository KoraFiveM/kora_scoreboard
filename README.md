> [!WARNING]
> **Kora Framework is in alpha and actively being developed.**
>
> This resource is a work in progress. Features may be incomplete or unstable,
> and APIs, configuration, and behavior may change. It is not ready for production use.
>
> **Help shape Kora:** try it out, share feedback, report bugs through this
> repository’s Issues, and contribute improvements through pull requests.

# kora_scoreboard

Server scoreboard and police-gated activity status for the Kora framework, built on the kora_lib AppShell.

## Features

- Player list scoreboard toggled with a key (default `HOME`) or the `/scoreboard` command
- Police-count gating shown per activity (robberies etc.)
- Server owners adjust display and police-count settings through `/config`; the key is an Advanced setting and existing players keep their personal FiveM key binding
- Display capacity changes the scoreboard, not the server connection limit

## Requirements

- `kora_lib`, `kora_core`

## Installation

The normal install path is the [Kora installer](https://github.com/KoraFiveM/kora-installer) or the [txAdmin recipe](https://github.com/KoraFiveM/txAdminRecipe), which installs this resource and orders it correctly. To install manually, copy this folder into `resources` and start it after its dependencies:

```cfg
ensure kora_lib
ensure kora_core
ensure kora_scoreboard
```

## Configuration

Settings live in `shared/config.lua` (`Config.Toggle`, `Config.OpenKey`, `Config.ShowIDforALL`, `Config.MaxPlayers`, `Config.IllegalActions`) and are editable in-game via `/config`. Debug output is off by default.

## Activity busy state

Busy/cooldown status is runtime state. Trusted server scripts can mark an activity busy with `TriggerEvent('qb-scoreboard:server:SetActivityBusy', activityId, true)` and send `false` when it ends; clients cannot set this state. Activity thresholds describe availability only; the activity resource enforces its own requirements.

Run `bash .workspace/test/run.sh` for the configuration and interaction smoke checks.

## Compatibility

The busy-state events keep their legacy `qb-scoreboard:*` names, so scripts written for the QBCore scoreboard work unchanged.

Full documentation: see [.workspace/docs/](.workspace/docs/index.md).

## Credits

Originally derived from the QBCore Framework resource of the same purpose (copyright Joshua Eger and QBCore contributors, GPL-3.0); rewritten for the Kora framework.

## Licence

GPL-3.0, see [LICENSE](LICENSE).

    QBCore Framework
    Copyright (C) 2021 Joshua Eger

    This program is free software: you can redistribute it and/or modify
    it under the terms of the GNU General Public License as published by
    the Free Software Foundation, either version 3 of the License, or
    (at your option) any later version.

    This program is distributed in the hope that it will be useful,
    but WITHOUT ANY WARRANTY; without even the implied warranty of
    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
    GNU General Public License for more details.

    You should have received a copy of the GNU General Public License
    along with this program.  If not, see <https://www.gnu.org/licenses/>
