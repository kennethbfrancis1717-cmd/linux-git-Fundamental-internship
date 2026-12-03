# Day 7 — Shell Scripting Fundamentals

> A beginner-friendly, step-by-step guide. Every step explains **what it does** and **what it means**, so you understand your work and can explain it to your mentor.

**Learning objective:** Automate a small repeatable task with Bash.
**Daily deliverable:** A tested Bash script with usage notes and sample output.
**Working directory:** `~/internship/day7`

**Big picture:** A *shell script* is a text file containing commands that Bash runs one after another. Instead of typing the same commands every day, you write them once and run the file. That is **automation**.

---

## Quick Glossary (read this first)

| Word | Simple meaning |
|---|---|
| **Script** | A text file of commands that Bash runs in order |
| **Shebang (`#!/bin/bash`)** | First line of a script; tells Linux to run it with Bash |
| **Variable** | A named box that stores a value (`name="Kenneth"`) |
| **Comment (`#`)** | A note for humans; Bash ignores it |
| **Quoting** | Using `" "` or `' '` to control how text is read |
| **Command substitution `$(...)`** | Runs a command and inserts its output |
| **Argument** | A value you pass to a script when running it (`./script.sh value`) |
| **Exit code** | A number a command returns when it finishes: `0` = success, other = failure |
| **Condition (`if`)** | Make a decision: do this only when something is true |
| **Loop (`for`, `while`)** | Repeat commands several times |
| **Executable** | A file with the `x` permission, so it can be run directly |

---

## Setup

```bash
cd ~/internship
mkdir day7 && cd day7
pwd
```
**What it does:** Creates today's folder, moves into it, and shows where you are.

---

## Hour 1 — Shebang, variables, comments, and quoting

### Step 1: Write your first script
```bash
nano hello.sh
```
Type the following, then save (`Ctrl+O`, `Enter`) and exit (`Ctrl+X`):
```bash
#!/bin/bash
# This is a comment: my first script
name="Kenneth"
echo "Hello, $name"
echo 'Hello, $name'
echo "Today is $(date +%F)"
```
Run it:
```bash
bash hello.sh
```

### What each part means

| Part | Meaning |
|---|---|
| `#!/bin/bash` | **Shebang.** Tells Linux which program runs the file |
| `# ...` | **Comment.** Ignored by Bash |
| `name="Kenneth"` | **Variable.** Stores a value. **No spaces** around `=` |
| `$name` | Uses (reads) the variable's value |
| `$(date +%F)` | **Command substitution.** Runs `date` and inserts the result, e.g. `2026-12-03` |

### Quoting (a very common mentor question)

| Quote type | Behaviour | Example output |
|---|---|---|
| `"double quotes"` | Variables **are expanded** | `Hello, Kenneth` |
| `'single quotes'` | Everything is **literal** | `Hello, $name` |

Always put variables in double quotes (`"$name"`). If a value contains spaces, unquoted variables break.

### Step 2: See the quoting difference live
```bash
file="my notes.txt"
echo $file        # unquoted
echo "$file"      # quoted (the safe habit)
```

---

## Hours 2–3 — read, exit codes, arguments, if/else, loops

### Hour 2, Part A: `read` and `echo`
```bash
nano greet.sh
```
```bash
#!/bin/bash
read -p "Enter your name: " username
echo "Welcome, $username"
```
```bash
bash greet.sh
```
**Meaning:** `read` waits for the user to type and stores the answer in a variable. `-p` shows a prompt message. `echo` prints text.

### Hour 2, Part B: Exit codes

Every command finishes with a number: **0 = success, anything else = failure.** The special variable `$?` holds the exit code of the last command.
```bash
ls /etc
echo $?            # 0 means it worked
ls /nonexistent
echo $?            # 2 means it failed
```
Inside your own script you choose the code:
```bash
exit 0             # "all good"
exit 1             # "something went wrong"
```
**Meaning:** Exit codes let other programs (and you) know whether a script succeeded, without reading its text output.

### Hour 2, Part C: Positional arguments
```bash
nano args.sh
```
```bash
#!/bin/bash
echo "Script name: $0"
echo "First argument: $1"
echo "Second argument: $2"
echo "All arguments: $@"
echo "Number of arguments: $#"
```
```bash
bash args.sh apple banana cherry
```

| Variable | Meaning |
|---|---|
| `$0` | The script's own name |
| `$1`, `$2`, ... | First, second, ... argument given when running the script |
| `$@` | All arguments |
| `$#` | How many arguments were given |

