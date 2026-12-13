# Doubts — Git and GitHub

Every question I get stuck on goes here, with the answer in plain words.
Newest at the bottom. Format: **Q** → short answer → example from my own repo.

---

## D1 · What are "local" and "remote"? Where am I right now?

**Local** = the repo on **my PC**. It lives in the hidden `.git` folder inside `D:\pavali\learner`.
It contains the *entire* history: every commit, every branch. It works with no internet.

**Remote** = another copy of the same repo, somewhere else. For me: **GitHub**
(`https://github.com/vinaypavali/learner.git`). It's a backup and a place to share.

> **I am always local.** Every git command in my terminal runs on my PC's repo.
> Only 4 commands ever talk to the remote: `clone`, `fetch`, `pull`, `push`.
> Everything else (`status`, `add`, `commit`, `log`, `switch`, `merge`…) is 100% offline.

The two copies **do not sync automatically**. They only match when I push or pull.

---

## D2 · The full picture: 4 places my work can be

```
 MY PC (local) ─────────────────────────────────────────────┐   GITHUB (remote)
│                                                             │
│  Working folder  ──add──▶  Staging  ──commit──▶  Local repo │ ──push──▶  origin/main on GitHub
│  (files I edit)           (next snapshot)       (.git)      │ ◀──pull──  (fetch + merge)
└─────────────────────────────────────────────────────────────┘
```

| Place | What it is | See it with |
|-------|-----------|-------------|
| Working folder | The files as they are on disk right now | VS Code / Explorer |
| Staging area | "What goes in my next commit" | `git status` (green), `git diff --staged` |
| Local repo | Saved commits, on my PC | `git log` |
| Remote (GitHub) | Commits I've pushed | github.com, or `origin/main` after `git fetch` |

---

## D3 · What is `origin`? What is `origin/main`?

- **`origin`** = a nickname for the GitHub URL. Check with `git remote -v`.
  (Like a phone contact: "origin" → that long URL.)
- **`main`** = my local branch: the label I move forward every time I commit.
- **`origin/main`** = my PC's **memory of where GitHub's `main` was the last time I talked to GitHub**.
  It is *not live*. It only updates on `fetch`, `pull`, or `push`.

`git branch -a` shows both:
```
* main                    ← my local branch (* = I'm on it)
  remotes/origin/main     ← last-known position of GitHub's main
```

---

## D4 · What does "ahead 2" mean? (and "behind", "diverged")

`git status` compares **`main`** vs **`origin/main`** and counts commits:

| Status | Meaning | Fix |
|--------|---------|-----|
| `up to date` | Same commit in both | nothing |
| `ahead 2` | I have 2 commits GitHub doesn't | `git push` |
| `behind 3` | GitHub has 3 commits I don't | `git pull` |
| `ahead 1, behind 2` (diverged) | Both sides have new commits | `git pull` (merges), then `git push` |

**My real example (2026-12-09):**

Before push, `git log --oneline --graph --all` would show:
```
* ccb8845 (HEAD -> main)    day 1 — theory session 1   ┐ ahead 2:
* 665e514                   day 1 — first commit…      ┘ only on my PC
* 3691b52 (origin/main)     Set up learner workflow    ← GitHub stopped here
* e8d67c9                   Initial commit
```
After `git push`:
```
* ccb8845 (HEAD -> main, origin/main)   ← both labels on the same commit = up to date
```

⚠️ "up to date" only means "up to date with what my PC *last knew*". To be sure, run
`git fetch` first, then `git status`.

---

## D5 · What is `HEAD`?

`HEAD` = **"you are here"**: the branch (and commit) I currently have checked out.
`HEAD -> main` means I'm on branch `main`. After `git switch feature` it becomes `HEAD -> feature`.

---

## D6 · How do I know what's going on? (the 4 checking commands)

| Question | Command |
|----------|---------|
| Which branch am I on, anything uncommitted, ahead/behind? | `git status` (first line: `## main...origin/main [ahead 2]` with `-sb`) |
| What's the remote? | `git remote -v` |
| Where are all my branches vs GitHub's? | `git log --oneline --graph --all` |
| What does GitHub really have *right now*? | `git fetch` then `git status`, or `gh repo view --web` |

**Habit:** when confused, run `git status`. It almost always tells you what to do next.

---

## D7 · Branches and merging: what really happens behind the scenes?

