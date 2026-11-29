> [!WARNING]
> **Kora Framework is in alpha and actively being developed.**
>
> This resource is a work in progress. Features may be incomplete or unstable,
> and APIs, configuration, and behavior may change. It is not ready for production use.
>
> **Help shape Kora:** try it out, share feedback, report bugs through this
> repository’s Issues, and contribute improvements through pull requests.

# qb-scoreboard
Scoreboard for QB-Core

Server owners can change display and police-count settings through `/config`.
The default key is an Advanced setting; existing players retain their personal
FiveM key binding. Display capacity changes the scoreboard, not the server's
connection limit. Activity thresholds describe availability; the activity
resource remains responsible for enforcing its own requirements.

Busy/cooldown status is runtime state. Trusted server scripts can use
`TriggerEvent('qb-scoreboard:server:SetActivityBusy', activityId, true)` and
send `false` when it ends. Clients cannot set this state on the server.

Run `bash test/run.sh` for the configuration and interaction smoke checks.

# License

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

Full documentation: see [docs/](docs/index.md).

## Install

1. Install with the [Kora installer](https://github.com/KoraFiveM/kora-installer) or the [txAdmin recipe](https://github.com/KoraFiveM/txAdminRecipe), or copy this folder into your `resources` directory.
2. Make sure its dependencies start first: `kora_lib`, `kora_core`.
3. Add `ensure kora_scoreboard` to your `server.cfg`.

## Configuration

Settings live in `shared/config.lua`. Debug output is off by default.
