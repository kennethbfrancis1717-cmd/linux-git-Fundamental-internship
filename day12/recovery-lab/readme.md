# Day 12 — Git Recovery and Safe History Management

> A beginner-friendly, step-by-step guide. Every step explains **what it does** and **what it means**, so you can explain it to your mentor.

**Learning objective:** Recover from common mistakes without losing work.
**Daily deliverable:** A recovery worksheet explaining the mistake, command, and result.
**Working directory:** `~/internship/day12/recovery-lab`

> **Safety rules for today**
> 1. Risky commands like `git reset --hard` are used **only** in this disposable practice repo, never in your real projects.
> 2. Never put passwords, tokens, or private keys in any file, commit, or screenshot.
> 3. Never use `git push --force` on a shared branch.

---

## Quick Glossary

| Word | Simple meaning |
|---|---|
| **Working tree** | The files you see and edit |
| **Staging area** | Changes chosen for the next commit |
| **Commit** | A saved snapshot |
| **HEAD** | The current commit; `HEAD~1` is one commit before it |
| **restore** | Undo changes to files (working tree or staging area) |
| **revert** | Make a **new commit** that cancels an old commit (safe) |
| **reset** | **Move the branch back**, discarding commits (risky) |
| **reflog** | Git's private diary of everywhere `HEAD` has been |
| **amend** | Replace the last commit |

---

## Setup: create the Day 12 folder and a practice repo

```bash
cd ~/internship
mkdir day12 && cd day12
git init -b main recovery-lab
cd recovery-lab
git config user.name
git config user.email
```
**What it does:** Creates today's folder and a new repository, then checks your identity. If the last two commands print nothing:
```bash
git config user.name "Your Name"
git config user.email "your.email@example.com"
```

**Build history to practise on (4 commits):**
```bash
cat > README.md << 'EOF'
# Recovery Lab
A practice repository for Git recovery.
EOF
git add README.md
git commit -m "Add README"

cat > notes.md << 'EOF'
# Notes
- Line one
- Line two
EOF
git add notes.md
git commit -m "Add notes file"

cat > script.sh << 'EOF'
#!/bin/bash
echo "Hello from the recovery lab"
EOF
chmod +x script.sh
git add script.sh
git commit -m "Add hello script"

printf "*.log\n*.tmp\n.env\n" > .gitignore
git add .gitignore
git commit -m "Add .gitignore"

git log --oneline
```
You should see 4 commits.

---

## Hour 1 — Inspect changes with status, diff, show, and log

**Big picture:** Before fixing anything, you must **see** what happened. These commands are your eyes.

| Command | What it shows |
|---|---|
| `git status` | Which files are changed, staged, or untracked |
| `git diff` | **Unstaged** changes (working tree vs staging area) |
| `git diff --staged` | **Staged** changes (what the next commit will contain) |
| `git show <commit>` | One commit in detail |
| `git log` | The history |

### Step 1: Make some changes
```bash
echo "- Line three" >> notes.md
echo 'echo "Goodbye"' >> script.sh
echo "temporary" > scratch.txt
git status
```
**How to read it:** `Changes not staged for commit` = edited tracked files. `Untracked files` = new files Git does not track yet.

### Step 2: Look at the differences
```bash
git diff
git diff notes.md
git add notes.md
git diff
git diff --staged
```
**How to read it:** Lines starting with `+` were **added**, lines starting with `-` were **removed**. After `git add notes.md`, `git diff` shows only `script.sh`, and `git diff --staged` shows `notes.md`. They look at **different areas**.

### Step 3: Inspect history
```bash
git log --oneline
git log --stat
git log --oneline --graph --decorate
git show HEAD
git show HEAD~1
git show HEAD:README.md
git log -p -1 notes.md
```
**Meaning:**
- `HEAD` is the latest commit; `HEAD~1` is the one before it.
- `git show HEAD:README.md` prints a file **as it was** in that commit.
- `--stat` lists changed files; `-p` shows the full patch.

