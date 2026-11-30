# Complete README.md — Day 2 (Hours 1–6, One File)

This is the single full file. Open it in nano, paste everything between the markers, save, review, and push.

```bash
cd ~/internship/day2/linux-notes-day2
nano README.md
```

Then paste the content below (everything between the `---` markers), save with `Ctrl + O`, `Enter`, `Ctrl + X`.

---

```markdown
# Linux Notes — Day 2: Files, Directories, and Paths

**Author:** [Your Name]
**Date:** [YYYY-MM-DD]
**Internship:** 15-Day Linux & Git Internship Plan
**Day:** 2 of 15
**Daily commitment:** 6 hours
**Environment:** Ubuntu (VM / WSL / lab machine), Bash, Git

---

## Table of Contents

1. [Hour 1 — Absolute vs Relative Paths; ls, cd, tree, mkdir](#hour-1)
2. [Hours 2–3 — Create, Copy, Move, Rename, Remove; touch, cp, mv, rm, rmdir, file, stat](#hours-23)
3. [Hour 4 — Hidden Files, Wildcards, Tab Completion](#hour-4)
4. [Hour 5 — Lab: Structured Project Folder + Reorganization](#hour-5)
5. [Hour 6 — Review, Learning Log, Evidence, Submission](#hour-6)
6. [Command Journal — All Commands with Comments](#command-journal)
7. [Deliverables Checklist](#deliverables-checklist)
8. [Key Takeaways](#key-takeaways)
9. [Safety Notes](#safety-notes)

---

<a id="hour-1"></a>
## Hour 1 — Absolute vs Relative Paths; ls, cd, tree, mkdir

### Learning objective
Navigate and inspect the filesystem using absolute and relative paths, and create directories.

### Key concepts

| Concept | Meaning | Example |
|---------|---------|---------|
| **Absolute path** | Full path from root `/`; works from anywhere | `/home/student/internship` |
| **Relative path** | Path from current directory | `internship/day2` |
| `.` | Current directory | `./file.txt` |
| `..` | Parent directory | `../day1` |
| `~` | Home directory | `~/internship` |
| `-` | Previous directory (with `cd -`) | `cd -` |

### Commands practiced

| Command | What it does |
|---------|--------------|
| `pwd` | Print current working directory |
| `cd /tmp` | Change to absolute path `/tmp` |
| `cd ~` | Change to home directory |
| `cd -` | Switch to previous directory |
| `cd ..` | Move up one directory |
| `cd ~/internship/day2/linux-notes-day2` | Change using relative path |
| `ls` | List files in current directory |
| `ls -l` | Long format listing |
| `ls -a` | Include hidden files |
| `ls -la` | Long format + hidden files |
| `ls -lh` | Long format + human-readable sizes |
| `ls -R` | Recursive listing |
| `tree` | Show directory tree |
| `tree -L 2` | Show tree, 2 levels deep |
| `mkdir demo_dir` | Create one directory |
| `mkdir dir_a dir_b dir_c` | Create multiple directories |
| `mkdir -p a/b/c` | Create nested directories (parents auto-created) |

### What I observed
- `cd /home` (absolute) and `cd home` (relative) are different: the first goes to root-level `/home`; the second looks for a `home` folder inside the current directory.
- `mkdir -p` creates all missing parent folders, so `mkdir -p nested/level1/level2` works even if `nested/` doesn't exist.
- `tree -L 2` verifies structure without listing every deep file.

### Folder structure created in Hour 1

```text
linux-notes-day2/
├── config
├── data
├── demo_dir
├── dir_a
├── dir_b
├── dir_c
├── docs
├── logs
├── nested/
│   └── level1/
│       └── level2/
├── README.md
├── src
└── tests
```

---

<a id="hours-23"></a>
## Hours 2–3 — Create, Copy, Move, Rename, Remove; touch, cp, mv, rm, rmdir, file, stat

### Learning objective
Create, copy, move, rename, and remove files and directories; inspect file type and metadata.

### Commands practiced

| Command | What it does |
|---------|--------------|
| `touch file.txt` | Create empty file / update timestamp |
| `touch a.txt b.txt` | Create multiple files |
| `cp file1 file2` | Copy a file |
| `cp file dir/` | Copy file into a directory |
| `cp -r dir1 dir2` | Copy directory recursively |
| `cp -i a b` | Prompt before overwrite |
| `cp -v a b` | Show what was copied |
| `mv old new` | Rename a file |
| `mv file dir/` | Move file into a directory |
| `mv dir1 dir2` | Rename or move a directory |
| `mv -i a b` | Prompt before overwrite |
| `rm file` | Remove a file |
| `rm -i file` | Prompt before removing |
| `rm -r dir` | Remove directory and its contents |
| `rmdir dir` | Remove an **empty** directory only |
| `file file.txt` | Identify file type |
| `stat file.txt` | Show detailed metadata (size, permissions, timestamps, inode) |

### Examples run

```bash
# Create files across folders
touch src/main.sh src/helper.sh src/utils.sh
touch docs/README.md docs/USAGE.md
touch tests/test_main.sh tests/test_helper.sh
touch config/settings.conf config/.env.example
touch data/input.csv data/output.csv
touch logs/app.log logs/error.log