### The 3 things inside `.git` that matter
| Thing | What it really is | Where it lives |
|-------|-------------------|----------------|
| **Commit** | A full snapshot of all files + a pointer to its **parent** commit | `.git/objects/` |
| **Branch** | A **sticky note** with one commit id written on it. Nothing else. | `.git/refs/heads/main` is a tiny text file containing e.g. `87a7cdc…` |
| **HEAD** | Which sticky note **I'm holding** right now | `.git/HEAD` contains `ref: refs/heads/main` |

Two rules explain everything:
1. **When I commit**, the new commit's parent = where my note was, and **the note I'm holding moves** to the new commit. Other notes don't move.
2. **When I `switch`**, I pick up a different note, and Git **rewrites my working folder** to match that note's commit.
   (That's why `b.txt` disappears on `main`: main's commit doesn't contain it.)

### Branching, step by step
```
git commit "first"            A          ← main, HEAD
git switch -c feature         A          ← main, feature, HEAD(feature)    new note, same commit. No copying!
commit "add b" on feature     A ─ B      ← feature moved. main stayed on A.
switch main, commit "add c"   A ─ B      ← feature
                               \
                                C        ← main          history has split into 2 lines
```

### Merging = "bring the other line's work into the line I'm standing on"
`git merge feature` while on `main`. **main receives**; feature is not changed.

Git does 3 things:
1. Finds the **common ancestor**: the last commit both lines share → `A`.
2. Compares each side with `A`: feature **added b.txt**, main **added c.txt**.
3. Combines both changes into a **new commit `M` with 2 parents** (C and B), and moves `main` there.
```
A ─ B ──────┐   ← feature (stays where it was)
 \          │
  C ─────── M   ← main, HEAD      M contains a.txt + b.txt + c.txt
```
`git branch -d feature` then just throws away the sticky note. Commit B is still in main's history through M.

### Two special cases
| Case | When | What Git does |
|------|------|---------------|
| **Fast-forward** | main did *not* move since the branch was made (no commit C) | No merge commit needed. Just slides main's note forward to B. Output says `Fast-forward`. |
| **Conflict** | Both sides changed **the same lines of the same file** | Git can't choose, stops, marks the file with `<<<<<<< ======= >>>>>>>`. I edit, `git add`, `git commit`. (Practised in the break-it lab.) |

### Real-life picture
Two people each take a photocopy of the same document (the ancestor). One adds page B, the other adds page C.
Merging = make a new version containing both additions. Only if both rewrote **the same sentence** do they need to talk (conflict).

### Where this matters for GitHub
A Pull Request is just: "please `merge` my branch into `main`", done on GitHub with a button or `gh pr merge`.
And `git pull` = `fetch` + `merge origin/main`, the same merge with GitHub's line of work.

---

## D8 · How does a real company team use branches and merging?

**Company:** a food-delivery app. **Repo:** `delivery-app` on GitHub.

### The team
| Role | Job in the git workflow |
|------|-------------------------|
| **Product Manager (PM)** | Writes tickets in Jira: `APP-142 Add coupon code at checkout`, `APP-150 Wrong delivery time shown` |
| **Developers (Dev A, Dev B)** | Each works on their own branch, one branch per ticket |
| **Tech Lead** | Reviews every pull request (PR). Nothing reaches `main` without approval |
| **QA tester** | Tests the branch on a test server ("staging") before it is merged |
| **CI bot (GitHub Actions)** | Runs all automated tests on every PR. Red = PR can't be merged |
| **DevOps** | Whatever lands on `main` gets deployed to real customers |

### The golden rule
**`main` = what customers are using right now.** It is "protected": nobody can push to it directly.
All work arrives through branches and PRs.

### A real week
```
Mon  main ──●─────────────────●─────────────────────────●──  → deployed to customers
             \               /  (B's fix merged Tue)   /
              \   fix/APP-150 ●                       /
               \                                     /
                feature/APP-142-coupon ●──●──●──●──●     (A's feature merged Fri)
```
1. **Mon:** Dev A gets latest `main`, creates `feature/APP-142-coupon`. Dev B creates `fix/APP-150-delivery-time`.
   Both push their branches to GitHub every day (backup + the team can see progress).
2. **Tue:** Dev B's fix is small. Opens a PR → CI tests pass ✅ → Tech Lead reviews, asks for one change →
   Dev B fixes it → approved → **merged into `main`** → deployed. Branch deleted.
3. **Wed:** `main` has moved forward, so Dev A's branch is now **behind main**. Dev A **merges `main` into their
   branch** to stay up to date. Same merge as before, just the other direction.
4. **Wed:** **Conflict!** Both devs edited the same line in `checkout.js` (the price total). Git stops and asks.
   Dev A messages Dev B, they agree on the correct line, Dev A keeps both fixes and commits.
5. **Thu:** Dev A opens a PR. CI ✅. QA tests coupons on staging and finds a bug → Dev A fixes it on the same branch
   (the PR updates automatically).
6. **Fri:** Tech Lead approves → **merged into `main`** → coupons go live. Branch deleted.
7. **Sat 2 AM, emergency:** payment page broken in production. On-call dev creates `hotfix/payment-crash` from
   `main`, a quick PR with fast review, merge, deploy. Same flow, just faster.

### Industry conventions you'll see everywhere
- Branch names: `feature/…`, `fix/…`, `hotfix/…`, often with the ticket number (`APP-142`).
- Small branches, merged often (days, not months). Long-lived branches = painful conflicts.
- Commit messages say *why*: `APP-142: validate coupon expiry date`.
- PR = code review + automated tests + discussion, all in one place.
- Delete the branch after merging.

### How this maps to what I learned
| Concept | In the company |
|---------|---------------|
| Branch | One ticket of work, isolated from live `main` |
| Merge | Bringing finished, reviewed work into `main` |
| Merge `main` into my branch | Staying up to date with teammates' work |
| Conflict | Two people changed the same line, so they talk and decide |
| Remote (GitHub) | Where the team meets: branches, PRs, reviews (session 3) |

---

## D9 · Self-test corrections (2026-12-13), the things I got wrong or half-right

| Topic | My mistake | Correct |
|-------|-----------|---------|
| Branch names | `feature/APP-310_Add_dark_mode` | lowercase + hyphens: `feature/APP-310-add-dark-mode` |
| Updating a PR | commit only | **commit + `git push`**. The PR only sees what's on GitHub |
| Push rejected | pull | `git pull` **then `git push` again** |
| Undo a pushed commit | `git commit revert` | **`git revert <commit-id>`** then push. New commit that undoes, history not rewritten |
| Bad PR broke production | didn't know | **Revert first, investigate later.** GitHub "Revert" button → revert PR → merge → deploy. Never delete commits from `main`: needs force-push, breaks everyone's copies, hides what happened |
| New PC, a year later | `init` + new repo | Repo already exists → **`clone`**. Install git + gh → `git config` name/email → `gh auth login` → `git clone <url>` → `git status` → branch and continue. `init` is only for brand-new projects |

**Lesson:** always ask "which situation am I in?" first. New or existing project? Pushed or not pushed?

---

## D10 · Why `push -u origin <branch>` the first time? Why does a PR update itself?

**`-u` and `origin`:** a new branch exists **only on my PC**. A plain `git push` doesn't know where to send it
("no upstream branch"). `git push -u origin docs/1-practice-record` says: send to GitHub (`origin`), create a branch
with this name there, and **remember the link** (`-u`). After that, plain `git push` / `git pull` work.
→ `-u` once per new branch.

**PR updates automatically:** a PR is not a frozen copy, it's a **live window onto a branch**
("everything on this branch that isn't in `main`"). Push more commits to the branch and the PR shows them.
→ Fix review feedback on the **same branch**, never open a new PR. The whole conversation stays in one place.

**Bonus (from merging PR #2):** after a branch is deleted on GitHub, `git branch -a` still shows
`remotes/origin/<branch>`, because that's my PC's *memory* of GitHub (D3). `git fetch --prune` makes it forget deleted branches.

---

## D11 · Lessons from my first merge conflict (Issue #4 → PR #5)

| What happened | Lesson |
|---------------|--------|
| A teammate's PR #6 changed the same first line as my PR #5 → GitHub: "This branch has conflicts" | Conflicts happen when **two people change the same lines**. Normal team life, not an error |
| `git fetch` → `git merge origin/main` → `CONFLICT` → fixed markers in VS Code → `git add` → `git commit --no-edit` → `git push` | Resolve on **my branch** by bringing `main` in. The PR updates itself |
| The teammate's `## Commands I ran` change merged **automatically** | Git only stops for the same lines. Everything else merges by itself |
| `gh pr merge 5 --squash -- delete-branch` → `accepts at most 1 arg(s), received 2` → I kept going | **Read every output. An error means stop.** `-- x` ≠ `--x` |
| After squash, my merge commit `7c2cf8b` isn't on `main`, just one new commit `f01c029` | Squash = whole branch → **1 new commit** on main. Clean history |
| `Updating 6395199..f01c029  Fast-forward` | My local main had nothing new, so the label just slid forward (D7) |
| main now says `added title… (#4) (#5)` forever | Commit messages are permanent team history → `type: imperative message (#ticket)` |
