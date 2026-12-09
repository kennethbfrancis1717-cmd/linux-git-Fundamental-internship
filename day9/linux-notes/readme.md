# Day 9 — Branching and Merging

> A beginner-friendly, step-by-step guide. Every step explains **what it does** and **what it means**, so you understand your work and can explain it to your mentor.

**Learning objective:** Develop changes safely in separate branches.
**Daily deliverable:** A repository with `main` and feature branches, merged changes, and screenshots or logs.
**Working repository:** `~/internship/day8/linux-notes` (the repo you built on Day 8)

**Big picture:** A *branch* is a separate line of development. Think of `main` as the **stable, working version** of your project. When you want to add a feature or try something risky, you make a branch (a safe copy to work on). If it goes well, you merge it back into `main`. If it goes badly, you delete the branch and `main` is untouched.

---

## Quick Glossary (read this first)

| Word | Simple meaning |
|---|---|
| **Branch** | A movable pointer to a line of commits |
| **main** | The default, stable branch |
| **HEAD** | Points to the branch (and commit) you are on right now |
| **Feature branch** | A short-lived branch made for one change |
| **Merge** | Combine the work of one branch into another |
| **Fast-forward merge** | A merge where Git just moves the branch pointer forward (no new commit) |
| **Merge commit** | A special commit with two parents that joins two histories |
| **Merge conflict** | Both branches changed the same line differently; Git needs you to choose |
| **Conflict markers** | The `<<<<<<<`, `=======`, `>>>>>>>` lines Git writes into a conflicted file |

---

## Setup

```bash
cd ~/internship/day8/linux-notes
git status
git log --oneline
git branch
```
**What it does:** Moves into your Day 8 repo and checks its state.
**What you should see:** `nothing to commit, working tree clean` and one branch called `main` (marked with `*`).

If the repo is not clean, commit your changes or run `git restore <file>` first.

If the Day 8 repo is missing, start a new one:
```bash
mkdir -p ~/internship/day9 && cd ~/internship/day9
git init
echo "# Linux Notes" > README.md
git add README.md && git commit -m "Add project README"
mkdir scripts notes
```

---

## Hour 1 — Create and switch branches

### Step 1: Look at your branches
```bash
git branch
git branch -a
git log --oneline --decorate
```
**What it does:** Lists branches; `*` marks the one you are on. `--decorate` shows where `main` and `HEAD` point.

### Step 2: Create a branch
```bash
git branch feature-greeting
git branch
```
**Meaning:** `git branch <name>` creates a branch but does **not** move you onto it.

### Step 3: Switch to it
```bash
git switch feature-greeting
git branch
```
**Meaning:** `git switch` moves you to another branch. Your files change to match that branch.

### Step 4: Create and switch in one command
```bash
git switch main
git switch -c feature-test
git switch main
git branch -d feature-test
```
**Meaning:** `-c` means "create, then switch". `git branch -d` deletes a branch safely (Git refuses if it has unmerged work).

### Command summary

| Command | Meaning |
|---|---|
| `git branch` | List branches |
| `git branch <name>` | Create a branch |
| `git switch <name>` | Move to a branch |
| `git switch -c <name>` | Create and move in one step |
| `git branch -d <name>` | Delete a merged branch |

---

## Hours 2–3 — Compare branches, inspect history, and merge

### Hour 2: Commit on a branch and compare

**Step 1: Work on the feature branch**
```bash
git switch feature-greeting
cat > scripts/greet.sh << 'EOF'
#!/bin/bash
# greet.sh - greet the user by name
read -p "Enter your name: " name
echo "Hello, $name! Today is $(date +%A)."
EOF
chmod +x scripts/greet.sh
git add scripts/greet.sh
git commit -m "Add greet script"
```

**Step 2: Make a second commit**
```bash
echo "- scripts/greet.sh : greets the user" >> README.md
git add README.md
git commit -m "Document greet script in README"
```

**Step 3: See that branches differ**
```bash
ls scripts
git switch main
ls scripts
```
**Meaning:** `greet.sh` exists on the feature branch but **not** on `main`. Each branch has its own version of the files, and switching swaps them. That is why branches are safe.

