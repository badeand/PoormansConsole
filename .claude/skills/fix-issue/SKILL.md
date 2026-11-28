---
name: fix-issue
description: "Fix a GitHub issue by id on a new branch. Usage: /fix-issue <id>"
disable-model-invocation: true
---

Fix the issue whose id the user passed. If no id was passed, ask for it.

The issue tracker is GitHub Issues on `badeand/PoormansConsole`, reached with the `gh` CLI (already logged in).

## 1. Read the issue

```sh
gh issue view <id> --json number,title,body,labels,comments
```

State the issue's title. Read the body and every comment.

Images in the body or comments are public URLs (`https://raw.githubusercontent.com/...` for issues migrated from Gitea, `https://github.com/user-attachments/...` for newer ones). Fetch each into the scratchpad directory and view it with Read:

```sh
curl -sL -o <scratchpad>/<name>.png '<image url>'
```

Done when you can state, in one or two sentences, the wrong behaviour and the expected behaviour. If the issue is too vague to state that, ask the user before going further.

## 2. Create the branch

The working tree must be clean; if it is not, stop and ask. Branch from `main`:

```sh
git fetch origin
git switch --no-track -c issue-<id>-<slug> origin/main
git push -u origin issue-<id>-<slug>
```

Keep `--no-track`: without it the new branch tracks `origin/main`, and a later plain `git push` fails because the upstream name doesn't match the branch name. The `git push -u` creates `origin/issue-<id>-<slug>` at `main`'s commit and makes it the branch's upstream. Done when `git status -sb` shows `## issue-<id>-<slug>...origin/issue-<id>-<slug>`.

`<slug>` is the issue title in lowercase kebab-case, ASCII only, at most ~5 words (`Console: GR meter stuck at zero` → `issue-1-console-gr-meter-stuck`).

## 3. Fix

Call the Skill tool with "diagnosing-bugs" for a bug, or "tdd" where a test seam exists. Done when the wrong behaviour from step 1 is gone, shown by a test, a script, or a run of the device, not by reading the diff.

The devices are generated. Edit the sources: the generators and templates (`wrappers/*/other/*.py`, `wrappers/*/other/*_template.js`, `PoormansConsole/other/*`), `PoormansConsole/profiles/*.json`, the shared strip builder `shared/strip.py`, and the hand-written `wrappers/*/code/cs_knob.js`, `cs_grmeter.js` and `cs_needlemeter.js`. Never edit the generated outputs (`*.amxd`, `patchers/*.maxpat`, `wrappers/SSL4KGE/code/ssl_map.js`, `wrappers/SSL4KB/code/ssl4kb_map.js`, `wrappers/SSLCS2/code/sslcs2_map.js`, `wrappers/FGStress/code/fgstress_map.js`, `wrappers/FG2A/code/fg2a_map.js`, `wrappers/FG401/code/fg401_map.js`, `wrappers/VTC/code/vtc_map.js`, `wrappers/FG116/code/fg116_map.js`, `wrappers/SSLBC2/code/sslbc2_map.js`, `wrappers/FGDyn/code/fgdyn_map.js`, `PoormansConsole/code/pmc_console.js`). Rebuild after every change. The strips come first when they changed, because the console reads them:

```sh
python3 wrappers/SSL4KGE/other/build_device.py
python3 wrappers/SSL4KB/other/build_device.py
python3 wrappers/SSLCS2/other/build_device.py
python3 wrappers/FGStress/other/build_device.py
python3 wrappers/FG2A/other/build_device.py
python3 wrappers/FG401/other/build_device.py
python3 wrappers/VTC/other/build_device.py
python3 wrappers/FG116/other/build_device.py
python3 wrappers/SSLBC2/other/build_device.py
python3 wrappers/FGDyn/other/build_device.py
python3 PoormansConsole/other/build_console.py
```

A clean build is the least you can show. The builds check parameter names and profiles, but the devices only run inside Live 12 with Max for Live, where you can't run them. When the fix can only be seen in Live, ask the user to load the rebuilt device and confirm, and say exactly what to check. Commit the rebuilt outputs together with the source change.

Commit to the issue branch with a message referencing the issue (`Fix #<id>: <title>`).

## 4. Comment on the issue

After the commit, add one comment to the issue so the tracker records the fix:

```sh
gh issue comment <id> --body "$(cat <<'EOF'
<comment body>
EOF
)"
```

### How to comment bugs

If the issue is labeled `bug`, the body is short Markdown with:

- **Branch:** `issue-<id>-<slug>` and the commit's short hash
- **Cause:** what made the wrong behaviour happen, in one or two sentences
- **Change:** what was changed, naming the main files
- **Verified:** how the fix was shown to work (test name, script, build, or check in Live)

Write for someone reading the issue later, not for the user in this session. Don't close the issue or change its labels.

### How to comment enhancements

If the issue is labeled `enhancement` (or has neither label), the body is short Markdown with:

- **Branch:** `issue-<id>-<slug>` and the commit's short hash
- **Motivation:** what should be improved in one or two sentences
- **Change:** what was changed, naming the main files
- **Verified:** how the change was shown to work (test name, script, build, or check in Live)

Write for someone reading the issue later, not for the user in this session. Don't close the issue or change its labels.

## 5. Hand back

Leave the branch unmerged, keep the fix commit local (the upstream branch from step 2 stays at `main`'s commit), and leave the issue open: the user checks both by hand. Report the branch name, what caused the issue, what changed, how you verified it, and that the issue has a comment. Remind the user that once they've checked it, `scripts/closeissue.sh` pushes the branch, closes the issue, merges it to `main` and deletes the branch.
