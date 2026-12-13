# Learner

My system for learning a skill to a **useful, industry-standard level in ~20 hours**, instead of
reading forever and never finishing.

**How it works**
1. **Plan:** break the skill down and pick the 20% that gives 80% of real-world use.
2. **Theory phase:** short, capped theory sessions, each with a realistic company example. Doubts get written down and answered.
3. **Practice phase:** build things that are useful to me, repeating the core moves until they're automatic.
4. **Finish:** pass a "done when" test, then move to the next skill. One skill at a time.

## Skills
| # | Skill | Started | Status | Phase | Theory h | Practice h |
|---|-------|---------|--------|-------|---------:|-----------:|
| 01 | [Git and GitHub](01-git-and-github/PLAN.md) | 2026-12-07 | active | practice: task 2 of 5 done | 4.9 | 3.85 |

## Repo layout
```
learner/
├── README.md              ← you are here: dashboard of all skills
├── CLAUDE.md              ← rules of the system (also used by Claude Code)
├── new-skill.ps1          ← creates a new skill folder from the template
├── _template/             ← PLAN.md + LOG.md copied for every new skill
└── 01-git-and-github/
    ├── PLAN.md            ← goal, 80/20 breakdown, theory schedule, practice projects
    ├── LOG.md             ← daily progress log
    ├── theory/            ← notes and doubts.md (questions answered)
    └── practice/          ← one folder per practice project
```

## Start a new skill
```powershell
./new-skill.ps1 "skill name"
```
