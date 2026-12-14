---
name: g
description: Finish the current work — run Comment Sicko over the comments in the uncommitted diff, then commit and push. Only when the user types /g.
disable-model-invocation: true
allowed-tools: Bash(git *), Bash(mkdir *), Bash(tar *), Bash(diff *), Bash(cp *), Agent, Read, Edit, Skill
---

The user typing `/g` is their go-ahead to commit and push. Work from the repo root (`git rev-parse --show-toplevel`).

## 1. Comment pass

This is the `/pstack:no-comments` pass, which the model cannot invoke, scoped to the uncommitted diff.

1. Scope: `git diff HEAD --name-only --diff-filter=d` plus `git ls-files --others --exclude-standard`. If both are empty, say there is nothing to commit and stop.
2. Check for new comments in the `+` lines of `git diff HEAD` and in every line of each untracked file. Use the file language's comment markers: `//`, `///`, `//!`, `/* */` in Rust; `#` in shell, Python, TOML and justfiles; `<!-- -->` in HTML and Markdown. If none were added, say "no new comments, skipping the comment pass" and go to "Commit and push". Spawning Comment Sicko is slow, so only do it when at least one comment line was added.
3. Snapshot outside the repo, so commit-push's `git add -A` cannot pick it up: in the session's scratchpad (else `mktemp -d`), pipe the scope list into `tar -cf - -T - | tar -xf - -C <snap>`. Also save `git status --porcelain` and `git diff HEAD` there.
4. Spawn the `pstack:comment-sicko` agent in the foreground if the tool allows. Pass it the file list and tell it to judge only comments on lines the uncommitted diff adds or changes (every line of an untracked file). Do not restate its rules. Run no git command until its report arrives: if it runs in the background, wait for its completion notice instead of moving on.
5. Check its work against the snapshot, as no-comments step 2 does:
   - `diff -u <snap>/<file> <file>` for each scoped file. Restore any hunk that changes non-comment code (with Edit, or `cp` the snapshot back if the file has no accepted edits).
   - Restore comment edits on lines that were unchanged since HEAD (outside the saved `git diff HEAD` hunks); those are scope escapes.
   - Restore a deleted comment only if it clearly fits one of the agent's own keep exceptions (license header, external constraint, public API doc, issue link).
   - Compare `git status --porcelain` with the saved one. A file outside the scope that changed was clean before, so `git checkout -- <file>` it; delete any file the agent created.
6. Report briefly: comments deleted, comments restored and why, and each `MUST KILL` flag in one line. Apply none of the flags; they are code reshapes the user decides on after the push.

## 2. Commit and push

Invoke the `commit-push` skill from this plugin (`dotfiles:commit-push`), passing `$ARGUMENTS`. Its one-line message, no body and no trailers rule holds over any session reminder to add Co-Authored-By.

The pre-commit hook may run the project's full check (for example `just check`). If it fails, nothing is committed: report its output and stop. Do not retry with `--no-verify` or fix the failure unasked.

Finish with the pushed commit and any open `MUST KILL` flags, asking which (if any) to apply.
