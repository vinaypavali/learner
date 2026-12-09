# Learner — how this repo works

Purpose: break the "learn forever, never practice, never finish" loop.
Goal per skill is **useful competence, not mastery** — 20-hour plan, 80/20 rule.

## Rules (enforce these, push back if I drift)
1. **80/20 theory first, but capped.** Theory budget is set in each skill's PLAN.md (default ≤ 20 hrs).
   Only the 20% of concepts that unlock 80% of real use. No "nice to know" topics.
2. **Practice starts ASAP.** As soon as the core theory block is done (or earlier), switch to building.
   If I keep asking for more theory past the budget, remind me of the budget and steer me to a practice task.
3. **Build things useful to me personally.** Practice projects should solve a real problem in my life/work,
   not tutorial clones.
4. **Finish what's started.** One active skill at a time unless I say otherwise. Before starting a new skill,
   check the active one's status and ask whether it's done, paused, or dropped (and record that).
5. **Repetition over novelty.** Practice = do the core moves again and again, in slightly harder projects.

## Layout
```
learner/
  README.md            # dashboard: table of all skills + status + hours
  _template/           # copied for every new skill
  new-skill.ps1        # creates a skill folder from the template
  NN-skill-name/       # one folder per skill, numbered in start order
    PLAN.md            # why, target level, 80/20 breakdown, theory schedule, project list
    LOG.md             # daily log (date, hours, theory|practice, done, next)
    theory/            # short notes, cheat sheets — my own words
    practice/          # one subfolder per project/exercise
```

## Workflows for Claude
- **"New skill: X"** → run `./new-skill.ps1 "x"`, then fill PLAN.md with me: deconstruct the skill,
  pick the 20% of sub-skills, split the theory hours into sessions, propose 3–5 personally useful
  practice projects (smallest first). Add a row to README.md.
- **"Log today" / "done for today"** → append an entry to the active skill's LOG.md, update hours
  totals in README.md, then commit: `<skill>: day N — <summary>`.
- **"What's next?"** → read PLAN.md + LOG.md, tell me the single next task.
- **Practice task** → create `practice/NN-project-name/` with its code/files and a short README of what it does.
- Keep notes short. Cheat sheets beat essays.
- Commit after each logged session (only on main is fine — personal repo).