### Step 4: Clean up before Hour 2
```bash
git restore --staged notes.md
git restore notes.md script.sh
rm scratch.txt
git status
```
**Meaning:** The first command unstages `notes.md`, the second discards the edits in both files, and `rm` deletes the untracked scratch file. (Hours 2 and 3 explain each in detail.) `git status` should say `working tree clean`.

---

## Hours 2–3 — Undo with restore, and unstage with restore --staged

### Hour 2: Undo **unstaged** changes (`git restore <file>`)

**Big picture:** The file was edited but not staged. `git restore <file>` throws the edit away and brings back the last committed version.

```bash
echo "THIS IS A MISTAKE" >> notes.md
cat notes.md
git status
git diff
git restore notes.md
cat notes.md
git status
```

> **Warning:** `git restore <file>` **cannot be undone**. Always run `git diff` first. Also remember: `git restore` on its own gives `fatal: you must specify path(s) to restore`. Always name the file, or use `.` for everything.

**Restore everything unstaged:**
```bash
echo "bad" >> notes.md
echo "bad" >> script.sh
git restore .
git status
```
**Meaning:** `.` means "all files in this folder".

**Restore a file from an older commit (optional):**
```bash
git restore --source=HEAD~2 notes.md
cat notes.md
git restore notes.md
```
**Meaning:** `--source` chooses which commit to copy the file **from**.

### Hour 3: Unstage files (`git restore --staged`)

**Big picture:** You ran `git add` on the wrong file. Unstaging takes it **out of the staging area** but **keeps your edits**.

```bash
echo "- Line three" >> notes.md
echo "password=secret123" > .env.example
git add notes.md .env.example
git status
git restore --staged .env.example
git status
```
**What it does:** Removes `.env.example` from the next commit; the file on disk is untouched.

**Unstage everything:**
```bash
git restore --staged .
git status
```

**Restore vs restore --staged:**

| Command | Affects | Edits kept? |
|---|---|---|
| `git restore <file>` | Working tree (unstaged edits) | **No**, discarded |
| `git restore --staged <file>` | Staging area | **Yes**, stay in the file |
| `git restore --staged --worktree <file>` | Both | **No**, back to last commit |

**Clean up:**
```bash
git restore notes.md
rm -f .env.example
git status
```

**Fix a wrong commit message (before pushing only):**
```bash
echo "- note" >> notes.md
git add notes.md
git commit -m "Updte notes"
git commit --amend -m "Update notes"
git log --oneline | head -3
```
**Meaning:** `--amend` replaces the **last** commit. Use it **only on commits that are not yet pushed**, because it rewrites history.

---

## Hour 4 — revert versus reset

**Big picture:** Both "undo" commits, but in very different ways.

| | `git revert` | `git reset` |
|---|---|---|
| What it does | Adds a **new commit** that cancels an old one | **Moves the branch pointer back**, discarding commits |
| History | Kept intact (safe) | Rewritten (risky) |
| Safe on pushed or shared branches? | **Yes** | **No** |
| Analogy | Writing a correction note | Tearing out pages |

### Part A: `git revert` (the safe way)
```bash
echo "- A bad line that breaks things" >> notes.md
git add notes.md
git commit -m "Add a bad line"
git log --oneline | head -3
git revert HEAD --no-edit
git log --oneline | head -4
cat notes.md
```
**What it does:** Creates a new commit that undoes the bad one. The bad commit stays in history, followed by its revert. To revert an older commit: `git revert <hash>`.

### Part B: `git reset` (three flavours, **practice repo only**)

| Mode | Moves HEAD | Staging area | Working files |
|---|---|---|---|
| `--soft` | Yes | Changes stay **staged** | Kept |
| `--mixed` (default) | Yes | Changes **unstaged** | Kept |
| `--hard` | Yes | Cleared | **Discarded** |

```bash
echo "- extra 1" >> notes.md && git commit -am "Extra 1"
echo "- extra 2" >> notes.md && git commit -am "Extra 2"
git log --oneline | head -3

git reset --soft HEAD~1
git status
git commit -m "Extra 2 (recommitted)"

git reset --mixed HEAD~1
git status
git commit -am "Extra 2 (again)"

git reset --hard HEAD~1
git status
git log --oneline | head -3
```
**Meaning:** `HEAD~1` = "one commit back". `--hard` is the dangerous one: it throws away the work in your files too.

