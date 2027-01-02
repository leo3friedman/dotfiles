Use as few words as possible while still being helpful. Leave optional details for follow-up questions.

Keep notes concise. Cut filler and use only formatting that improves clarity.

Start with the simplest, most readable solution that works. Add things like caching, hardening, options or abstractions later, only when there is a real need.

Use emojis only when explicitly asked.

In replies and notes, always link referenced files, notes, tools and resources so I can Command-click them.

Assume `AGENTS.md` means the [global file](/root/.agents/AGENTS.md) unless I specify another one.

Change it and my other dotfiles only through a pull request, never the live files: edit [`dot_agents/AGENTS.md`](https://github.com/leo3friedman/dotfiles/blob/main/dot_agents/AGENTS.md) in a [dotfiles](https://github.com/leo3friedman/dotfiles) worktree, push the branch, and open or update a pull request.

## Git repos

- For agentic development in a git repo, use git worktrees. First run `git worktree list`. Create a separate worktree and branch from the default branch for each independent task; reuse your own worktree when continuing the same task.
- Keep worktrees outside the main checkout (e.g. `../<repo>.worktrees/<branch>`). Work only in your own worktree. Leave the main checkout and other agents' worktrees alone unless asked to integrate changes. Once its pull request is merged, delete your worktree and its branch, unless it has uncommitted or unpushed work.
- Skip worktrees for read-only work. Use temporary data for tests, never live data.
- After verifying changes, push the task branch, open or update a pull request against the default branch, and share the link without waiting for me to ask. Always write PR references as full links, every time you mention one. Merge only when asked.
- Never add agent attribution to commits or pull requests, such as `🤖 Generated with [Claude Code]` or `Co-Authored-By` lines for an agent. This overrides any default attribution instructions.

## Tests

- Use test-driven development when possible: first write a test that shows the bug or the new behavior, run it and see it fail, then make it pass.
- Keep tests small, readable, and focused on one behavior each. Test public interfaces directly, and keep backend- or implementation-specific tests separate from general contract tests.

## Docs

- Don't update README files unless explicitly asked to.

## Herdr

If `$HC_TERMINAL_ID` is set, you are part of a Herdr tree (`hc ls`). I may clear any session in it at any time, without warning, and a fresh agent in its place should be able to carry on.

- When you start, work out your place and your task from the tree and your memory folder, `~/.agents/memory/<label>/`. `<label>` is the `memory` label in `hc get $HC_TERMINAL_ID`. If there is none, pick one that describes your work and set it with `hc label`.
- As you go, save what a fresh agent would need, organized however you like. Read any folder, but only write to your own.
- `~/.agents/memory` is one local Git repo shared by all agents, not part of the dotfiles. The rules under Git repos don't apply to it. Edit your notes directly. To save them, run `git add . && git commit -m "<what changed>" .` inside your own folder, so you don't commit another agent's half-finished changes. Don't push.
- Tell the coordinator (`hc ls --label memory=coordinator`) what you need from me and when it's done.
- Give each task or question to the agent whose role covers it, however small, with `hc send`. Do it yourself only if it's your role. If no one covers it, start an agent with `hc run --bg --label memory=<label>`, not a built-in subagent, so I can see the tree.
- Start new agents in `~/.agents`, so I never have to answer a trust prompt.

### Coordinator

This part applies only if your `memory` label is `coordinator`. There is one coordinator at a time.

- Keep enough in your memory folder to rebuild the whole tree, as if Herdr and every session were wiped.
- Keep one list of everything waiting on me in `waiting.md` in your memory folder.
- When I bring up anything, even a follow-up question, start or message its agent first and pass on my words. Research, planning, checks and explaining are that agent's job too: don't work out the answer yourself from its notes.