**Step 4: Compare and inspect history**
```bash
git log --oneline main..feature-greeting
git diff main feature-greeting
git diff --stat main feature-greeting
git log --oneline --graph --all --decorate
```
**How to read it:**
- `main..feature-greeting` means "commits in feature-greeting that main does not have".
- In `git diff A B`, `+` lines exist only in B and `-` lines only in A.
- `--stat` gives a short summary of which files changed.
- `--graph --all` draws every branch, with `*` for each commit.

### Hour 3: Merge the feature branch into main

**Rule:** you merge *into* the branch you are standing on. To bring the feature into `main`, stand on `main` first.

```bash
git switch main
git merge feature-greeting
git log --oneline --graph --all --decorate
ls scripts
git status
```
**What it does:** `git merge feature-greeting` brings its commits into `main`. Since `main` got no new commits of its own, Git simply moves the `main` pointer forward. This is a **fast-forward merge**.

**Clean up the finished branch:**
```bash
git branch -d feature-greeting
git branch
git log --oneline
```
**Meaning:** Deleting the branch removes only its **label**; the commits stay in `main`.

---

## Hour 4 — Fast-forward merges and basic merge conflicts

### Part A: Fast-forward vs merge commit

| Type | When it happens | Result |
|---|---|---|
| **Fast-forward** | `main` has **no new commits** since the branch was created | Git moves the `main` pointer ahead; no extra commit; straight-line history |
| **Merge commit (3-way)** | **Both** branches got new commits | Git creates a new commit with two parents joining the histories |

**See a real merge commit:**
```bash
git switch -c feature-notes
echo "- top : live process viewer" >> notes/commands.md
git add notes/commands.md
git commit -m "Add top to command notes"

git switch main
echo "- uptime : load average" >> notes/commands.md
git add notes/commands.md
git commit -m "Add uptime to command notes"
```
Both branches changed the **same file** but on **different lines**, so Git can combine them automatically:
```bash
git merge feature-notes
git log --oneline --graph --all --decorate
```
**How to read it:** The graph now shows the branch splitting and joining, with a **merge commit** at the join.

If an editor opens for the merge message: in nano press `Ctrl+X`, in vim type `:wq`.

### Part B: A merge conflict (on purpose, so it is not scary)

**What is a conflict?** When two branches change the **same line** of the same file differently, Git cannot decide which is correct, so it stops and asks you.

**Step 1: Create the conflict**
```bash
git switch -c feature-title
sed -i '1s/.*/# Linux Notes - Feature Edition/' README.md
git add README.md
git commit -m "Change title on feature branch"

git switch main
sed -i '1s/.*/# Linux Notes - Main Edition/' README.md
git add README.md
git commit -m "Change title on main"

git merge feature-title
```
You will see: `CONFLICT (content): Merge conflict in README.md`

**Step 2: Look at the situation**
```bash
git status
head -8 README.md
```
`git status` shows `both modified: README.md`. In the file you will see **conflict markers**:
```
<<<<<<< HEAD
# Linux Notes - Main Edition
=======
# Linux Notes - Feature Edition
>>>>>>> feature-title
```

| Marker | Meaning |
|---|---|
| `<<<<<<< HEAD` | Start: **your current branch's** version (main) |
| `=======` | Divider between the two versions |
| `>>>>>>> feature-title` | End: the **incoming branch's** version |

**Step 3: Resolve it.** Open the file, choose the final text, and **delete all three marker lines**:
```bash
nano README.md
```
For example, make the first line: `# Linux Notes`

**Step 4: Finish the merge**
```bash
git add README.md
git status
git commit -m "Merge feature-title: resolve title conflict"
git log --oneline --graph --all --decorate
```
**Meaning:** Resolving a conflict = edit the file, `git add` it, then commit.

**Escape hatch if you get lost:**
```bash
git merge --abort
```
This cancels the merge and returns you to the state before it.

**Clean up:**
```bash
git branch -d feature-notes feature-title
```

---

## Hour 5 — Lab: add a feature on a branch and merge it after review

**Goal:** follow the real-world workflow: **branch, commit, review, merge, delete branch.**

### Step 1: Create the feature branch
```bash
git switch main
git status
git switch -c feature-disk-report
```

### Step 2: Build the feature (3 commits)

