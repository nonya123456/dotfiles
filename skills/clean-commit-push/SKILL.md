---
name: clean-commit-push
description: Clean up the comments in the uncommitted diff with Comment Sicko, then commit and push. Use whenever the user asks to commit and push, push the work, or finish a task by pushing it, even if they don't mention comments. Prefer it over commit-push, which skips the comment pass.
allowed-tools: Bash(git *), Agent, Read, Edit, Skill
---

Invoke the `g` skill from this plugin (`dotfiles:g`), passing `$ARGUMENTS`, and follow it to the end. If skill invocation is unavailable, follow [g](../g/SKILL.md) directly with the user’s instructions. `g` is the short name for typing, and holds the steps so the two can't drift apart.

The user's request to commit and push is the same go-ahead as typing `/g`. If they asked only for a commit, use `dotfiles:commit` instead, since this one pushes.