### Part C: The safety net, `git reflog`
```bash
git reflog | head
git reset --hard HEAD@{1}
git log --oneline | head -3
```
**Meaning:** `reflog` is a diary of every place `HEAD` pointed. It can recover "lost" **committed** work. It **cannot** rescue changes that were never committed.

### Golden rules
1. Pushed to a shared branch? Use `revert`, never `reset`.
2. `reset --hard` only in a practice repo, or on your own unpushed local work.
3. Never `git push --force` on shared branches.

---

## Hour 5 — Lab: recover from three deliberately introduced mistakes

Start from a clean state:
```bash
git status
git log --oneline | head -5
```
For each mistake, **write down**: what you did, which command fixed it, and what you saw. You need these for the worksheet.

### Mistake 1: Unwanted edit (unstaged)
**Break it:**
```bash
echo "OOPS I deleted everything" > notes.md
cat notes.md
git status
```
**Diagnose:** `git diff notes.md` shows the notes were wiped.
**Fix:**
```bash
git restore notes.md
cat notes.md
git status
```
**Result:** The file is back to the last commit.

### Mistake 2: Staged the wrong file (a secret)
**Break it:**
```bash
echo "API_KEY=not-a-real-key" > config.txt
git add config.txt
git status
```
**Diagnose:** `git status` lists `config.txt` under "Changes to be committed", so it would be committed.
**Fix:**
```bash
git restore --staged config.txt
git status
echo "config.txt" >> .gitignore
git add .gitignore
git commit -m "Ignore local config file"
```
**Result:** The file is no longer staged, and `.gitignore` prevents the accident from happening again.

### Mistake 3: A bad commit
**Break it:**
```bash
echo "BROKEN CODE" > script.sh
git commit -am "Update script"
cat script.sh
git log --oneline | head -3
```
**Diagnose:** `git show HEAD` shows the bad change.
**Fix (safe, works even if already pushed):**
```bash
git revert HEAD --no-edit
cat script.sh
git log --oneline | head -4
```
**Result:** `script.sh` is restored, and history shows the bad commit plus its revert.

### Bonus Mistake 4: "I lost a commit with reset --hard"
```bash
echo "- precious work" >> notes.md
git commit -am "Add precious work"
git reset --hard HEAD~1
cat notes.md
git reflog | head -5
git reset --hard HEAD@{1}
cat notes.md
```
**Result:** The commit is recovered through `reflog`.

---

## Hour 6 — Worksheet, evidence, learning log, and push

### 1. The recovery worksheet
```bash
cat > recovery_worksheet.md << 'EOF'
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
...
EOF
```
Fill in the blanks in your own words, and adjust the table to match what you actually saw.

### 2. Evidence
```bash
{
  echo "=== LOG ===";    git log --oneline --graph --decorate
  echo; echo "=== REFLOG ==="; git reflog | head -15
  echo; echo "=== STATUS ===";  git status
  echo; echo "=== FILES ===";   git ls-files
} > ../day12_evidence.txt
cat ../day12_evidence.txt
```
**Screenshots:** `git status` before and after each fix, `git log --oneline` showing the revert commits, and the `git reflog` recovery.

### 3. Secret check before pushing
```bash
git ls-files
grep -rniE "password|token|secret|api[_-]?key|BEGIN (RSA|OPENSSH)" . --exclude-dir=.git
```
**Meaning:** The fake `API_KEY=not-a-real-key` must **not** appear in tracked files (`config.txt` is ignored). If any real secret shows up, fix it before pushing.

### 4. Learning log and commit
```bash
cat > learning_log.md << 'EOF'
# Day 12 learning log
1. restore discards unstaged edits; restore --staged unstages but keeps edits.
2. revert adds a new commit (safe); reset rewrites history (risky).
3. reflog can recover committed work after a bad reset.
4. One mistake or surprise: ...
EOF
cp ../day12_evidence.txt .
git add recovery_worksheet.md learning_log.md day12_evidence.txt
git commit -m "Add Day 12 recovery worksheet, learning log and evidence"
git status
git log --oneline | head
```

