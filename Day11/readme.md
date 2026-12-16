# Day 11 — Pull Requests, Reviews, and Collaboration Workflow

> A beginner-friendly, step-by-step guide. Every step explains **what it does** and **what it means**, so you can explain it to your mentor.

**Learning objective:** Practice a team-style contribution and review process.
**Daily deliverable:** One pull request, or a simulated review record, with actionable comments.
**Working repository:** `internship-remote-lab` (the repo you cloned on Day 10)
**Working directory:** `~/internship/day10/internship-remote-lab`

> **Golden rule:** Never put passwords, tokens, or private keys in code, commits, pull request text, comments, or screenshots.

---

## Quick Glossary (read this first)

| Word | Simple meaning |
|---|---|
| **Pull request (PR)** | A request to merge your branch into another branch, with discussion and review (GitHub, Bitbucket) |
| **Merge request (MR)** | The same idea on GitLab |
| **Base branch** | The branch your changes should go **into** (usually `main`) |
| **Compare branch** | The branch that **contains** your changes |
| **Diff** | The lines added (`+`) and removed (`-`) |
| **Author** | The person who wrote the change |
| **Reviewer** | The person who reads the change and gives feedback |
| **Issue (task)** | A written description of work to do, with a number like `#1` |
| **Approve** | A reviewer says "this is good to merge" |
| **Request changes** | A reviewer says "please fix these things first" |
| **Squash / merge commit / rebase** | Three ways to combine a PR into `main` |

---

## The Big Picture

```
Issue (task) → feature branch → commits → push → Pull Request
                                                      │
                                      review, comments, fixes
                                                      │
                                         approve → merge into main
                                                      │
                                   pull main locally, delete the branch
```

**Why not push straight to `main`?** `main` is the stable version everyone depends on. A pull request gives you a **second pair of eyes**, catches mistakes early, and records **why** a change was made.

---

## Setup

```bash
cd ~/internship/day10/internship-remote-lab
git switch main
git pull
git status
git log --oneline | head
```
**What it does:** Moves into your cloned repo, switches to `main`, and brings it up to date. `git status` should say `working tree clean`.

If the repo is missing, clone it again (Day 10):
```bash
mkdir -p ~/internship/day10 && cd ~/internship/day10
git clone <YOUR-REPO-URL> internship-remote-lab
cd internship-remote-lab
```

---

## Hour 1 — Understand pull requests and review etiquette

### What a pull request contains

| Part | Purpose |
|---|---|
| **Title** | One short line saying what changed |
| **Description** | Why, what, how to test, and the linked task |
| **Commits** | The steps taken |
| **Files changed** | The diff the reviewer reads |
| **Conversation** | Comments, questions, and replies |

### Review etiquette (very important for interns)

**When you write a PR (author):**
- Keep it **small and focused**: one purpose per PR.
- Write a clear description. Do not make the reviewer guess.
- Test your change before asking for review.
- Accept feedback politely. Reviewers help the **code**; they are not judging **you**.

**When you review (reviewer):**
- Be **kind and specific**. Comment on the code, not the person.
- Explain **why**, and suggest a fix when you can.
- Separate **must-fix** from **nice-to-have** (label tiny style points with "Nit:").
- Ask questions instead of making assumptions.
- Praise good work too.

| Instead of | Say |
|---|---|
| "This is wrong." | "This might fail when the folder does not exist. Could we add a check?" |
| "Bad name." | "Could we rename `x` to `backup_dir` so it is clearer?" |
| "Why did you do this?" | "Can you explain why you chose this approach? I would have tried..." |

### The three review questions

1. **Clarity:** Can I understand it? Are names and descriptions clear?
2. **Correctness:** Does it work? What happens with bad input?
3. **Scope:** Does it do only what the task asked, with no unrelated changes?

---

## Hours 2–3 — Open a pull request and write a useful description

### Hour 2: Create the task, the branch, and the commits

**Step 1: Create the task (issue)**

In the browser, open your repo, click **Issues**, then **New issue**.
- **Title:** `Add a project structure section to the README`
- **Description:**
```
## Goal
Explain the folder layout so new interns can find things quickly.

## Acceptance criteria
- README has a "Project structure" section
- README has a "How to clone" section
- No secrets or personal data included
```
Submit it and note the number (for example `#1`).

If your host has no issues, write the task in a file named `TASK.md` and refer to it in the PR instead.

**Step 2: Create a clearly named feature branch**
```bash
git switch main
git pull
git switch -c docs/readme-structure
```
**Branch naming tip:** use a short prefix and a description: `docs/readme-structure`, `feature/backup-script`, `fix/typo-in-usage`. Avoid names like `test` or `mybranch`.

**Step 3: Make small, logical commits**

Commit 1:
```bash
cat >> README.md << 'EOF'

## Project structure
- README.md : project overview
- scripts/ : helper scripts
- notes/ : learning notes
EOF
git add README.md
git commit -m "Add project structure section to README"
```