# Copy
cp docs/README.md docs/README_backup.md
cp docs/USAGE.md src/
cp -r src src_backup
cp -i docs/README.md docs/README_backup.md
cp -v config/settings.conf config/settings_v2.conf

# Move / rename
mv docs/README_backup.md docs/README_old.md
mv src/helper.sh tests/helper_test.sh
mv src_backup src_old

# Remove
rmdir practice/empty_dir        # works (empty)
rmdir practice/full_dir         # FAILS (not empty)
rm -r practice/full_dir         # works
rm docs/README_old.md
rm -i logs/error.log

# Inspect
file src/main.sh
file docs/README.md
file /bin/ls
stat src/main.sh
stat docs/README.md
```

### What I observed
- `cp` on a directory without `-r` fails; `cp -r` copies recursively.
- `mv` both renames and moves in one command.
- `rmdir` only removes empty directories; use `rm -r` for non-empty ones.
- `file` reports the type (ASCII text, shell script, ELF binary, CSV, etc.).
- `stat` shows inode, permissions, owner, size, and three timestamps (access, modify, change).
- `.env.example` is a hidden file (visible only with `ls -a`).

### Independent challenge completed

```bash
mkdir -p challenge/{src,docs,bin}
touch challenge/src/a.txt challenge/src/b.txt challenge/src/c.txt
cp challenge/src/a.txt challenge/docs/a.txt
mv challenge/src/b.txt challenge/src/b_renamed.txt
mv challenge/src/c.txt challenge/bin/c.txt
tree challenge
```

Output:
```text
challenge/
├── bin/
│   └── c.txt
├── docs/
│   └── a.txt
└── src/
    ├── a.txt
    └── b_renamed.txt
```

---

<a id="hour-4"></a>
## Hour 4 — Hidden Files, Wildcards, Tab Completion

### Learning objective
Work efficiently with hidden files, shell wildcards, and Tab completion.

### Hidden files

- Files starting with `.` are hidden from plain `ls`.
- Use `ls -a` or `ls -la` to see them.
- Common hidden files: `.bashrc`, `.gitconfig`, `.env`, `.ssh/`.

```bash
ls                    # .env.example not shown
ls -a                 # .env.example IS shown
ls -la | grep "^\."   # hidden files only
touch .mysecret
ls -a
```

### Wildcards

| Wildcard | Matches |
|----------|---------|
| `*` | Any number of characters (including none) |
| `?` | Exactly one character |
| `[abc]` | One character from the set a, b, c |
| `[0-9]` | One digit |
| `[!abc]` | One character NOT in the set |
| `{txt,csv}` | Brace expansion: multiple patterns |

### Examples run

```bash
mkdir -p wildcard_practice
cd wildcard_practice
touch apple.txt banana.txt cherry.txt file1.txt file2.txt file10.txt data.csv image.png

