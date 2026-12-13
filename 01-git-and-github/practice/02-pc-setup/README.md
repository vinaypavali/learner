# 02 · pc-setup: new project from an empty folder

**Repo:** https://github.com/vinaypavali/pc-setup (private) · **Local:** `D:\pavali\practice\pc-setup`
**Situation trained:** brand-new project → `init` (not `clone`, which is for existing projects).

## Commands
```powershell
mkdir D:\pavali\practice\pc-setup; cd D:\pavali\practice\pc-setup
git init                                   # new empty repo, branch main
# create README.md and .gitignore
git add README.md .gitignore
git commit -m "chore: initial commit"      # the only commit allowed straight on main (nothing to branch from yet)
gh repo create pc-setup --private --source . --push   # creates GitHub repo, sets origin + upstream, pushes
git status; git remote -v; git log --oneline           # verify
```

## Review notes
- `.gitignore`: also consider `*.pem`, `*secret*`; end file with a newline.
- README should say what the repo is *for* and how to use it, not that it's a practice task.
- Decided to skip the app-export tickets. Remember: `winget export -o apps.json` must run on the **old** PC before a reset.
