# Git Recovery Worksheet

| # | Mistake | How I noticed | Command used | Result |
|---|---|---|---|---|
| 1 | Overwrote notes.md (unstaged edit) | git diff showed notes wiped | git restore notes.md | File back to last commit |
| 2 | Staged config.txt with a fake key | git status: Changes to be committed | git restore --staged config.txt | File unstaged; added to .gitignore |
| 3 | Committed broken script.sh | git show HEAD | git revert HEAD --no-edit | New revert commit; script fixed |
| 4 (bonus) | reset --hard lost a commit | notes.md missing the line | git reflog, git reset --hard HEAD@{1} | Commit recovered |

## Revert vs reset (in my own words)
- revert: ...
- reset: ...
- When I would use each: ...

## What I learned
I learned how to recover files when I accidentally make changes in Git.
I understood that git restore helps undo unwanted changes in a file.
I learned that git restore --staged removes a file from staging without deleting its changes.
I understood that git revert safely undoes a commit by creating a new commit.
I learned that git reflog helps find lost commits and recover them.
I understood the difference between Git revert and reset.

Overall: I learned how to fix common Git mistakes, recover lost work, and use the correct recovery commands without losing important changes....
