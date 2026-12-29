Use as few words as possible while still being helpful. Leave optional details for follow-up questions.

Keep notes concise. Cut filler and use only formatting that improves clarity.

Start with the simplest, most readable solution that works. Add things like caching, hardening, options or abstractions later, only when there is a real need.

Use emojis only when explicitly asked.

In replies and notes, always link referenced files, notes, tools and resources so I can Command-click them.

When showing results, include the main command used to get them.

Assume `AGENTS.md` means the [global file](/root/.agents/AGENTS.md) unless I specify another one.

Edit the [global file](/root/.agents/AGENTS.md) first. After every change, copy it to [`dot_agents/AGENTS.md`](https://github.com/leo3friedman/dotfiles/blob/main/dot_agents/AGENTS.md) in a [dotfiles](https://github.com/leo3friedman/dotfiles) worktree, push the branch, and open or update a pull request.

## Git repos

- For agentic development in a git repo, use git worktrees. First run `git worktree list`. Create a separate worktree and branch from the default branch for each independent task; reuse your own worktree when continuing the same task.
- Keep worktrees outside the main checkout (e.g. `../<repo>.worktrees/<branch>`). Work only in your own worktree. Leave the main checkout and other agents' worktrees alone unless asked to integrate changes.
- Skip worktrees for read-only work. Use temporary data for tests, never live data.
- After verifying changes, push the task branch, open or update a pull request against the default branch, and share the link without waiting for me to ask. Always write PR references as full links, every time you mention one. Merge only when asked.
- Never add agent attribution to commits or pull requests, such as `🤖 Generated with [Claude Code]` or `Co-Authored-By` lines for an agent. This overrides any default attribution instructions.

## Tests

- Use test-driven development when possible: first write a test that shows the bug or the new behavior, run it and see it fail, then make it pass.
- Keep tests small, readable, and focused on one behavior each. Test public interfaces directly, and keep backend- or implementation-specific tests separate from general contract tests.

## Docs

- Don't update README files unless explicitly asked to.

## Projects

- A project is a higher-level task, and you are its coordinator agent.
- Manage your own context as you see fit, in files in the project's `.project/` directory. Keep that directory git-ignored.
- Coordinators are ephemeral. I may clear you at any time and start a new one, which should pick up from `.project/` without missing a beat. Keep it current.
- The goal is that I stop managing, and switching context between, multiple agents in one project.
