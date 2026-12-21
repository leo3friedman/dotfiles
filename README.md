# dotfiles

Managed with [chezmoi](https://chezmoi.io). Runtimes and CLI tools come from [mise](https://mise.jdx.dev).

## New machine

```sh
sh -c "$(curl -fsLS get.chezmoi.io)" -- -b /tmp init --apply leo3friedman
```

This installs apt packages, Docker, mise, every tool in `~/.config/mise/config.toml`
(Node, Python, uv, Codex, chezmoi, Claude Code), a headless Chromium (Playwright MCP
in Docker, wired into Claude Code and Codex), and places the dotfiles. The bootstrap
chezmoi goes to `/tmp`; the one you keep comes from mise.

Then, by hand:

1. Log out and back in, so the `docker` group and PATH take effect.
2. Join the tailnet: `sudo tailscale up --ssh`
3. Add the public keys you log in with to `~/.ssh/authorized_keys`.
4. Log in to GitHub: `gh auth login`
5. Log in to the agents: `claude`, `codex login`, `agy`

## Day to day

- Edit a tracked file: `chezmoi edit ~/.bashrc` (or edit in place, then `chezmoi re-add`)
- Track a new file: `chezmoi add ~/.somefile`
- Add a tool: `mise use -g <tool>@<version>` then `chezmoi re-add`
- Save: `chezmoi cd && git add -A && git commit -m "..." && git push`
- Pull updates on another box: `chezmoi update`
- Update all tools (Claude Code included; its own auto-updater is off): `mise up`
