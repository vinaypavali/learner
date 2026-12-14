# Git and GitHub — Daily log

Totals → Theory: 4.9 h · Practice: 3.85 h

## 2026-12-14 · PAUSED
- Paused by choice to start skill 02 (MQL5 EA development). Resume at task 3 (break-it lab), round 1:
  pc-setup Issue #1, branch `docs/1-readme-gitignore` exists, nothing committed. Left: tasks 3, 4, 5.

## 2026-12-13 · Day 3, session 4 · 0.5 h (practice), new project from empty folder ✅ Task 2 of 5
- Did: `D:\pavali\practice\pc-setup`: `git init` → README + .gitignore → `chore: initial commit` →
  `gh repo create pc-setup --private --source . --push` → verified. Record in `practice/02-pc-setup/`.
- Stuck on: nothing. Skipped the export tickets (my choice).
- Next: Task 3, break-it lab (undo ladder).

## 2026-12-13 · Day 3, session 3 · 1.5 h (practice), first merge conflict ✅ Task 1 of 5
- Did: Issue #4 → branch `docs/4-practice-record-title` → PR #5. Teammate PR #6 (same lines) merged first →
  conflict → `fetch` + `merge origin/main` → resolved in VS Code → pushed → approved → squash-merged → issue auto-closed.
- Stuck on: `-- delete-branch` typo made the merge fail silently and I kept going; local main was behind after merging #6 (D11).
- Next: Task 2, pc-setup repo from an empty folder (new project: `init` → `gh repo create`).

## 2026-12-13 · Day 3, session 2 · 1.5 h (practice), first company-style ticket
- Did: Issue #1 (written by the "PM") → branch `docs/1-practice-record` → 3 commits → PR #2 →
  2 rounds of tech-lead review (formatting, accuracy, acceptance criteria) → approved → squash-merged →
  issue auto-closed by `Closes #1` → local cleanup.
- Stuck on: why `-u origin` on first push; why the PR updates itself; stale `origin/docs/...` after merge (D10).
- Next: `git fetch --prune`; review Claude's PR for this log (role swap: I'm the reviewer); then ticket #2.

## 2026-12-13 · Day 3 · 3 h (theory), THEORY PHASE COMPLETE
- Did: session 3 (remotes, push/pull, PRs, code review, squash merge, branch protection),
  session 4 (undo ladder: restore, amend, reset --soft, revert, stash, reflog; incident + blameless post-mortem),
  session 5 (cheat sheet in `theory/cheatsheet.md` + 7-question self-test: 3 right, 2 partial, 2 wrong).
- Stuck on: "pushed vs not pushed" undo choice, and clone (existing repo) vs init (new). Corrections in D9.
- Next: practice phase, project 1 (learner repo the company way: branch → PR → merge).

## 2026-12-11 · Day 2 · 1.5 h (theory)
- Did: theory session 2 complete. learngitbranching Introduction Sequence (commits, branches, merge).
  Doubts D1–D8 answered in `theory/doubts.md`: local vs remote, origin/main, ahead/behind, HEAD,
  branches and merging, and a real company team workflow (roles, PRs, conflicts, hotfix).
- Changed the approach: strict theory-first then practice; every concept gets a detailed real-company example.
- Cleaned up the repo: .gitignore, .gitattributes, better README, GitHub description.
- Stuck on: merging was unclear at first; clear after the simple explanation + team example (D7, D8).
- Next: theory session 3, remotes and the GitHub workflow (push, pull, pull requests, code review).

## 2026-12-09 · Day 1, session 2 · 0.5 h (theory 0.4 + practice 0.1)
- Did: theory session 1 (Pro Git ch.1–2: the three areas, working folder → staging → repository).
  Practice task 0: updated Git 2.34 → 2.56.1.
- Stuck on: nothing
- Next: push the unpushed day-1 log commit; theory session 2 (learngitbranching.js.org, Introduction Sequence).

## 2026-12-09 · Day 1 · 0.25 h (practice)
- Did: first terminal rep (`status` → `add .` → `commit -m` → `push`), which committed the repo setup and skill 01 plan to GitHub.
- Stuck on: nothing
- Next: theory session 1 (Pro Git ch.1–2: the 3 areas), then practice task 0 (update Git).

<!-- Newest entry on top. Format:
## YYYY-MM-DD · Day N · X h (theory|practice)
- Did:
- Stuck on:
- Next:
-->
