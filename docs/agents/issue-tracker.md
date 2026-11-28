# Issue tracker: GitHub

Issues and specs for this repo live as GitHub Issues on `badeand/PoormansConsole`. Use the `gh` CLI for all operations. `gh` infers the repo from `git remote -v` when run inside the clone; pass `--repo badeand/PoormansConsole` if it can't.

Issues #1–#47 were migrated from the old self-hosted Gitea tracker with their numbers unchanged. Their images live on the `issue-attachments` branch.

## Conventions

- **Create an issue**: `gh issue create --title "..." --body-file - <<'EOF' ... EOF` (heredoc for multi-line bodies). Add labels with `--label "label1,label2"`.
- **Read an issue**: `gh issue view <number> --comments` (add `--json number,title,body,labels,comments` for machine-readable output).
- **List issues**: `gh issue list --state open --json number,title,labels,body` with `--label <label>` / `--state` filters as needed.
- **Make an issue a child of a parent**: use GitHub's native sub-issues: `gh api -X POST repos/{owner}/{repo}/issues/<parent>/sub_issues -F sub_issue_id=<child's id>` (the child's `id`, not its number: `gh api repos/{owner}/{repo}/issues/<child> --jq .id`). Also put `Part of #<parent>` on the first line of the child body.
- **Blocking**: GitHub's native issue dependencies. Add an edge with `gh api -X POST repos/{owner}/{repo}/issues/<child>/dependencies/blocked_by -F issue_id=<blocker's id>`. List blockers with `gh api repos/{owner}/{repo}/issues/<child>/dependencies/blocked_by`. If that API isn't available, fall back to a `Blocked by: #<n>, #<n>` line at the top of the child body. A ticket is unblocked when every blocker is closed.
- **Count open blockers**: `gh api repos/{owner}/{repo}/issues/<n>/dependencies/blocked_by --jq '[.[] | select(.state == "open")] | length'` (0 means startable).
- **Comment on an issue**: `gh issue comment <number> --body "..."`
- **Apply / remove labels**: `gh issue edit <number> --add-label "..."` / `--remove-label "..."`
- **Close**: `gh issue close <number> --comment "..."`.

File issues only into `badeand/PoormansConsole`. Never file into `mattpocock/skills` (the repo these skills come from).

## Pull requests as a triage surface

**PRs as a request surface: no.** _(Set to `yes` if this repo treats external PRs as feature requests; `/triage` reads this flag.)_

When set to `yes`, PRs run through the same labels and states as issues, using the `gh pr` equivalents:

- **Read a PR**: `gh pr view <number> --comments`.
- **List PRs for triage**: `gh pr list --state open`.
- **Comment / label / close**: `gh pr comment`, `gh pr edit <n> --add-label`/`--remove-label`, `gh pr close`.

GitHub shares one number space across issues and PRs, so a bare `#42` may be either: resolve with `gh pr view 42` and fall back to `gh issue view 42`.

## When a skill says "publish to the issue tracker"

Create a GitHub issue.

## When a skill says "fetch the relevant ticket"

Read it as in **Read an issue** above.

## Wayfinding operations

Used by `/wayfinder`. The **map** is a single issue with **child** issues as tickets.

- **Map**: a single issue labelled `wayfinder:map`, holding the Notes / Decisions-so-far / Fog body. `gh issue create --label wayfinder:map ...`.
- **Child ticket**: a sub-issue of the map (see **Make an issue a child of a parent**), with `Part of #<map>` on its first line. Labels: `wayfinder:<type>` (`research`/`prototype`/`grilling`/`task`). Once claimed, the ticket is assigned to the driving dev.
- **Blocking**: see **Blocking** under Conventions.
- **Frontier query**: list the map's open sub-issues (`gh api repos/{owner}/{repo}/issues/<map>/sub_issues`), drop any with an open blocker (see **Count open blockers**, or an open issue in the `Blocked by` line) or an assignee; first in map order wins.
- **Claim**: `gh issue edit <n> --add-assignee badeand`, the session's first write.
- **Resolve**: `gh issue close <n> --comment "<answer>"`, then append a context pointer (gist + link) to the map's Decisions-so-far.

Create any missing `wayfinder:*` label first with `gh label create <name> --color <hex>`.