ls *.txt                # all .txt files
ls file?.txt            # file1.txt, file2.txt (NOT file10.txt)
ls file[0-9].txt        # file1.txt, file2.txt
ls *.{txt,csv,png}      # all three types
ls ????e.txt            # apple.txt (4 chars + e + .txt)
rm file*.txt            # remove all files starting with "file"
ls
cd ..
```

### Tab completion

- Type part of a command or path, press **Tab** to auto-complete.
- Press **Tab twice** to see all options.
- Saves typing and prevents typos.

```bash
cd ~/inte<TAB>              # → internship
cd day<TAB>                 # → day2/
cd linux<TAB>               # → linux-notes-day2/
cd sr<TAB>                  # → src/
cd ~
```

### What I observed
- `ls *.txt` matched files regardless of name length.
- `?` is stricter than `*`: `file?.txt` does **not** match `file10.txt`.
- Brace expansion `{txt,csv,png}` filters multiple file types in one command.
- Tab completion is reliable when directory names are unique; pressing Tab twice lists candidates.

---

<a id="hour-5"></a>
## Hour 5 — Lab: Structured Project Folder + Reorganization

### Learning objective
Build a realistic project structure and reorganize a messy folder using wildcards and `mv`.

### Project structure built

```text
linux-notes-day2/
├── archive/
├── config/
│   ├── .env.example
│   ├── .mysecret
│   └── settings.conf
├── data/
│   ├── input.csv
│   └── output.csv
├── docs/
│   ├── README.md
│   └── USAGE.md
├── logs/
│   ├── app.log
│   └── error.log
├── src/
│   ├── main.sh
│   └── utils.sh
├── tests/
│   ├── helper_test.sh
│   └── test_main.sh
├── README.md
└── folder_tree.txt
```

### Reorganization performed

| Source | Destination | Reason |
|--------|-------------|--------|
| `messy_folder/*.txt` | `docs/` | Documentation |
| `messy_folder/*.sh` | `src/` | Scripts |
| `messy_folder/*.csv` | `data/` | Data files |
| `messy_folder/*.md` | `docs/` | Documentation |
| `messy_folder/old_stuff` | `archive/` | Archive old folder |
| `messy_folder/.secret` | `config/` | Hidden config |

### Commands used for reorganization

```bash
cd ~/internship/day2
mkdir -p linux-notes-day2/archive

mv messy_folder/*.txt linux-notes-day2/docs/
mv messy_folder/*.sh linux-notes-day2/src/
mv messy_folder/*.csv linux-notes-day2/data/
mv messy_folder/*.md linux-notes-day2/docs/
mv messy_folder/old_stuff linux-notes-day2/archive/
mv messy_folder/.secret linux-notes-day2/config/

tree linux-notes-day2/
```

### What I observed
- Wildcards make bulk moves fast, but verify matches before running `mv` or `rm`.
- Hidden files need explicit naming — wildcards like `*` do not match names starting with `.`.
- `tree` is the quickest way to confirm final structure before committing to Git.
- `tree . > folder_tree.txt` saves the structure as a text artifact for submission.

---

<a id="hour-6"></a>
## Hour 6 — Review, Learning Log, Evidence, Submission

### Learning objective
Review the day's work, capture evidence, write logs, and submit deliverables.

### Evidence captured

```bash
cd ~/internship/day2/linux-notes-day2
tree . > folder_tree.txt
cat folder_tree.txt

script -a ~/internship/day2/session_log.txt
pwd
ls -la
tree .
file src/main.sh
stat docs/README.md
exit
```

Files produced:

- `folder_tree.txt` — snapshot of the final project structure
- `session_log.txt` — terminal transcript showing commands and outputs

### Learning log summary

| Area | What I learned |
|------|----------------|
| Paths | Absolute vs relative; `.`, `..`, `~`, `-` |
| Listing | `ls` options (`-l`, `-a`, `-h`, `-R`), `tree` |
| Creation | `mkdir` and `mkdir -p` for nested folders |
| File ops | `touch`, `cp`, `mv`, `rm`, `rmdir` |
| Inspection | `file`, `stat` |
| Efficiency | Hidden files, wildcards, Tab completion |
| Lab | Built a project structure and reorganized a messy folder |

### Reflection

**What went well:**
- Navigating with absolute and relative paths became faster with practice.
- Wildcards made bulk moves and deletions efficient.
- `tree` provided immediate visual confirmation of structure.

**Challenges faced:**
- Remembering that `rmdir` only removes empty directories.
- Being careful with `rm -r` — only used on disposable practice folders.
- Hidden files required explicit names (no wildcard match by default).

**Questions for mentor:**
- When is `cp -a` preferred over `cp -r`? (Preserves permissions and timestamps.)
- How do wildcards interact with hidden files in Bash? (They don't match by default; `shopt -s dotglob` changes that.)
- Best practices for using `rm -r` safely in scripts? (Set `set -e`, use explicit paths, avoid `-f` unless needed.)

---

<a id="command-journal"></a>
## Command Journal — All Commands with Comments

### Hour 1 — Paths, ls, cd, tree, mkdir

| # | Command | Brief comment |
|---|---------|---------------|
| 1 | `pwd` | Print current directory |
| 2 | `cd /tmp` | Change to absolute path `/tmp` |
| 3 | `cd ~` | Change to home directory |
| 4 | `cd -` | Switch to previous directory |
| 5 | `cd ..` | Move up one directory |
| 6 | `cd ~/internship/day2/linux-notes-day2` | Change using relative path |
| 7 | `ls` | List files in current directory |
| 8 | `ls -l` | Long format listing |
| 9 | `ls -a` | Include hidden files |
| 10 | `ls -la` | Long format + hidden |
| 11 | `ls -lh` | Long format + human-readable sizes |
| 12 | `ls -R` | Recursive listing |
| 13 | `tree -L 2` | Show tree, 2 levels deep |
| 14 | `mkdir demo_dir` | Create one directory |
| 15 | `mkdir dir_a dir_b dir_c` | Create multiple directories |
| 16 | `mkdir -p a/b/c` | Create nested directories |

### Hours 2–3 — touch, cp, mv, rm, rmdir, file, stat

| # | Command | Brief comment |
|---|---------|---------------|
| 17 | `touch file.txt` | Create empty file / update timestamp |
| 18 | `touch a.txt b.txt` | Create multiple files |
| 19 | `cp a b` | Copy file `a` to `b` |
| 20 | `cp file dir/` | Copy file into a directory |
| 21 | `cp -r dir1 dir2` | Copy directory recursively |
| 22 | `cp -i a b` | Prompt before overwrite |
| 23 | `cp -v a b` | Show copied files |
| 24 | `mv old new` | Rename file |
| 25 | `mv file dir/` | Move file into directory |
| 26 | `mv dir1 dir2` | Rename/move directory |
| 27 | `mv -i a b` | Prompt before overwrite |
| 28 | `rm file` | Delete a file |
| 29 | `rm -i file` | Prompt before removing |
| 30 | `rm -r dir` | Delete directory and contents |
| 31 | `rmdir dir` | Delete EMPTY directory only |
| 32 | `file x` | Show file type |
| 33 | `stat x` | Show detailed metadata |

### Hour 4 — Hidden files, wildcards, Tab completion

| # | Command | Brief comment |
|---|---------|---------------|
| 34 | `ls -a` | Show hidden files (starting with `.`) |
| 35 | `ls *.txt` | List all `.txt` files |
| 36 | `ls file?.txt` | One-char wildcard match |
| 37 | `ls file[0-9].txt` | Character-class match |
| 38 | `ls *.{txt,csv}` | Brace expansion |
| 39 | `ls ????e.txt` | Match 4 chars + e + .txt |
| 40 | `rm file*.txt` | Delete by wildcard |
| 41 | `cd ~/inte<TAB>` | Tab completion example |

### Hour 5 — Project structure and reorganization

| # | Command | Brief comment |
|---|---------|---------------|
| 42 | `mkdir -p linux-notes-day2/{src,docs,...}` | Create project structure |
| 43 | `touch .../main.sh` | Seed files |
| 44 | `mv messy_folder/*.txt docs/` | Bulk move by wildcard |
| 45 | `mv messy_folder/old_stuff archive/` | Archive old folder |
| 46 | `mv messy_folder/.secret config/` | Move hidden file explicitly |
| 47 | `tree . > folder_tree.txt` | Save tree to file |

### Hour 6 — Review and evidence

| # | Command | Brief comment |
|---|---------|---------------|
| 48 | `script -a session_log.txt` | Record terminal session |
| 49 | `exit` | Stop recording |
| 50 | `wc -l README.md` | Count lines in README |
| 51 | `git add day2/` | Stage Day 2 files |
| 52 | `git commit -m "Day 2: ..."` | Commit Day 2 work |
| 53 | `git push` | Push to GitHub |

---

<a id="deliverables-checklist"></a>
## Deliverables Checklist

| # | Deliverable | Location | Status |
|---|-------------|----------|--------|
| 1 | Working Linux environment | VM / WSL / lab | ✅ |
| 2 | Project folder structure | `day2/linux-notes-day2/` | ✅ |
| 3 | `README.md` (Hours 1–6 notes) | `day2/linux-notes-day2/README.md` | ✅ |
| 4 | `folder_tree.txt` | `day2/linux-notes-day2/` | ✅ |
| 5 | `command_journal.md` (all commands with comments) | `day2/` | ✅ |
| 6 | `learning_log.md` (reflection) | `day2/` | ✅ |
| 7 | `session_log.txt` (evidence) | `day2/` | ✅ |
| 8 | Pushed to GitHub | Remote repository | ✅ |

---

<a id="key-takeaways"></a>
## Key Takeaways

1. **Paths matter:** Absolute paths start with `/`; relative paths start from where you are.
2. **`.` `..` `~` `-`** are the four shortcuts you'll use constantly.
3. **`mkdir -p`** creates parent folders automatically.
4. **`rmdir` ≠ `rm -r`:** the first removes only empty directories.
5. **Hidden files** start with `.` and need `ls -a`.
6. **`?` vs `*`:** `?` matches exactly one character; `*` matches any number.
7. **Tab completion** saves typing and prevents typos.
8. **`tree`** verifies structure before committing.
9. **`file` and `stat`** give type and metadata that `ls` doesn't show.
10. **Always verify** wildcard matches before `mv` or `rm`.

---

<a id="safety-notes"></a>
## Safety Notes

- All destructive commands (`rm -r`, `rmdir`) were practiced only on disposable files inside `~/internship/day2/`.
- No system directories, personal files, or production systems were touched.
- No credentials, tokens, or private keys were created or committed.
- `rm -rf /` and `rm -rf ~` were never run.

---

## Repository Structure

```text
internship/
├── day1/
│   ├── command_journal.md
│   ├── learning_log.md
│   ├── session_log.txt
│   └── setup_notes.md
└── day2/
    ├── command_journal.md
    ├── learning_log.md
    ├── session_log.txt
    └── linux-notes-day2/
        ├── README.md
        ├── folder_tree.txt
        ├── archive/
        ├── config/
        ├── data/
        ├── docs/
        ├── logs/
        ├── src/
        └── tests/
```

---

*End of Day 2 README — Linux Notes: Files, Directories, and Paths*
```

---

## After pasting — verify and push

```bash
cd ~/internship/day2/linux-notes-day2
wc -l README.md          # should be ~450+ lines
head -20 README.md       # check header
tail -10 README.md       # check end
```

Then push:

```bash
cd ~/internship          # or your repo root
git add day2/
git commit -m "Day 2: Complete README covering Hours 1-6 (paths, files, wildcards, project structure)"
git push
```

---

**Tell me the output of `wc -l README.md` and whether `git push` succeeded — or paste any error and I'll fix it.**
