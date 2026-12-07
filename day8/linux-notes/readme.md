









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