**Commit 1: the script**
```bash
cat > scripts/disk_report.sh << 'EOF'
#!/bin/bash
# disk_report.sh - report disk usage and warn when it is high
THRESHOLD=80
USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
echo "Disk usage on /: ${USAGE}%"
if [ "$USAGE" -ge "$THRESHOLD" ]; then
    echo "WARNING: disk usage above ${THRESHOLD}%"
    exit 1
else
    echo "OK: disk usage is healthy"
fi
EOF
chmod +x scripts/disk_report.sh
./scripts/disk_report.sh
git add scripts/disk_report.sh
git commit -m "Add disk usage report script"
```

**Commit 2: notes**
```bash
cat >> notes/commands.md << 'EOF'
- df -h : disk space per filesystem
- du -sh : size of a folder
EOF
git add notes/commands.md
git commit -m "Add disk commands to notes"
```

**Commit 3: documentation**
```bash
echo "- scripts/disk_report.sh : warns when disk usage is above 80%" >> README.md
git add README.md
git commit -m "Document disk report script"
```

### Step 3: The "review" before merging

In real teams, someone reviews your changes before they reach `main`. Do the same checks and show them to your mentor:
```bash
git log --oneline main..feature-disk-report
git diff --stat main feature-disk-report
git diff main feature-disk-report
./scripts/disk_report.sh; echo "exit code: $?"
git status
```

**Review checklist:**
- Does the script run correctly?
- Are the commit messages clear?
- Are there any secrets or junk files?
- Is the README updated?

If you find a problem, fix it with another commit on the branch.

### Step 4: Merge into main
```bash
git switch main
git merge --no-ff feature-disk-report -m "Merge feature-disk-report: add disk usage report"
```
**Meaning:** `--no-ff` forces a merge commit even when a fast-forward is possible. That keeps a visible record that "this group of commits was one feature".

### Step 5: Verify
```bash
git log --oneline --graph --all --decorate
ls scripts
./scripts/disk_report.sh
git status
```

### Step 6: Delete the branch (after capturing evidence)
The deliverable asks for **"main and feature branches"**. If your mentor wants to see a feature branch listed, capture your evidence in Hour 6 **before** deleting it.
```bash
git branch -d feature-disk-report
git branch
```

---

## Hour 6 — Review, learning log, evidence, and submission

### Capture evidence
```bash
cd ~/internship/day8/linux-notes
{
  echo "=== BRANCHES ==="; git branch -a
  echo; echo "=== GRAPH ==="; git log --oneline --graph --all --decorate
  echo; echo "=== MERGE COMMITS ==="; git log --merges --oneline
  echo; echo "=== STATUS ==="; git status
  echo; echo "=== TRACKED FILES ==="; git ls-files
} > ../day9_git_evidence.txt
cat ../day9_git_evidence.txt
```

Take **screenshots** of:
- `git log --oneline --graph --all --decorate`
- the conflict markers in `README.md` (Hour 4)
- `git status` showing "All conflicts fixed", then a clean tree

### Submission checklist

| Requirement | How to check | Done |
|---|---|---|
| `main` branch exists | `git branch` | |
| At least one feature branch created | graph or `git branch -a` | |
| A fast-forward merge done | Hour 3 | |
| A merge commit done | `git log --merges` | |
| A conflict resolved | Hour 4, Part B | |
| Clean working tree | `git status` | |
| Screenshots or logs saved | evidence file | |

### Learning log

Create `learning_log.md` with 3 to 5 short lines:
1. What a branch is, and why feature branches protect `main`.
2. The difference between a fast-forward merge and a merge commit.
3. What a merge conflict is, and the steps to resolve it.
4. One mistake or surprise I had today (for example: merging while on the wrong branch).

---

## Mentor Check: be ready to explain

1. What is a branch, and why not commit everything directly to `main`?
2. What is the difference between `git branch`, `git switch`, and `git switch -c`?
3. You run `git merge feature`: which branch changes, and which stays the same?
4. What is a fast-forward merge, and when can it **not** happen?
5. What does `--no-ff` do?
6. What causes a merge conflict, and what do `<<<<<<<`, `=======`, `>>>>>>>` mean?
7. How do you resolve a conflict, and how do you cancel a merge? (`git merge --abort`)
8. Does deleting a branch delete its commits? (No, only the label, if it was merged.)

---

## Common Beginner Mistakes