### Hour 3, Part A: `if / elif / else`
```bash
nano check.sh
```
```bash
#!/bin/bash
if [ $# -eq 0 ]; then
    echo "Usage: $0 <filename>"
    exit 1
fi

if [ -f "$1" ]; then
    echo "$1 exists and is a file"
elif [ -d "$1" ]; then
    echo "$1 is a directory"
else
    echo "$1 does not exist"
fi
```
```bash
bash check.sh /etc/hostname
bash check.sh /etc
bash check.sh nothing
bash check.sh
```

**Meaning of the tests** (written inside `[ ... ]`, with spaces inside the brackets):

| Test | True when |
|---|---|
| `-f path` | it is a regular file |
| `-d path` | it is a directory |
| `-e path` | it exists |
| `-eq`, `-ne`, `-gt`, `-lt` | numbers are equal, not equal, greater, less |
| `"$a" = "$b"` | strings are equal |

`fi` closes an `if` block. The first check (`$# -eq 0`) asks "did the user give no arguments?", then prints usage and stops with exit code 1.

### Hour 3, Part B: Loops
```bash
nano loops.sh
```
```bash
#!/bin/bash
# for loop over a list
for fruit in apple banana cherry; do
    echo "Fruit: $fruit"
done

# for loop over numbers
for i in 1 2 3 4 5; do
    echo "Count: $i"
done

# for loop over files
for f in *.sh; do
    echo "Script found: $f"
done

# while loop
n=1
while [ $n -le 3 ]; do
    echo "n is $n"
    n=$((n+1))
done
```
```bash
bash loops.sh
```
**Meaning:** `for` repeats once per item in a list. `while` repeats as long as a condition is true. `do ... done` wraps the repeated part. `$((n+1))` does arithmetic.

---

## Hour 4 — Make a script executable and run it

So far you used `bash script.sh`. Now run the script directly, like a normal program.

```bash
ls -l hello.sh              # -rw-r--r--  (no x yet)
./hello.sh                  # Permission denied
chmod +x hello.sh           # add execute permission
ls -l hello.sh              # -rwxr-xr-x
./hello.sh                  # works
```

**Meaning:**
- `chmod +x` adds the **execute** permission (you learned permissions on Day 4).
- `./` means "run the file from the **current folder**". Linux does not search the current folder automatically, for safety.
- The shebang line tells Linux to use Bash for the file.

**Optional: run it from anywhere**
```bash
mkdir -p ~/bin
cp hello.sh ~/bin/
~/bin/hello.sh
```

**Debugging tip:**
```bash
bash -x hello.sh            # shows each command as it runs
```

---

## Hour 5 — Lab: dated backup folder script with status report

**Goal:** `backup.sh <source_folder>` copies a folder into a new, dated backup folder and reports success or failure.

### Step 1: Create test data
```bash
mkdir -p ~/internship/day7/testdata
cd ~/internship/day7
echo "report one" > testdata/report1.txt
echo "report two" > testdata/report2.txt
echo "notes" > testdata/notes.txt
ls testdata
```

### Step 2: Write the script
```bash
nano backup.sh
```
```bash
#!/bin/bash
# backup.sh - create a dated backup of a folder and report status
# Usage: ./backup.sh <source_folder> [backup_root]

# 1. Check arguments
if [ $# -lt 1 ]; then
    echo "Usage: $0 <source_folder> [backup_root]"
    exit 1
fi

SOURCE="$1"
BACKUP_ROOT="${2:-$HOME/internship/day7/backups}"   # default if 2nd argument is missing
DATE=$(date +%Y-%m-%d_%H-%M-%S)
DEST="$BACKUP_ROOT/backup_$DATE"

# 2. Check the source exists
if [ ! -d "$SOURCE" ]; then
    echo "ERROR: source folder '$SOURCE' does not exist"
    exit 2
fi

# 3. Create the destination
mkdir -p "$DEST"
if [ $? -ne 0 ]; then
    echo "ERROR: could not create $DEST"
    exit 3
fi

# 4. Copy the files
cp -r "$SOURCE"/. "$DEST"/
if [ $? -eq 0 ]; then
    COUNT=$(find "$DEST" -type f | wc -l)
    echo "SUCCESS: backed up $COUNT file(s)"
    echo "From: $SOURCE"
    echo "To:   $DEST"
    exit 0
else
    echo "ERROR: copy failed"
    exit 4
fi
```

### Step 3: Make it executable
```bash
chmod +x backup.sh
```