### 5. Push to a remote, from scratch

**Step 1: Create an empty repository on your host (GitHub, GitLab, etc.)**
- Name: `git-recovery-practice`
- **Private**, unless your mentor says otherwise
- **Do not** tick "Add a README", ".gitignore", or "license" (your local repo already has history, and extra files would clash)
- Copy the repository URL (HTTPS or SSH, whichever you set up on Day 10)

**Step 2: Connect and push**
```bash
git remote -v
git remote add origin <PASTE-YOUR-REPO-URL>
git remote -v
git branch -M main
git push -u origin main
git status
```
**What it does:**
- `git remote add origin <url>` links your local repo to the host.
- `git push -u origin main` uploads `main`; `-u` remembers the link so later you can type just `git push`.
- Authentication: use your token (HTTPS) or SSH key from Day 10. Never paste either into a file.

**Step 3: Verify in the browser.** You should see the files, the full history (including the revert commits), and the worksheet. No secrets.

**Step 4 (optional): push a practice branch**
```bash
git switch -c practice/recovery-notes
echo "Extra notes" >> notes.md
git commit -am "Add extra recovery notes"
git push -u origin practice/recovery-notes
git switch main
```

**If the push is rejected:** run `git pull --no-rebase`, resolve any conflict, then `git push`. **Do not** use `git push --force`.

### 6. Submission checklist

| Requirement | How to check | Done |
|---|---|---|
| Practice repo with history | `git log --oneline` | |
| Used `restore` (unstaged) | worksheet row 1 | |
| Used `restore --staged` | worksheet row 2 | |
| Used `revert` | worksheet row 3 | |
| Used `reset` only in the practice repo | Hour 4 | |
| Recovery worksheet complete | `recovery_worksheet.md` | |
| Pushed to the remote | browser | |
| No credentials committed | `grep` check | |

---

## Mentor Check: be ready to explain

1. What is the difference between `git restore <file>` and `git restore --staged <file>`?
2. Why can't you recover a file after `git restore <file>`?
3. What is the difference between `git revert` and `git reset`?
4. What are `--soft`, `--mixed`, and `--hard`?
5. Why is `reset` dangerous on a pushed branch, and what should you use instead?
6. What is `git reflog`, and when does it save you?
7. What does `git commit --amend` do, and when must you avoid it?
8. If you staged a secret, what do you do? And if you already pushed it? (Revoke it immediately; deleting the file is not enough because it stays in history.)

---

## Troubleshooting and Common Mistakes

| Problem | Cause and fix |
|---|---|
| `fatal: you must specify path(s) to restore` | You typed `git restore` alone. Add a file name (`git restore notes.md`) or `.` |
| `nothing to commit` after a restore | Good: the tree is clean |
| `pathspec did not match any file` | Wrong file name; run `ls` and check spelling |
| Used `git restore .` without checking | The edits are gone for good; run `git diff` first next time |
| Used `reset --hard` outside the practice repo | Try `git reflog` straight away to find the old commit |
| Push rejected | Run `git pull --no-rebase`, then push; never force-push |
| First push rejected after creating a README on the host | Start with an **empty** remote repo |

---

## Cheat Sheet

```bash
git status                              # what changed?
git diff                                # unstaged changes
git diff --staged                       # staged changes
git show HEAD                           # latest commit in detail
git log --oneline --graph --decorate    # history picture
git restore <file>                      # discard unstaged edits (permanent!)
git restore --staged <file>             # unstage, keep edits
git commit --amend -m "new message"     # fix last commit (unpushed only)
git revert <commit> --no-edit           # safe undo with a new commit
git reset --soft|--mixed|--hard HEAD~1  # move back (practice repo only)
git reflog                              # diary of HEAD, for rescues
git push -u origin main                 # first push
```

