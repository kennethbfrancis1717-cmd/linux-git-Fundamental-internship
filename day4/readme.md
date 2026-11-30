# Day 4 — Users, Groups, Permissions, and Ownership

**Learning objective:** Apply Linux access-control basics safely.
**Deliverable:** Permission matrix showing intended access and tested results.
**Working directory:** `~/internship/day4`

---

## Hour 1 — Users, groups, root, and sudo

| Term | Meaning |
|---|---|
| User | An identity that owns files and runs processes (mine: `kenneth1717`) |
| Group | A set of users that can be given shared access |
| root | Superuser (UID 0) that bypasses permission checks |
| sudo | Runs one command as root; used sparingly (least privilege) |

Setup:
```bash
cd ~/internship
mkdir day4 && cd day4
pwd
```

---

## Hours 2–3 — Inspect identity, read permissions, use chmod

### 1. Inspect identity
```bash
whoami      # current username
id          # UID, primary GID, all groups
groups      # group names only
who         # logged-in users
```
**Explain:** `id` shows my numeric user ID and every group I belong to; these decide what I am allowed to do.

### 2. Read permissions
```bash
ls -l ~/internship
```
Example: `drwxr-xr-x`

| Part | Meaning |
|---|---|
| `d` | type (`d` directory, `-` file) |
| `rwx` | owner: read, write, execute |
| `r-x` | group: read, execute |
| `r-x` | others: read, execute |

Numeric values: **r=4, w=2, x=1**. `rwxr-xr-x` = **755**, `rw-r--r--` = **644**.
On a directory, `x` means "can enter (cd into) it".

### 3. Practice chmod
```bash
touch file1.txt
ls -l file1.txt
chmod 600 file1.txt          # numeric: owner rw only
ls -l file1.txt
chmod g+r file1.txt          # symbolic: add read for group
ls -l file1.txt
chmod u+x,o-r file1.txt      # combine changes
ls -l file1.txt
chmod 755 file1.txt
ls -l file1.txt
```
**Explain:** numeric mode sets all permissions at once; symbolic mode (`u/g/o/a` with `+ - =`) changes only the part I name.

### 4. See a permission block in action
```bash
echo "secret" > private.txt
chmod 000 private.txt
cat private.txt              # Permission denied
chmod 600 private.txt
cat private.txt              # works
```

---

## Hour 4 — Ownership with chown / chgrp

```bash
ls -l file1.txt
chgrp kenneth1717 file1.txt                     # change group (one I belong to)
sudo chown root file1.txt                       # change owner (needs sudo)
ls -l file1.txt
cat file1.txt
sudo chown kenneth1717:kenneth1717 file1.txt    # restore owner:group
ls -l file1.txt
```
**Explain:** a normal user can only change a file's group to one they belong to. Changing the owner requires root. `chown user:group` sets both at once.

---

## Hour 5 — Lab: shared project directory with least privilege

**Design**
- Group `devteam`: read + write
- `alice` (in `devteam`): should have access
- `bob` (not in `devteam`): should have no access

### Step 1: Create group and users
```bash
sudo groupadd devteam
sudo useradd -m -s /bin/bash alice
sudo useradd -m -s /bin/bash bob
sudo usermod -aG devteam alice
sudo usermod -aG devteam kenneth1717
id alice
id bob
```

### Step 2: Create the directory
```bash
sudo mkdir /srv/project
sudo chown root:devteam /srv/project
sudo chmod 2770 /srv/project
ls -ld /srv/project
```
**Explain:** `770` gives owner and group full access and others none. The leading `2` is the **setgid bit**: new files inherit the `devteam` group instead of the creator's primary group. Using `777` would be too permissive.

### Step 3: Test each case
```bash
sudo -u alice touch /srv/project/alice.txt     # expect SUCCESS
sudo -u alice ls /srv/project                  # expect SUCCESS
sudo -u bob ls /srv/project                    # expect FAIL (Permission denied)
sudo -u bob touch /srv/project/bob.txt         # expect FAIL (Permission denied)
ls -l /srv/project                             # alice.txt group should be devteam
```

### Optional: read-only file for the group
```bash
sudo -u alice sh -c 'echo "readme" > /srv/project/readme.txt'
sudo chmod 640 /srv/project/readme.txt
```

---

## Hour 6 — Review, learning log, evidence, submit

### Permission matrix

| Subject | Path | Intended access | Command tested | Actual result | Pass? |
|---|---|---|---|---|---|
| alice (devteam) | /srv/project | read + write | `sudo -u alice touch /srv/project/alice.txt` | _fill in_ | |
| alice (devteam) | /srv/project | list | `sudo -u alice ls /srv/project` | _fill in_ | |
| bob (not in group) | /srv/project | none | `sudo -u bob ls /srv/project` | _fill in_ | |
| bob (not in group) | /srv/project | no write | `sudo -u bob touch /srv/project/bob.txt` | _fill in_ | |
| owner (me) | file1.txt | per chmod mode | `chmod` tests above | _fill in_ | |

### Capture evidence
```bash
{ id; ls -ld /srv/project; ls -l /srv/project; } > evidence.txt 2>&1
```
Also screenshot the "Permission denied" outputs.

### Learning log (3–5 lines)
1. What users, groups, and permissions are.
2. Why `2770` and not `777` (least privilege) and what setgid does.
3. One mistake or surprise I had today.

### Mentor check: be ready to explain
- Difference between `chmod 755` and `chmod u+x`?
- Why does a directory need `x`?
- What does the setgid bit do?
- Why did bob get "Permission denied"?
- Why not use `chmod 777`?

### Optional cleanup (after evidence is saved)
```bash
sudo userdel -r alice
sudo userdel -r bob
sudo groupdel devteam
sudo rm -r /srv/project
```
