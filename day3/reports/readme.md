# Linux Notes — Day 3: Reading, Editing, and Searching Text

**Author:** [Your Name]
**Date:** [YYYY-MM-DD]
**Internship:** 15-Day Linux & Git Internship Plan
**Day:** 3 of 15
**Daily commitment:** 6 hours
**Environment:** Ubuntu (VM / WSL / lab machine), Bash

---

## Table of Contents

1. [Hour 1 — cat, less, head, tail, wc, sort, uniq, nl](#hour-1)
2. [Hours 2–3 — nano, grep, find](#hours-23)
3. [Hour 4 — Pipes and Redirection](#hour-4)
4. [Hour 5 — Lab: Mock Application Log Analysis](#hour-5)
5. [Hour 6 — Review, Evidence, Submission](#hour-6)
6. [Command Journal](#command-journal)
7. [Deliverables Checklist](#deliverables-checklist)
8. [Key Takeaways](#key-takeaways)

---

<a id="hour-1"></a>
## Hour 1 — cat, less, head, tail, wc, sort, uniq, nl

### Learning objective
Inspect and summarize text files using standard Linux tools.

### Commands practiced

| Command | What it does |
|---------|--------------|
| `cat file` | Print entire file |
| `cat -n file` | Print with line numbers |
| `cat -A file` | Show hidden characters (`$` = end of line) |
| `less file` | Page through a file (q to quit, / to search) |
| `head file` | First 10 lines |
| `head -n 3 file` | First 3 lines |
| `tail file` | Last 10 lines |
| `tail -n 2 file` | Last 2 lines |
| `tail -n +3 file` | From line 3 to end |
| `wc file` | Lines, words, bytes |
| `wc -l file` | Lines only |
| `wc -w file` | Words only |
| `wc -c file` | Bytes only |
| `sort file` | Alphabetical sort |
| `sort -r file` | Reverse sort |
| `sort -u file` | Sort + unique |
| `sort -n file` | Numeric sort |
| `uniq` | Remove adjacent duplicates (sort first!) |
| `uniq -c` | Count occurrences |
| `uniq -d` | Only duplicates |
| `uniq -u` | Only unique lines |
| `nl file` | Number non-empty lines |
| `nl -ba file` | Number all lines |

### Examples run

```bash
cat fruits.txt
cat -n fruits.txt
less paragraph.txt          # Space/b to scroll, /word to search, q to quit
head -n 3 fruits.txt
tail -n 2 fruits.txt
wc -l fruits.txt
sort fruits.txt
sort -r fruits.txt
sort -u fruits.txt
sort -n numbers.txt
sort fruits.txt | uniq -c
sort fruits.txt | uniq -d
nl fruits.txt
nl -ba fruits.txt
