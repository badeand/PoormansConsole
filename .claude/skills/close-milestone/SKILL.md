---
name: close-milestone
description: "Write release notes into a Gitea milestone from its issues, close it, and tag main with its name. Usage: /close-milestone <name>"
disable-model-invocation: true
---

Close the milestone whose name the user passed (e.g. `0.1.0`). If no name was passed, ask for it.

The issue tracker is Gitea at `http://srv-k16c-14.local:4343`, reached with the `tea` CLI (already logged in). Put temporary files in the scratchpad directory.

## 1. Find the milestone

```sh
tea api 'repos/{owner}/{repo}/milestones?state=all&limit=50' \
  | jq '.[] | select(.title == "<name>") | {id, title, state, description}'
```

If nothing matches, list the milestone titles and stop. If it is already closed, say so and ask whether to only rewrite its notes.

Done when you have the milestone's `id` and its current `description`.

## 2. Read its issues

```sh
tea milestones issues <name> --state all --limit 100 \
  --fields index,kind,title,state,labels,body --output json
```

If any issue or pull request is still open, list them and ask the user whether to close the milestone anyway or move them to another milestone first. Do nothing more until they answer.

Done when every closed item has been read, body included, so its notes line describes what changed and does not just repeat its title.

## 3. Write the notes

One line per closed issue, grouped by label, in the order Features, Fixes, Other:

```markdown
## Changes

### Features
- <what the user can now do> (#<index>)

### Fixes
- <what was broken, now fixed> (#<index>)

### Other
- … (#<index>)
```

- `bug` → Fixes; `enhancement` / `feature` → Features; everything else → Other. Leave out headings with no items.
- Write each line for someone reading the release, in plain past-tense terms ("Editors in presentation mode are no longer offset down and right"), not the raw issue title.
- Pull requests that only implement a listed issue are covered by that issue's line.
- If the current description has text, keep it and put the notes after it. Replace any earlier `## Changes` section instead of adding a second one.

Write the full new description to `<scratchpad>/milestone-<name>.md`.

## 4. Update and close

```sh
jq -n --rawfile d <scratchpad>/milestone-<name>.md '{description: $d}' > <scratchpad>/milestone-<name>.json
tea api -X PATCH 'repos/{owner}/{repo}/milestones/<id>' -d @<scratchpad>/milestone-<name>.json
tea milestones close <name>
```

Then check it:

```sh
tea api 'repos/{owner}/{repo}/milestones/<id>' | jq '{state, description}'
```

Done when it shows `state: "closed"` and the new description.

## 5. Tag the release

Tag the tip of `main` on the server with the milestone name, using the notes as the tag message. Creating it through the API tags `origin/main` whatever branch is checked out locally.

```sh
tea api 'repos/{owner}/{repo}/tags/<name>' | jq -r '.name // empty'
```

If that prints the name, the tag already exists: say which commit it points at and leave it as it is. Otherwise:

```sh
jq -n --arg t <name> --rawfile m <scratchpad>/milestone-<name>.md \
  '{tag_name: $t, target: "main", message: $m}' > <scratchpad>/tag-<name>.json
tea api -X POST 'repos/{owner}/{repo}/tags' -d @<scratchpad>/tag-<name>.json | jq '{name, commit: .commit.sha}'
git fetch --tags origin
```

Done when `git rev-parse <name>^{commit}` equals `git rev-parse origin/main`.

## 6. Hand back

Report that the milestone is closed, the tag name and the short hash it points at, and show the notes as written.
