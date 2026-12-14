# Git and GitHub — Plan

Started: 2026-12-07 · Status: **paused 2026-12-14** (resume at task 3 round 1: pc-setup branch `docs/1-readme-gitignore`, nothing committed yet) · Theory budget: 6 hrs (+14 hrs practice = 20)

## Why I'm learning this
- So that any day, even a year from now, I can sit at my PC and take a project from an empty folder
  to GitHub entirely from the terminal, then keep working on it safely (branches, PRs, undo mistakes).
- Every other skill in this repo is tracked with git, so this skill pays off from day 1.

## Target performance level ("good enough")
**Cold-start test:** from a blank folder, with no notes, in ≤ 15 min:
create a project → .gitignore → commit → create GitHub repo + push (`gh`) → branch → change →
PR → merge → pull back to main → delete branch. Plus: resolve a merge conflict and undo a bad commit.

## 80/20 breakdown
| # | Core sub-skill (the 20%) | Why it matters | Theory hrs |
|---|--------------------------|----------------|-----------:|
| 1 | Mental model: working dir → staging → commit → local repo → remote | Every command makes sense once this clicks | 1 |
| 2 | Daily loop: `status` `add` `commit` `diff` `log` `push` `pull` | 90% of all daily git use | 1 |
| 3 | Start / get a project: `init`, `.gitignore`, `gh repo create --source . --push`, `clone` | The "a year later" scenario | 0.5 |
| 4 | Branches: `switch -c`, `merge`, `branch -d`, merge conflicts | Safe experiments, real teamwork | 1.5 |
| 5 | GitHub flow with `gh`: push branch → `gh pr create` → `gh pr merge` | How work is actually shipped | 1 |
| 6 | Undo & rescue: `restore`, `commit --amend`, `reset --soft`, `revert`, `stash` | Removes fear of breaking things | 1 |
| 7 | New-PC setup: `git config`, `gh auth login`, credentials | Day-one setup a year later | (in practice) |

Skipped on purpose (not in the 20%): interactive rebase, cherry-pick, submodules, hooks, git internals,
GitHub Actions, git-flow branching models, SSH/GPG signing. Learn them only if a real project demands it.

## Theory schedule (Phase 1: finish all of these before any practice)
| Session | Topic | Resource | Hrs | Done |
|---------|-------|----------|----:|:----:|
| 1 | What is version control, the 3 areas, first commits | [Pro Git ch.1–2](https://git-scm.com/book/en/v2) (skim) | 1.5 | ✅ 2026-12-09 |
| 2 | Branching & merging visually | [learngitbranching.js.org](https://learngitbranching.js.org) — "Introduction Sequence" | 1.5 | ✅ 2026-12-11 |
| 3 | Remotes, push/pull, GitHub flow | [GitHub flow docs](https://docs.github.com/en/get-started/using-github/github-flow) + `gh help pr` | 1 | ✅ 2026-12-12 |
| 4 | Undoing things | [Pro Git 2.4 Undoing Things](https://git-scm.com/book/en/v2/Git-Basics-Undoing-Things) | 1 | ✅ 2026-12-12 |
| 5 | Write my own cheat sheet in `theory/cheatsheet.md` | My own words | 1 | ✅ 2026-12-13 |

## Practice projects (Phase 2: starts only after all theory is done)
| # | Project | What it solves for me | Status |
|---|---------|-----------------------|--------|
| 0 | Update Git (`winget upgrade Git.Git`), check `git config --global --list` | Modern git, correct identity | done ✅ |
| 1 | **This learner repo**: commit + push every study session from the terminal | Daily reps of the core loop | todo |
| 2 | **pc-setup repo** from scratch: notes on my PC setup, git config, PowerShell profile → GitHub | My "a year later" recovery kit | done ✅ (bootstrap only) |
| 3 | **Branch + PR habit**: every new skill/project in this repo goes on a branch → PR → merge via `gh` | Real GitHub flow practice | in progress: PRs #2, #5 (conflict) merged |
| 4 | **Break-it lab** (`D:\pavali\practice\break-it-lab`): cause conflicts, bad commits, lost changes, then recover | Confidence with undo | todo |
| 5 | **Fresh-PC drill**: clone my repos into a new folder as if on a new machine, continue work | Proves I can come back anytime | todo |
| 6 | **Cold-start test** (timed, no notes) | Final exam | todo |

## Finish line (remaining tasks)
| Task | Status |
|------|--------|
| 1. Merge conflict (Issue #4) | ✅ 2026-12-13 |
| 2. pc-setup repo: new project from empty folder | ✅ 2026-12-13 |
| 3. Break-it lab: undo ladder | todo |
| 4. Fresh-PC drill: clone and continue | todo |
| 5. Cold-start test (≤ 15 min, no notes) | todo |

## Done when
- [x] Theory phase complete (4.9 of 6 h, 2026-12-13)
- [ ] Projects 0–5 done
- [ ] Cold-start test passed in ≤ 15 min
