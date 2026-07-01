# Local Port Registry

Lightweight port coordination for local AI agents, coding assistants, and
terminal sessions.

When several agents start dev servers independently, they often collide on
ports or forget which service owns which URL. This tool gives them a shared
local registry:

- `claims.json`: machine-readable service claims.
- `PORTS.md`: human-readable registered services.
- `LISTENERS.md`: human-readable snapshot of real OS TCP listeners.
- `portreg.py`: dependency-free CLI for claim/update/release/scan.

It is not a daemon and does not occupy a port. It runs only when called.

## Install

```bash
git clone https://github.com/VectorLetter/local-port-registry.git
cd local-port-registry
./install.sh
```

By default, files are installed to `~/.port-registry`. To use another location:

```bash
PORT_REGISTRY_HOME=/Users/Han/Coding/.port-registry ./install.sh
```

You can also run the script directly from the repo:

```bash
PORT_REGISTRY_HOME=/Users/Han/Coding/.port-registry python3 ./portreg.py list
```

## Common Commands

```bash
REG="$HOME/.port-registry/portreg.py"

python3 "$REG" list
python3 "$REG" claim --service my-app --preferred 5173 --project "$PWD" --owner codex
python3 "$REG" update 5173 --pid 12345 --url http://127.0.0.1:5173 --status running
python3 "$REG" release 5173
python3 "$REG" gc
python3 "$REG" scan
```

## Agent Module

Paste this module into `AGENTS.md`, `CLAUDE.md`, or another assistant
instruction file:

````markdown
## Local Port Registry

When starting or stopping a local service, use the shared registry:

```bash
REG="${PORT_REGISTRY_HOME:-$HOME/.port-registry}/portreg.py"
python3 "$REG" list
python3 "$REG" claim --service SERVICE --preferred PORT --project "$PWD" --owner AGENT_NAME
python3 "$REG" update PORT --pid PID --url http://127.0.0.1:PORT --status running
python3 "$REG" release PORT
```

Do not assume default ports are free. Reuse healthy existing services when
possible. Use `python3 "$REG" gc` for stale claims and `python3 "$REG" scan`
to refresh `LISTENERS.md`.
````

## Registered vs Listening Ports

`PORTS.md` shows services that agents have registered. It is coordination
state.

`LISTENERS.md` shows what the operating system reports as currently listening.
It is the real occupied-port snapshot.

If a port is listening, another service should not use it. If a port is
registered but no longer listening, run `gc`.

## Recommended Ranges

- `3000-3999`: Node, React, Next, Vite, frontend dev servers.
- `4000-4999`: API and mock services.
- `5000-5999`: Python, Flask, FastAPI, local model/API services.
- `8000-8999`: static previews and `python -m http.server`.
- `9000-9999`: tooling, Playwright, MCP, proxies, temporary utilities.