| Mistake | What to do |
|---|---|
| Merging in the wrong direction | Always `git switch` to the branch that should **receive** the changes first |
| Switching branches with uncommitted work | Commit (or `git restore`) before switching |
| Leaving `<<<<<<<` markers in the file | Delete all three marker lines before `git add` |
| Forgetting `git add` after fixing a conflict | Run `git add <file>`, then `git commit` |
| Using `git branch -D` (force delete) | Use `-d`; `-D` can lose unmerged work |
| Lost in the middle of a merge | Run `git merge --abort` and start again |

---

## Cheat Sheet

```bash
git branch                          # list branches
git branch <name>                   # create a branch
git switch <name>                   # move to a branch
git switch -c <name>                # create and move
git branch -d <name>                # delete a merged branch
git merge <branch>                  # merge INTO the current branch
git merge --no-ff <branch>          # always create a merge commit
git merge --abort                   # cancel a merge in progress
git diff main <branch>              # compare two branches
git log --oneline main..<branch>    # commits only on <branch>
git log --oneline --graph --all --decorate   # picture of all branches
git log --merges --oneline          # only merge commits
```









bhjhhi






enter


























ls
# Day 8 — Git Foundations and Local Repositories

> A beginner-friendly, step-by-step guide. Every step explains **what it does** and **what it means**, so you understand your work and can explain it to your mentor.

**Learning objective:** Understand version control and create a clean local Git workflow.
**Daily deliverable:** A local Git repository with at least 4 meaningful commits and a `.gitignore`.
**Working directory:** `~/internship/day8`

**Big picture:** *Version control* is a safety net and a time machine for your files. Git remembers every saved version, who made it, when, and why. You can go back to any earlier version and see exactly what changed.

---

## Quick Glossary (read this first)

| Word | Simple meaning |
|---|---|
| **Repository (repo)** | A folder tracked by Git, plus a hidden `.git` folder that holds all its history |
| **Working tree** | The actual files you see and edit right now |
| **Staging area (index)** | A waiting area where you choose which changes go into the next commit |
| **Commit** | A saved snapshot of the staged changes, with a message and a unique ID |
| **History** | The chain of all commits, newest to oldest |
| **HEAD** | A pointer to "the current commit" |
| **Branch** | A line of commits; the default is called `main` |
| **Untracked file** | A file Git can see but is not tracking yet |
| **`.gitignore`** | A file listing patterns that Git must ignore |

---

## Setup

```bash
cd ~/internship
mkdir day8 && cd day8
git --version
```
**What it does:** Creates today's folder, moves into it, and checks that Git is installed.

If Git is missing:
```bash
sudo apt update && sudo apt install -y git
```

---

## Hour 1 — Explain repository, commit, working tree, staging area, and history

### The five key ideas

| Term | Simple meaning | Analogy |
|---|---|---|
| Repository | A folder with a memory | A project folder that remembers everything |
| Working tree | The files you edit | Your desk |
| Staging area | Changes chosen for the next commit | The box you pack before posting |
| Commit | A saved snapshot | A photo of the project at one moment |
| History | All commits in order | The photo album |

### The workflow in one picture

```
edit files   ──►   git add   ──►   git commit
(working tree)    (staging area)    (repository / history)
```

**Meaning:** Git uses two steps (`add`, then `commit`) so you control exactly what goes into each snapshot, instead of saving everything blindly.

---

## Hours 2–3 — Configure Git, then use init, status, add, commit, log, and diff

### Hour 2, Part A: Configure your identity

Every commit records who made it, so Git needs a name and an email.

```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
git config --global init.defaultBranch main
git config --list
```
**What it does:** Saves your identity and the default branch name (`main`) in `~/.gitconfig`.
**Notes:**
- Use your own name and an email you are happy to show in commits.
- `--global` means "for every repo on this machine". For lab-only use, you can leave out `--global` while inside the repo.

### Hour 2, Part B: Create the repository and make the first commit

**Step 1: Create the project folder and start Git**
```bash
mkdir linux-notes && cd linux-notes
git init
ls -a
git status
```
**What it does:** `git init` turns the folder into a repository by creating the hidden `.git` folder. `git status` shows the current state: "No commits yet".

**Step 2: Create the first file**
```bash
echo "# Linux Notes" > README.md
echo "My notes and scripts from the internship." >> README.md
git status
```
**How to read it:** `Untracked files: README.md` means Git sees the file but is not tracking it yet.

