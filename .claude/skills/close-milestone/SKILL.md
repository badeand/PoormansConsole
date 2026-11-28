---
name: close-milestone
description: "Write release notes into a GitHub milestone from its issues, update the user manual, close the milestone, tag main and publish a release with the dist zip. Usage: /close-milestone <name>"
disable-model-invocation: true
---

Close the milestone whose name the user passed (e.g. `0.1.0`). If no name was passed, ask for it.

The issue tracker is GitHub Issues on `badeand/PoormansConsole`, reached with the `gh` CLI (already logged in). Put temporary files in the scratchpad directory.

## 1. Find the milestone

```sh
gh api 'repos/{owner}/{repo}/milestones?state=all&per_page=100' \
  --jq '.[] | select(.title == "<name>") | {number, title, state, description}'
```

If nothing matches, list the milestone titles and stop. If it is already closed, say so and ask whether to only rewrite its notes.

Done when you have the milestone's `number` and its current `description`.

## 2. Read its issues

```sh
gh issue list --milestone <name> --state all --limit 200 \
  --json number,title,state,labels,body
gh pr list --search 'milestone:"<name>"' --state all --limit 200 --json number,title,state
```

If any issue or pull request is still open, list them and ask the user whether to close the milestone anyway or move them to another milestone first. Do nothing more until they answer.

Done when every closed item has been read, body included, so its notes line describes what changed and does not just repeat its title.

## 3. Write the notes

One line per closed issue, grouped by label, in the order Features, Fixes, Other:

```markdown
## Changes

### Features
- <what the user can now do> (#<number>)

### Fixes
- <what was broken, now fixed> (#<number>)

### Other
- … (#<number>)
```

- `bug` → Fixes; `enhancement` / `feature` → Features; everything else → Other. Leave out headings with no items.
- Write each line for someone reading the release, in plain past-tense terms ("Editors in presentation mode are no longer offset down and right"), not the raw issue title.
- Pull requests that only implement a listed issue are covered by that issue's line.
- If the current description has text, keep it and put the notes after it. Replace any earlier `## Changes` section instead of adding a second one.

Write the full new description to `<scratchpad>/milestone-<name>.md`.

## 4. Update the user manual

The manual is [docs/manual/README.md](../../../docs/manual/README.md), written by hand for musicians using the devices in Live. The tag in step 6 must include this commit, so do this step before closing and tagging.

1. **New functionality.** For each Features line, and each Fixes line that changes behaviour the manual describes, edit the section that covers it: add or correct the explanation, the Contents list, the intro's device list, and any Troubleshooting row the change makes stale. Write in the manual's existing voice and terms. A new wrapper gets its own `###` section under "The wrappers", like the others.
2. **Summary of changes.** Keep a `## Changes` section as the manual's last section, after Troubleshooting and before the closing `---` note about pictures, and listed last in Contents. Add a `### <name>` subsection at its top (newest first) holding the notes' Features / Fixes / Other lists from step 3, as `####` headings, with the `(#<number>)` references dropped. If a `### <name>` subsection already exists, replace it.
3. **Rebuild.** If a change alters what `docs/manual/*.png` shows, run `python3 scripts/build_manual.py`. Then always run `scripts/build_pdf.sh` so `dist/PoormansConsole-UserDocumentation.pdf` carries the new manual.
4. **Commit.** Be on `main` with `origin/main` pulled; if on another branch, stop and ask. Commit the manual, its pictures and the PDF with the message `Manual for <name>`, and push to `origin main`.

Done when every Features line is reflected in the manual (or you have told the user why one isn't), the `### <name>` changes subsection is in place, and `git rev-parse HEAD` equals `git rev-parse origin/main`.

## 5. Update and close

```sh
jq -n --rawfile d <scratchpad>/milestone-<name>.md '{description: $d, state: "closed"}' > <scratchpad>/milestone-<name>.json
gh api -X PATCH 'repos/{owner}/{repo}/milestones/<number>' --input <scratchpad>/milestone-<name>.json
```

Then check it:

```sh
gh api 'repos/{owner}/{repo}/milestones/<number>' --jq '{state, description}'
```

Done when it shows `state: "closed"` and the new description.

## 6. Tag the release

Tag the tip of `origin/main` with the milestone name, as an annotated tag carrying the notes as its message, and push it. Tag `origin/main` explicitly so the tag is right whatever branch is checked out locally.

```sh
git fetch origin
git ls-remote --tags origin <name>
```

If that prints a line, the tag already exists: say which commit it points at and leave it as it is. Otherwise:

```sh
git tag -a <name> origin/main -F <scratchpad>/milestone-<name>.md
git push origin <name>
```

Done when `git rev-parse <name>^{commit}` equals `git rev-parse origin/main`.

## 7. Publish the release

Zip the contents of `dist/` (the `PoormansConsole/` device folder and the user documentation PDF), leaving out Finder litter:

```sh
rm -f <scratchpad>/PoormansConsole-<name>.zip
(cd dist && zip -r -X <scratchpad>/PoormansConsole-<name>.zip . -x '.DS_Store' '*/.DS_Store')
unzip -l <scratchpad>/PoormansConsole-<name>.zip
```

Check the listing holds every `.amxd` in `dist/PoormansConsole/` and the PDF.

```sh
gh release view <name> --json tagName --jq .tagName 2>/dev/null
```

If that prints the name, a release already exists: say so and ask whether to replace its zip. Otherwise:

```sh
gh release create <name> --verify-tag --title <name> \
  --notes-file <scratchpad>/milestone-<name>.md \
  <scratchpad>/PoormansConsole-<name>.zip
```

Done when `gh release view <name> --json tagName,assets --jq '{tagName, assets: [.assets[].name]}'` shows the tag and `PoormansConsole-<name>.zip`.

## 8. Hand back

Report that the milestone is closed, the tag name and the short hash it points at, the release link, which manual sections you changed, and show the notes as written.
