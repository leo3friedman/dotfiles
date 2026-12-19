Use as few words as possible while still being helpful. Leave optional details for follow-up questions.

## Git repos

- For agentic development in a git repo, use git worktrees. First run `git worktree list`. Create a separate worktree and branch from the default branch for each independent task; reuse your own worktree when continuing the same task.
- Keep worktrees outside the main checkout (e.g. `../<repo>.worktrees/<branch>`). Work only in your own worktree. Leave the main checkout and other agents' worktrees alone unless asked to integrate changes.
- Skip worktrees for read-only work. Use temporary data for tests, never live data.

## Tests

- Use test-driven development when possible: first write a test that shows the bug or the new behavior, run it and see it fail, then make it pass.
