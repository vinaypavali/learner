# Learner — how this repo works

Purpose: break the "learn forever, never practice, never finish" loop.
Goal per skill is **useful competence, not mastery** — 20-hour plan, 80/20 rule.

## Rules (enforce these, push back if I drift)
1. **80/20 theory first, but capped.** Theory budget is set in each skill's PLAN.md (default ≤ 20 hrs).
   Only the 20% of concepts that unlock 80% of real use. No "nice to know" topics.
2. **STRICT ORDER: theory first, then practice. No mixing.** Complete every theory session in PLAN.md
   (within the budget) before any practical task. Do not add hands-on steps, terminal exercises or
   "try this" commands during theory. Once theory is done, practice starts immediately.
   If I keep asking for more theory past the budget, remind me of the budget and move me to practice.
   **Keep theory simple:** plain words, one small picture, no internals (e.g. `.git` files) unless I ask.
   **Always add a realistic industry example, in depth and detail:** how the concept is used in a real
   company: team roles (PM, developers, tech lead, QA, DevOps), a day-by-day story, real naming conventions,
   what goes wrong and how teams handle it, and a table mapping each concept to its real use.
   The goal is industry-standard skill, not toy knowledge. This applies to every skill, not just git.
   (Reference example of the expected quality: `01-git-and-github/theory/doubts.md` D8.)
3. **Build things useful to me personally.** Practice projects should solve a real problem in my life/work,
   not tutorial clones.
4. **Finish what's started.** One active skill at a time unless I say otherwise. Before starting a new skill,
   check the active one's status and ask whether it's done, paused, or dropped (and record that).
5. **Practise the professional way, even solo.** Use the workflow a real company team would (e.g. branches + PRs
   + reviews for git), not the shortcuts an individual hobbyist uses. Performance at company level, even without a company.
6. **Repetition over novelty.** Practice = do the core moves again and again, in slightly harder projects.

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
- **Doubts / "explain X"** → answer in chat, then add it to the skill's `theory/doubts.md` as the next
  `D<n>`: plain words, a small diagram/table, and an example from my own repo/work. Counts as theory time.
- **Practice task** → create `practice/NN-project-name/README.md` (what it is, commands used, mistakes, link).
  Code/files go there too, **unless the project is its own git repo**: then it lives outside learner in
  `D:\pavali\practice\<name>` (never nest a repo inside learner) and the README just records it.
- **Learning only:** `learner` (and its practice repos in `D:\pavali\practice\`) is for learning the skill. Production
  work (live strategies, production EAs) goes in a separate project repo outside `learner`, never mixed in.
- **Planned skills:** a skill can be created as "planned" (folder + PLAN.md) while another is active; it becomes active
  only when the current one is done or paused.
- **Phases:** Theory phase (all theory sessions) → Practice phase (all projects). Never interleave (see rule 2).
- Keep notes short. Cheat sheets beat essays.
- **Every change goes through a branch + PR, never straight to `main`** (rule 5), logs included:
  branch `chore/...` / `docs/...` / `feature/...` → commit → push → PR → review → squash-merge.
  Tickets are GitHub Issues; Claude plays PM (writes issues) and tech lead (reviews the user's PRs);
  for Claude's own PRs the user is the reviewer and merges them.
