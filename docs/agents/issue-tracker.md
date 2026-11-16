# Issue tracker: Gitea

Issues and specs for this repo live as issues on the self-hosted Gitea server at `http://srv-k16c-14.local:4343` (repo `badeand/PoormansConsole`). Use the `tea` CLI for all operations. `tea` infers the login and repo from `git remote -v` when run inside the clone; pass `--repo badeand/PoormansConsole` if it can't.

## Conventions

- **Create an issue**: `tea issues create -t "..." --description-file - <<'EOF' ... EOF` (heredoc for multi-line bodies). Add labels with `-L "label1,label2"`.
- **Read an issue**: `tea issues <number> --comments` (add `-o json` for machine-readable output).
- **List issues**: `tea issues list --state open -f index,title,labels,body` with `-L <label>` / `--state` filters as needed.
- **Make an issue a child of a parent**: Gitea has no sub-issues. Put `Part of #<parent>` on the first line of the child body, and add the child to a task list in the parent body.
- **Blocking**: Gitea's native **issue dependencies**. Add an edge with `tea api -X POST 'repos/{owner}/{repo}/issues/<child>/dependencies' -f owner=badeand -f repo=PoormansConsole -F index=<blocker>`. List blockers with `tea api 'repos/{owner}/{repo}/issues/<child>/dependencies'`. If dependencies are disabled on the repo, fall back to a `Blocked by: #<n>, #<n>` line at the top of the child body. A ticket is unblocked when every blocker is closed.
- **Count open blockers**: `tea api 'repos/{owner}/{repo}/issues/<n>/dependencies'` and count entries with `"state": "open"` (0 means startable).
- **Comment on an issue**: `tea comment <number> "..."`
- **Apply / remove labels**: `tea issues edit <number> --add-labels "..."` / `--remove-labels "..."`
- **Close**: post the explanation with `tea comment <number> "..."`, then `tea issues close <number>`.

File issues only into `badeand/PoormansConsole`. Never file into `mattpocock/skills` (the repo these skills come from).

## Pull requests as a triage surface

**PRs as a request surface: no.** _(Set to `yes` if this repo treats external PRs as feature requests; `/triage` reads this flag.)_

When set to `yes`, PRs run through the same labels and states as issues, using the `tea pulls` equivalents:

- **Read a PR**: `tea pulls <number>`; read its comments with `tea issues <number> --comments` (Gitea shares comments between issues and PRs).
- **List PRs for triage**: `tea pulls list --state open`.
- **Comment / label / close**: `tea comment`, `tea issues edit <n> --add-labels`/`--remove-labels` (works on PRs too), `tea pulls close`.

Gitea shares one number space across issues and PRs, so a bare `#42` may be either: resolve with `tea pulls 42` and fall back to `tea issues 42`.

## When a skill says "publish to the issue tracker"

Create a Gitea issue.

## When a skill says "fetch the relevant ticket"

Read it as in **Read an issue** above.

## Wayfinding operations

Used by `/wayfinder`. The **map** is a single issue with **child** issues as tickets.

- **Map**: a single issue labelled `wayfinder:map`, holding the Notes / Decisions-so-far / Fog body. `tea issues create -L wayfinder:map ...`.
- **Child ticket**: an issue with `Part of #<map>` on its first line, listed in a task list in the map body. Labels: `wayfinder:<type>` (`research`/`prototype`/`grilling`/`task`). Once claimed, the ticket is assigned to the driving dev.
- **Blocking**: see **Blocking** under Conventions.
- **Frontier query**: list the map's open children (from the map's task list), drop any with an open blocker (see **Count open blockers**, or an open issue in the `Blocked by` line) or an assignee; first in map order wins.
- **Claim**: `tea issues edit <n> --add-assignees badeand`, the session's first write.
- **Resolve**: `tea comment <n> "<answer>"`, then `tea issues close <n>`, then append a context pointer (gist + link) to the map's Decisions-so-far.

Create any missing `wayfinder:*` label first with `tea labels create --name ... --color ...`.