Commit 2:
```bash
cat >> README.md << 'EOF'

## How to clone
Run: git clone <repository-url>
Then: cd internship-remote-lab
EOF
git add README.md
git commit -m "Add clone instructions to README"
```

**Step 4: Review your own work first (a habit of good authors)**
```bash
git status
git diff main..docs/readme-structure
git log --oneline main..docs/readme-structure
```
**Meaning:** Read your own diff as if you were the reviewer, and fix typos before anyone else sees them.

**Step 5: Push the branch**
```bash
git push -u origin docs/readme-structure
```
**Meaning:** Uploads the branch to the remote. `-u` links it so later `git push` and `git pull` need no extra words. The terminal often prints a link to open a pull request.

### Hour 3: Open the pull request and write a good description

**Step 1: Open the PR**

In the browser, click **Compare & pull request** (GitHub) or **Create merge request** (GitLab). Check:
- **base:** `main`
- **compare:** `docs/readme-structure`

**Step 2: Title.** Short and clear, starting with a verb:
```
Add project structure and clone sections to README
```

**Step 3: Description.** Copy this template and fill it in:
```markdown
## What changed
- Added a "Project structure" section
- Added a "How to clone" section

## Why
New interns need to find files quickly and clone the repo correctly.

## How to test
1. Open README.md on this branch
2. Check that both sections render correctly
3. Confirm the clone command matches the repo URL

## Related task
Closes #1

## Checklist
- [x] I read my own diff
- [x] No passwords, tokens, or keys included
- [x] Change is limited to the README
```

**Meaning of `Closes #1`:** It **links** the PR to issue #1 and **automatically closes** the issue when the PR is merged (`Fixes #1` and `Resolves #1` also work).

**Step 4: Optional settings (if available)**
- **Reviewers:** choose your peer or mentor.
- **Assignee:** yourself.
- **Labels:** for example `documentation`.
- **Draft pull request:** use it if the work is not ready for review yet.

**Step 5: Create the pull request** and copy its URL for your evidence.

**What makes a description "useful"?**

| Good | Weak |
|---|---|
| Says **what** and **why** | "Updated stuff" |
| Explains **how to test** | No testing info |
| Links the task (`Closes #1`) | No link |
| Mentions anything risky | Leaves surprises |

---

## Hour 4 — Review a peer's change

### Option A: Real peer review (best)

1. Get access to your peer's PR (add each other as collaborators, or ask your mentor to arrange it).
2. Open their PR and click the **Files changed** tab.
3. Hover over a line and click `+` to write a **line comment**.
4. Submit your review as **Comment**, **Approve**, or **Request changes**.

### Option B: Simulated review (if you have no peer or no PR feature)

Play the reviewer yourself and create `review_record.md`:
```bash
cat > review_record.md << 'EOF'
# Review record
Pull request / branch: docs/readme-structure
Reviewer: (name, or "self-review as reviewer")
Date: YYYY-MM-DD

## Summary
One or two sentences on what the change does.

## Checklist
- Clear and easy to read?
- Works as described?
- Within the task scope?
- Meaningful commit messages?
- No secrets or junk files?

## Comments
1. File README.md, around line 12 (should fix): the notes/ folder has no explanation.
   Why: new readers may not know what it holds.
   Suggestion: add a short description such as "learning notes by day".
2. File README.md, around line 20 (nit): use the same bullet style as above.
3. Praise: the clone instructions are clear and easy to copy.

## Decision
Request changes / Approve
EOF
```

### The review checklist

| Area | Questions to ask |
|---|---|
| **Clarity** | Are names clear? Is the description helpful? Is the text easy to read? |
| **Correctness** | Does it do what the task says? Any typos, wrong commands, broken links? |
| **Scope** | Only the task's files changed? No unrelated edits? |
| **Safety** | No tokens, passwords, keys, or private data? |
| **History** | Small commits with clear messages? |

### How to write an actionable comment

An **actionable** comment says **where**, **what**, **why**, and **what to do**:

> "In `README.md` line 12, the `notes/` folder has no explanation. A new reader may not know what it holds. Could you add a short description, for example 'learning notes by day'?"

Not actionable: "Fix this." or "Not good."

---

## Hour 5 — Respond to feedback and update the branch

### Step 1: Read every comment
Decide for each one: **fix it**, **discuss it**, or **politely explain why not**.

### Step 2: Fix on the same branch
```bash
git switch docs/readme-structure
git pull
nano README.md
git diff
git add README.md
git commit -m "Describe each folder in project structure (review feedback)"
git push
```
**Meaning:** You do **not** open a new PR. Pushing to the same branch **updates the open PR automatically**, and the reviewer sees the new commit.

### Step 3: Reply to each comment
Good replies:
- "Done, added descriptions for every folder."
- "Good catch, fixed in the latest commit."
- "I kept this as is because `scripts/` is explained later, but I am happy to change it if you prefer."

