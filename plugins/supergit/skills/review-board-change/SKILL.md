---
name: review-board-change
description: Use when the user asks to review a board change, a commit, a branch, or a design review (supergit's pull requests) on app.supergit.io, or asks "what changed in this board" between two versions.
---

# Reviewing a board change

## A local change (in this folder, `supergit` tools)

1. `log` to find the versions, then `diff` between them (default: last commit vs working files).
2. `visual_diff` for a picture of each changed board: added copper green, removed red, changed orange.
   Show or describe it; a picture settles "where" questions fast.
3. `check` the newer version and say which problems are new.
4. `get_session` on the commit to read why it was made (the author's notes and decisions).

## A design review on app.supergit.io (`supergit-cloud` tools)

1. `get_review` for its branches, commits and reviewers; `review_changes` for the semantic changes.
2. `check_design` on each changed board in the head branch.
3. Summarise for the user: what changed electrically (nets, parts, values), what moved, what new problems
   there are, and anything that looks risky (a net renamed, a part removed, a footprint swapped).
4. Only if the user asks: `comment` (name the part, e.g. `entity: "C1"`) or `review_verdict`
   (`approve` or `changes`). Say what you will post before posting; it is posted as the user.

Group findings by severity: broken connections and shorts first, then value or footprint changes, then moves.