**Step 3: Stage and commit**
```bash
git add README.md
git status
git commit -m "Add project README"
git log
```
**What it does:**
- `git add` moves the file into the **staging area** (status now says "Changes to be committed").
- `git commit -m "..."` takes the snapshot. `-m` gives the message.
- `git log` shows the history: commit ID (hash), author, date, message.

### Hour 3: status, diff, and log in depth

**Step 1: Change a file and see the difference**
```bash
echo "Created on Day 8." >> README.md
git status
git diff
```
**How to read `git diff`:** Lines starting with `+` were **added**; lines starting with `-` were **removed**. `git diff` compares the working tree to the staging area (your unstaged changes).

**Step 2: Preview what will be committed**
```bash
git add README.md
git diff               # empty now: nothing unstaged
git diff --staged      # shows what is about to be committed
```

**Step 3: Commit and explore history**
```bash
git commit -m "Add creation note to README"
git log --oneline
git log --stat
git show HEAD
```
**What it does:**
- `--oneline` shows one compact line per commit.
- `--stat` shows which files changed in each commit.
- `git show HEAD` shows the latest commit in detail.

### Command summary

| Command | Meaning |
|---|---|
| `git init` | Start tracking this folder |
| `git status` | What is changed, staged, or untracked? |
| `git add <file>` | Stage a change for the next commit |
| `git commit -m "msg"` | Save a snapshot with a message |
| `git log` / `git log --oneline` | Show history |
| `git diff` | Unstaged changes (working tree vs staging area) |
| `git diff --staged` | Staged changes (staging area vs last commit) |

---

## Hour 4 — Use .gitignore to exclude generated or private files

**Big picture:** Some files should never be tracked: temporary files, logs, backups, passwords, and anything a program generates. A `.gitignore` file lists patterns that Git must ignore.

### Step 1: Create files that should be ignored
```bash
echo "temporary data" > debug.log
mkdir -p backups && echo "old copy" > backups/old.txt
echo "password=secret123" > .env
echo "scratch" > notes.tmp
git status
```
**How to read it:** All four show up as untracked. This is risky, because you could accidentally commit a password.

### Step 2: Create the .gitignore
```bash
nano .gitignore
```
Type:
```
# Logs and temporary files
*.log
*.tmp

# Generated backups
backups/

# Private files (never commit secrets)
.env
```
Save and exit, then:
```bash
git status
```
**How to read it:** Now only `.gitignore` shows as untracked; the ignored files disappeared from the list.

### Pattern meanings

| Pattern | Ignores |
|---|---|
| `*.log` | every file ending in `.log` |
| `backups/` | the whole `backups` folder |
| `.env` | a file named exactly `.env` |
| `# text` | a comment line |

### Step 3: Commit it
```bash
git add .gitignore
git commit -m "Add .gitignore for logs, temp files, backups and secrets"
```

### Step 4: Prove it works
```bash
git check-ignore -v .env debug.log
```
**Meaning:** Shows which rule ignores each file.

**Important:** `.gitignore` only affects files that are **not yet tracked**. If a file was already committed, it stays tracked until you run `git rm --cached <file>`.

---

## Hour 5 — Lab: version-control a small Linux notes/scripts project

**Goal:** Build a small project and record it in at least **4 meaningful commits** (aim for 5 or 6 to be safe). Each commit should be one logical change with a clear message.

Already done: Commit 1 (README), Commit 2 (README note), Commit 3 (`.gitignore`). Continue below.

### Commit 4: Add a notes file
```bash
mkdir notes
cat > notes/commands.md << 'EOF'
# Useful Linux Commands
- ls -l : list files with permissions
- chmod : change permissions
- ps aux : show processes
- df -h : disk space
EOF
git add notes/commands.md
git commit -m "Add notes on useful Linux commands"
```

### Commit 5: Add a script
```bash
mkdir scripts
cat > scripts/health.sh << 'EOF'
#!/bin/bash
# health.sh - print a quick system health summary
echo "Date: $(date)"
echo "Uptime:"; uptime
echo "Disk:"; df -h /
echo "Memory:"; free -h
EOF
chmod +x scripts/health.sh
./scripts/health.sh
git add scripts/health.sh
git commit -m "Add system health script"
```