Mark each handled point **Resolved** if your host offers it.

### Step 4: Ask for another look
Click **Re-request review**, or comment "Ready for another look".

### Step 5: Merge after approval

| Method | What it does | When to use |
|---|---|---|
| **Merge commit** | Keeps all commits and adds a merge commit | You want full history |
| **Squash and merge** | Combines all commits into one | Small PRs, tidy history |
| **Rebase and merge** | Replays commits without a merge commit | Linear history |

For this exercise, **Squash and merge** or **Merge commit** is fine. Then click **Delete branch**.

### Step 6: Update your local copy
```bash
git switch main
git pull
git log --oneline --graph --decorate | head
git branch -d docs/readme-structure
git fetch --prune
git branch -a
```
**Meaning:**
- `git pull` brings the merged result into your local `main`.
- `git branch -d` deletes the local feature branch.
- `git fetch --prune` removes stale references to branches deleted on the remote.

Check on the host that issue `#1` closed automatically.

### If your PR shows a merge conflict
```bash
git switch docs/readme-structure
git fetch origin
git merge origin/main
```
Open the conflicted file, keep the correct text, and delete the `<<<<<<<`, `=======`, `>>>>>>>` lines. Then:
```bash
git add README.md
git commit -m "Resolve merge conflict with main"
git push
```

---

## Hour 6 — Review, learning log, evidence, and submission

### Evidence
```bash
cd ~/internship/day10/internship-remote-lab
{
  echo "=== BRANCHES ===";  git branch -a
  echo; echo "=== HISTORY ==="; git log --oneline --graph --all --decorate | head -20
  echo; echo "=== STATUS ===";  git status
  echo; echo "=== FILES ===";   git ls-files
} > ../day11_evidence.txt
cat ../day11_evidence.txt
```

### Secret check before submitting
```bash
grep -rniE "password|token|secret|api[_-]?key|BEGIN (RSA|OPENSSH)" . --exclude-dir=.git
```

### Screenshots (make sure no secrets are visible)
- The PR page: title, description, and `Closes #1`
- The **Files changed** tab with at least one review comment
- The conversation showing your reply and the new commit
- The merged PR and the closed issue

### Deliverable
**One pull request URL**, or a simulated review record (`review_record.md`) with actionable comments.

### Submission checklist

| Requirement | How to check | Done |
|---|---|---|
| Feature branch created and pushed | `git branch -r` | |
| PR opened with a clear title | PR page | |
| Description has what, why, how to test | PR page | |
| Task linked (`Closes #1`) | PR page | |
| At least 2 actionable review comments | Files changed / `review_record.md` | |
| Feedback addressed with a new commit | PR conversation | |
| PR merged (or ready to merge) | PR page | |
| No secrets anywhere | `grep` check | |

### Learning log (`learning_log.md`, 3 to 5 short lines)
1. What a pull request is, and why teams use one instead of pushing to `main`.
2. What makes a good PR description, and what `Closes #1` does.
3. What a good review comment looks like.
4. How I updated the PR after feedback (push to the same branch).
5. One mistake or surprise I had today.

---

## Mentor Check: be ready to explain

1. What is a pull request, and what are the **base** and **compare** branches?
2. Why do teams review code before merging into `main`?
3. What goes into a good PR description, and what does `Closes #1` do?
4. How do you update an open PR after feedback? (Push more commits to the same branch.)
5. What is the difference between **Approve** and **Request changes**?
6. What is the difference between merge commit, squash, and rebase?
7. What do you check in a review? (Clarity, correctness, scope.)
8. Why delete the branch after merging, and what does `git fetch --prune` do?

---

## Common Beginner Mistakes

| Mistake | What to do |
|---|---|
| Opening a PR from `main` | Always make a feature branch first |
| PR targets the wrong base branch | Check `base: main` before creating |
| One huge PR with unrelated changes | Keep PRs small and single-purpose |
| Opening a **new** PR for each fix | Push to the **same** branch; the PR updates itself |
| Vague title like "update" | Use a clear title such as "Add project structure section to README" |
| Taking feedback personally | Review comments are about the code, not about you |
| Forgetting `git pull` after the merge | Run `git switch main && git pull` |
| Leaving secrets in a PR | Run the `grep` check before pushing |

---

## Cheat Sheet

```bash
git switch main && git pull                  # start from a fresh main
git switch -c docs/readme-structure          # new feature branch
git add <file> && git commit -m "message"    # small logical commits
git push -u origin docs/readme-structure     # publish the branch
git diff main..docs/readme-structure         # self-review the diff
git push                                     # update an open PR
git switch main && git pull                  # after the merge
git branch -d docs/readme-structure          # delete the local branch
git fetch --prune                            # clean stale remote refs
```

**PR description template**
```markdown
## What changed
## Why
## How to test
## Related task
Closes #<number>
## Checklist
```
