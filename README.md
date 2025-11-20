# isura-example-shell

Minimal public repository used by isura control-protocol end-to-end tests.
It provides a tiny Docker environment plus a seeded bd task so `isura dispatch`
can prove that a real GitHub repo boots a live shell.

## Layout
- `.beads/` – pre-seeded beads state with task `example-1`.
- `docker/base/Dockerfile` – installs a non-root `agent` user, `bd`, `tmux`, and a few CLI staples.
- `docker/agents/shell.Dockerfile` – thin layer on top of the base image.
- `docker-bake.hcl` – bake targets `base` and `agent-shell` for local builds.

## Quick start
1. Clone the repo and confirm the seeded task exists:
   ```bash
   bd show example-1 --json
   ```
2. Build the images (loads into the local Docker daemon):
   ```bash
   docker buildx bake --file docker-bake.hcl --load
   ```
3. Dispatch the seeded task with isura (from the repo root):
   ```bash
   isura dispatch --task example-1 --agent shell
   ```
   You should land in a `/workspace` shell where commands like `ls` succeed.

The base image stays intentionally small—just enough to run `bd`, `tmux`, and
basic CLI tooling needed for the example shell session.
