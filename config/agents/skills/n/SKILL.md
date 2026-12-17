---
name: n
description: Start a new task with arc (arcturus): a herdr-app space with an agent working on it, tracked on the kanban board. Use when the user types /n or asks to start, hand off or spin up a task in a new space.
---

`arc` runs tasks on herdr-app: one task = one space. Its status comes from the agents in the space (Blocked / Working / In Review), and it is Done when its exit conditions pass, or when the user marks it Done if it has none.

From the user's request, choose these yourself and ask only when something is really unclear:

- **title**: short, written the way the user would say it ("fix login redirect")
- **folder**: the repository to work in (absolute path, `~` works). Default: the current directory.
- **worktree branch**: give one when the work changes code in a git repo, so it does not collide with other work there (`fix-login-redirect`)
- **agent**: `claude` unless the user names another
- **prompt**: the first message to the agent. It must stand on its own: what to do, where, and what "finished" means. Add context from this conversation that the agent cannot see.
- **exit conditions**:
  - `--pr-merged` when the work ends in a PR. The agent is told to run `arc pr add <url>`.
  - `--cmd "CMD"` when a command decides it (e.g. `npm test`). It runs in the task's folder and must exit 0.
  - none: the user marks it Done.

```sh
arc new "<title>" --folder <dir> [--worktree <branch>] --agent claude --prompt "<prompt>" [--pr-merged] [--cmd "<cmd>"]... [--no-focus]
```

Pass `--no-focus` unless the user wants to switch to the new space. After it starts, tell the user the task id and title in one line.

Other commands:

- `arc adopt "<title>" [conditions]`: make the space you are running in a task
- `arc ls`, `arc show <task>`: tasks and their status
- `arc pr add <url>`: record a PR you opened on this space's task
- `arc cond add <task> --cmd "..." | --pr-merged`, `arc done <task>`

While a task has PRs, the daemon watches their CI: on a failure, once the agents are done, it starts an agent in a new tab of the space to fix it.
