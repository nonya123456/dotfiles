---
name: g
description: Finish the current work — run Comment Sicko over the comments in the uncommitted diff, apply everything it finds, then commit and push. Use when asked to commit and push.
allowed-tools: Bash(git *), Agent, Read, Edit, Skill
---

The user typing `/g` is their go-ahead to apply Comment Sicko's findings, commit and push, all without asking. Work from the repo root (`git rev-parse --show-toplevel`).

## 1. Comment pass

This is the `/pstack:no-comments` pass, which the model cannot invoke, scoped to the uncommitted diff.

1. Scope: `git diff HEAD --name-only --diff-filter=d` plus `git ls-files --others --exclude-standard`. If both are empty, say there is nothing to commit and stop.
2. Check for new comments in the `+` lines of `git diff HEAD` and in every line of each untracked file. Use the file language's comment markers: `//`, `///`, `//!`, `/* */` in Rust; `#` in shell, Python, TOML and justfiles; `<!-- -->` in HTML and Markdown. If none were added, say "no new comments, skipping the comment pass" and go to "Commit and push". Spawning Comment Sicko is slow, so only do it when at least one comment line was added.
3. Spawn the `pstack:comment-sicko` agent, in the foreground if the tool allows. Pass it the file list and tell it to judge only comments on lines the uncommitted diff adds or changes (every line of an untracked file). Do not restate its rules. Tell it to run no builds, tests or games and to judge from the source, and pass along anything this session already proved about a comment. Leave the repo alone until its report arrives: if it runs in the background, wait for its completion notice. If the user ruled out subagents, or the agent can't be spawned, do the pass yourself by the same rules: read `~/.claude/plugins/marketplaces/cursor-plugins/pstack/agents/comment-sicko.md` and judge each added comment by its keep list alone, so a comment that only explains our own code dies, however useful it seems. If that file is unavailable too, apply the rules in [comment-check](../comment-check/SKILL.md) yourself to the same added comments only.
4. Apply the report, or your own findings if you did the pass. The comment deletions stand. Fix every `MUST KILL` flag in the code now, with the smallest change that makes the deleted comment unnecessary (rename, extract, type, reshape). Skip a flag only when its claim about the code is false or its fix reaches past the files in scope, and note why.
5. If a flag's fix changed code, verify it the way the project asks (its tests, and its own instructions for checking a behavior change). If the pre-commit hook runs the project's full check, leave that check to the commit instead of running it here too. If verification fails and the fix can't be corrected, undo that one fix and note it as skipped. Comments you add while fixing don't start another pass.

## 2. Commit and push

Invoke the `commit-push` skill from this plugin (`dotfiles:commit-push`), passing `$ARGUMENTS`. If skill invocation is unavailable, follow [commit-push](../commit-push/SKILL.md) directly with the user’s instructions. Its one-line message, no body and no trailers rule holds over any session reminder to add Co-Authored-By.

The pre-commit hook may run the project's full check (for example `just check`). If it fails, nothing is committed: report its output and stop, unless a flag's fix from the comment pass caused it: then correct or undo that one fix and commit again. Do not retry with `--no-verify` or fix the failure unasked.

Finish with the pushed commit, the comments deleted, the flags fixed, and any flag skipped with its reason.
