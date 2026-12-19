# dotfiles

Managed with [chezmoi](https://chezmoi.io). Runtimes and CLI tools come from [mise](https://mise.jdx.dev).

## New machine

```sh
sh -c "$(curl -fsLS get.chezmoi.io)" -- init --apply <github-user>
```

This installs apt packages, Docker, mise, every tool in `~/.config/mise/config.toml`
(Node, Python, uv, Codex, chezmoi, Claude Code), a headless Chromium (Playwright MCP
in Docker, wired into Claude Code and Codex), and places the dotfiles. Open a new shell afterwards.

Not included (set up by hand on each machine): SSH keys, `gh auth login`,
`claude` login, `codex` login, rclone config.

## Day to day

- Edit a tracked file: `chezmoi edit ~/.bashrc` (or edit in place, then `chezmoi re-add`)
- Track a new file: `chezmoi add ~/.somefile`
- Add a tool: `mise use -g <tool>@<version>` then `chezmoi re-add`
- Save: `chezmoi cd && git add -A && git commit -m "..." && git push`
- Pull updates on another box: `chezmoi update`
- Update all tools (Claude Code included; its own auto-updater is off): `mise up`