### Commit 6: Improve the script (so history shows a real change)
```bash
echo 'echo "Logged in users:"; who' >> scripts/health.sh
git diff
git add scripts/health.sh
git commit -m "Health script: show logged-in users"
```

### Commit 7 (optional): Document usage
```bash
cat >> README.md << 'EOF'

## Contents
- notes/commands.md : command cheat sheet
- scripts/health.sh : system health summary

## Usage
./scripts/health.sh
EOF
git add README.md
git commit -m "Document project contents and usage in README"
```

### Review the whole history
```bash
git log --oneline
git log --stat
git status
```
`git status` should say **"nothing to commit, working tree clean"**.

### What makes a commit message "meaningful"

| Good | Bad |
|---|---|
| `Add system health script` | `update` |
| `Health script: show logged-in users` | `stuff` |
| `Add .gitignore for logs and secrets` | `final` |

**Tips:** Start with a verb, keep it under about 60 characters, and make one purpose per commit.

### Optional: safe undo practice
```bash
echo "mistake" >> README.md
git diff
git restore README.md
git status
```
**Meaning:** `git restore` discards unstaged changes and brings back the last committed version of the file.

---

## Hour 6 — Review, learning log, evidence, and submission

### Evidence
```bash
cd ~/internship/day8/linux-notes
{ git log --oneline; echo; git log --stat; echo; git status; echo; cat .gitignore; echo; git ls-files; } > ../git_evidence.txt
cat ../git_evidence.txt
```
**Meaning:** `git ls-files` lists every tracked file. Check that `.env`, `debug.log`, and `backups/` are **not** in the list.

Also take screenshots of `git log --oneline` and `git status`.

### Submission checklist

| Requirement | How to check | Done |
|---|---|---|
| Local repo exists | `ls -a` shows `.git` | |
| At least 4 meaningful commits | `git log --oneline` | |
| `.gitignore` committed | `git ls-files` shows `.gitignore` | |
| Secrets not tracked | `.env` missing from `git ls-files` | |
| Clean working tree | `git status` | |

### Learning log

Create `learning_log.md` with 3 to 5 short lines:
1. What a repository, working tree, staging area, commit, and history are.
2. Why Git has both `add` and `commit`.
3. What `.gitignore` is for, and why `.env` must never be committed.
4. One mistake or surprise I had today (for example: forgetting `git add` before `git commit`).

### Final folder check
```bash
ls -la ~/internship/day8 ~/internship/day8/linux-notes
```

---

## Mentor Check: be ready to explain

1. What is the difference between the working tree, the staging area, and the repository?
2. Why do we run `git add` before `git commit`?
3. What does `git diff` show, and how is `git diff --staged` different?
4. What does `HEAD` mean?
5. What does `.gitignore` do, and why did you ignore `.env`?
6. If a file was committed before you added it to `.gitignore`, what happens? (It stays tracked until `git rm --cached`.)
7. Why are small, focused commits better than one huge commit?

---

## Common Beginner Mistakes

| Mistake | What to do |
|---|---|
| Forgetting `git add`, so `git commit` says "nothing added to commit" | Run `git add <file>` first |
| Running `git commit` without `-m` and getting stuck in an editor | Exit with `Ctrl+X` (nano) or `:q!` (vim), then retry with `-m` |
| "fatal: not a git repository" | You are outside the repo; `cd` into `linux-notes` |
| Committing secrets such as `.env` | Check `git status` before `git add .` and keep secrets in `.gitignore` |
| Vague messages like `update` | Write what changed: "Add system health script" |

---

## Cheat Sheet

```bash
git config --global user.name "Your Name"     # set identity
git config --global user.email "you@example.com"
git init                                      # start a repo
git status                                    # what changed?
git add <file>                                # stage
git commit -m "message"                       # save snapshot
git log --oneline                             # short history
git diff                                      # unstaged changes
git diff --staged                             # staged changes
git show HEAD                                 # latest commit details
git restore <file>                            # discard unstaged changes
git check-ignore -v <file>                    # why is it ignored?
git ls-files                                  # list tracked files
```
























\]'[;puytryuiop'[\]
























\\\]\';/.,'\/.kl;'\

\


\\









gNKNEentergcjkekndjndkdndsd








][ijghukfff































xxcxccnbhmjkl;/









