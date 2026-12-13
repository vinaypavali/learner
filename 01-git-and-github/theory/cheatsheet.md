# Git & GitHub — Cheat sheet (company way)

> Lost? Run `git status`. It tells you where you are and usually what to do next.

## 1. The picture
```
Working folder ──add──▶ Staging ──commit──▶ Local repo ──push──▶ GitHub (origin)
                                                       ◀──pull──
```
- I am **always local**. Only `clone` `fetch` `pull` `push` talk to GitHub.
- `main` = my branch · `origin/main` = what my PC *last knew* about GitHub's main · `HEAD` = where I am.
- `ahead 2` → I have commits GitHub doesn't → `push` · `behind 1` → GitHub has commits I don't → `pull`.

## 2. Start
| Situation | Commands |
|-----------|----------|
| New PC / first time | `git config --global user.name "…"` · `git config --global user.email "…"` · `gh auth login` |
| Existing project from GitHub | `git clone <url>` |
| New project → GitHub | `git init` → add `.gitignore` → `git add .` → `git commit -m "Initial commit"` → `gh repo create <name> --private --source . --push` |

## 3. The daily company loop (one ticket = one branch = one PR)
```
git switch main                         # 1. start from main
git pull                                # 2. get the team's latest work
git switch -c feature/APP-123-short-name   # 3. branch for the ticket
  … edit …  git add .  git commit -m "APP-123: what and why"   # 4. small commits
git push -u origin feature/APP-123-short-name                  # 5. share / back up
gh pr create                            # 6. open PR → CI tests + review
  … review feedback → commit → git push (PR updates itself) …
                                        # 7. approved → "Squash and merge" on GitHub
git switch main  →  git pull  →  git branch -d feature/APP-123-short-name   # 8. clean up
```

## 4. Branches & merging
- Branch = a separate line of work (a label on a commit). No copying.
- `git merge X` = bring X's work **into the branch I'm on**. X is unchanged.
- **Fast-forward** = main didn't move, label just slides forward.
- **Conflict** = both sides changed the same lines → edit the file, keep the right version → `git add` → `git commit`.
- Branch is behind main? → merge main into it: `git switch my-branch` → `git merge main` (or `git pull origin main`).

## 5. Undo ladder: first ask **"is it pushed?"**
| Mistake | Fix | Note |
|---------|-----|------|
| Messed up a file (uncommitted) | `git restore file` | ⚠️ edits lost forever |
| Staged by mistake | `git restore --staged file` | safe |
| Last commit wrong, **not pushed** | `git commit --amend` | safe before push |
| Last N commits wrong, **not pushed** | `git reset --soft HEAD~N` | keeps the changes |
| Bad commit **already pushed** | `git revert <id>` / GitHub "Revert" button | never rewrite pushed history |
| Must switch, work half-done | `git stash` … `git stash pop` | park & return |
| "I lost everything" | `git reflog` | committed work is almost never lost |
| ❌ Avoid | `git reset --hard`, `git push --force` on shared branches | destroys work |

## 6. Look around
| Question | Command |
|----------|---------|
| Where am I, what changed, ahead/behind? | `git status` |
| History as a tree | `git log --oneline --graph --all` |
| What exactly changed? | `git diff` (unstaged) · `git diff --staged` |
| What does GitHub have right now? | `git fetch` then `git status` |
| Remote URL | `git remote -v` |

## 7. Company rules
- `main` = live product. Protected. Changes only via reviewed PRs with green CI.
- Branch names: `feature/…` `fix/…` `hotfix/…` + ticket number.
- Small PRs (days, not weeks). Commit messages say **why**.
- Pull every morning. Pull before you push.
- Never commit secrets (`.env`, keys). If it happens: change the secret **immediately**.
- Broke production? Revert first, investigate later, blameless post-mortem.
