# 01 · Company flow: first ticket
## About
As we completed the theory of Git and GitHub we are about to start the practice how we do it in a real company and this is about completing a first issue we got from git learner repo.

## commands i ran to complete the task
- `git status` to know current status am i ahead or current branch things to push or add to stage 
- `git switch main` stay at main branch so that i can pull upto date repo which everyone is using and collaborating. 
- `git pull` to sync the main repo to my local repo.
- `git switch -c docs/1-practice-record` the branch im going to complete my first task.
- Created a folder 01-company-flow and file a file README.md to work on as per task mentioned in the issue 
- `git add 01-git-and-github/practice/01-company-flow/README.md` added the file to the stage and ready to commit.
- `git commit -m "docs: add practice record for project 1 (#1)"` commited the staged folders and files to my local repo.
- `git push -u origin docs/1-practice-record` pushed my current task branch.
- `gh pr create --title "Add practice record for project 1" --body "Closes #1"`

## confused me
- why use -u and origin why not directly git push because im already in the branch.
- how come pr updated automatiocally why not create a pr.

## After approval

- `gh pr merge 3 --squash --delete-branch` merges Pull Request #3 using squash merging and deletes the source branch afterward.
- `git pull` its a fetch + merge, downloads the latest changes from the remote repository and integrates them into your current local branch.
- `git fetch --prune` downloads the latest updates from the remote repository and removes stale remote-tracking branches that no longer exist on the remote.
- `git log --oneline -3` displays the 3 most recent commits in a short, one-line format.