### Step 4: Test every case
```bash
./backup.sh                          # no argument: usage message, exit 1
echo "exit code: $?"
./backup.sh nofolder                 # missing source, exit 2
echo "exit code: $?"
./backup.sh testdata                 # success, exit 0
echo "exit code: $?"
sleep 1
./backup.sh testdata                 # a second dated backup
ls -l backups
ls backups/*/
```

### What each part of the script means

| Line | Meaning |
|---|---|
| `${2:-default}` | Use argument 2, **or** the default if it is missing |
| `DATE=$(date +%Y-%m-%d_%H-%M-%S)` | Timestamp in a variable; makes every backup name unique |
| `[ ! -d "$SOURCE" ]` | `!` means NOT: "if the source is not a directory" |
| `mkdir -p` | Create the folder (and parents), no error if it already exists |
| `$?` | Exit code of the command just before |
| `cp -r "$SOURCE"/. "$DEST"/` | Copy everything inside the source, including subfolders |
| `find ... \| wc -l` | Count files: `find` lists them, `wc -l` counts the lines |
| Different `exit` numbers | Each failure has its own code, so the caller knows what went wrong |

### Evidence
```bash
{ ./backup.sh testdata; echo "exit code: $?"; ls -l backups; } > sample_output.txt 2>&1
```
**What it does:** Runs the script, prints its exit code, lists the backups, and saves all of it into one file.

---

## Hour 6 — Review, learning log, evidence, and submission

### Deliverable: tested Bash script + usage notes + sample output

**1. Usage notes** (`USAGE.md`):
```markdown
# backup.sh usage
Purpose: Create a dated backup of a folder and report status.
Usage:   ./backup.sh <source_folder> [backup_root]
Default backup location: ~/internship/day7/backups
Exit codes: 0 success, 1 missing argument, 2 source not found,
            3 cannot create destination, 4 copy failed
Example:  ./backup.sh testdata
```

**2. Test table** (fill in the **Actual** column with what you really saw):

| Test | Command | Expected | Actual | Exit code |
|---|---|---|---|---|
| No arguments | `./backup.sh` | Usage message | _fill in_ | 1 |
| Missing source | `./backup.sh nofolder` | ERROR: source not found | _fill in_ | 2 |
| Valid source | `./backup.sh testdata` | SUCCESS, 3 files | _fill in_ | 0 |
| Second run | `./backup.sh testdata` | New dated folder | _fill in_ | 0 |

**3. Learning log** (`learning_log.md`, 3 to 5 short lines):
1. What a shebang is, and why scripts need `chmod +x`.
2. The difference between single and double quotes.
3. What exit codes are, and why `0` means success.
4. One mistake or surprise I had today (for example: a space around `=`, or a missing `fi`).

**4. Final folder check**
```bash
ls -l ~/internship/day7
```
Expected: `hello.sh`, `greet.sh`, `args.sh`, `check.sh`, `loops.sh`, `backup.sh`, `testdata/`, `backups/`, `sample_output.txt`, `USAGE.md`, `learning_log.md`, plus your screenshots.

---

## Mentor Check: be ready to explain

1. What does `#!/bin/bash` do?
2. What is the difference between `"$var"` and `'$var'`?
3. What do `$0`, `$1`, `$#`, and `$@` mean?
4. What does exit code `0` mean, and how do you read it with `$?`
5. Why do you need `chmod +x`, and what does `./` do?
6. How does your script avoid overwriting an earlier backup? (the timestamp)
7. What happens if the source folder does not exist? (exit code 2)

---

## Common Beginner Mistakes

| Mistake | Correct way |
|---|---|
| `name = "x"` (spaces around `=`) | `name="x"` |
| `[-f "$1"]` (no spaces in brackets) | `[ -f "$1" ]` |
| Forgetting `then`, `fi`, or `done` | Every `if` needs `then ... fi`; every loop needs `do ... done` |
| `echo $file` with spaces in the value | `echo "$file"` |
| `Permission denied` when running `./script.sh` | Run `chmod +x script.sh` |

---

## Cheat Sheet

```bash
#!/bin/bash                        # shebang (first line)
name="value"                       # variable (no spaces around =)
echo "$name"                       # use a variable (double quotes)
today=$(date +%F)                  # command substitution
read -p "Prompt: " answer          # ask the user
$1 $2 $# $@ $0                     # arguments
$?                                 # exit code of last command
exit 0                             # success      exit 1   failure
if [ -f "$f" ]; then ... fi        # condition
for x in a b c; do ... done        # loop
chmod +x script.sh && ./script.sh  # make executable and run
bash -x script.sh                  # debug mode
```
