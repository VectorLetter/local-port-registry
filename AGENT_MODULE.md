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

