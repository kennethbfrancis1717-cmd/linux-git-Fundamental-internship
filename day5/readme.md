# Day 5 — Processes, Services, and System Monitoring

**Learning objective:** Observe processes and basic system health.
**Deliverable:** A system-health snapshot and process-management notes.
**Working directory:** `~/internship/day5`

Setup:
```bash
cd ~/internship
mkdir day5 && cd day5
pwd
```

---

## Hour 1 — Inspect processes (ps, top/htop)

**Concepts:** A *process* is a running program with a **PID** (process ID), **PPID** (parent's PID), an owner, a state, and CPU/memory usage. PID 1 (`init`/`systemd`) is the ancestor of all other processes.

### 1. ps
```bash
ps                      # processes in this terminal only
ps -ef                  # every process, full format
ps aux                  # every process, with %CPU and %MEM
ps -ef | head -20
ps -u $USER             # only my processes
ps -ef | grep bash
echo $$                 # PID of my current shell
```
**Explain:** `ps` takes a snapshot. `-e` = every process, `-f` = full format, `aux` = BSD-style output with CPU and memory.

Key columns: `PID`, `PPID`, `STAT` (R running, S sleeping, T stopped, Z zombie), `%CPU`, `%MEM`, `CMD`.

### 2. top
```bash
top
```
Inside top: `q` quit, `M` sort by memory, `P` sort by CPU, `1` per-CPU view.
Header: load average (1, 5, 15 min), task counts, CPU line, memory line.

### 3. htop (if installed)
```bash
which htop || sudo apt install -y htop
htop
```
**Explain:** `top` is built in and live. `htop` is friendlier (colours, scrolling, search, kill from a menu).

### Evidence
```bash
ps aux | head -15 > ps_snapshot.txt
top -b -n 1 | head -20 > top_snapshot.txt
```

---

## Hours 2–3 — Job control, signals, disk and memory

### Part A: jobs, &, fg, bg (Hour 2)
```bash
sleep 300 &             # run in background
sleep 400 &
jobs                    # list jobs in this shell
jobs -l                 # with PIDs
fg %1                   # bring job 1 to foreground
# press Ctrl+Z          # suspend it
jobs                    # shows Stopped
bg %1                   # resume in background
jobs
```
**Explain:** `&` starts a command in the background. `Ctrl+Z` suspends a foreground job. `bg` resumes it in the background, `fg` brings it forward. `jobs` lists only the current shell's jobs.

### Part B: kill and signals (Hour 2)
```bash
kill -l                 # list all signals
jobs -l                 # note the PIDs
kill %2                 # SIGTERM (15) to job 2
kill -SIGSTOP <PID>     # pause a process
kill -SIGCONT <PID>     # resume it
kill -9 <PID>           # SIGKILL, last resort
jobs
```

| Signal | Number | Meaning |
|---|---|---|
| SIGTERM | 15 | Polite request to terminate (default); process can clean up |
| SIGINT | 2 | Same as Ctrl+C |
| SIGSTOP | 19 | Pause; cannot be ignored |
| SIGCONT | 18 | Resume |
| SIGKILL | 9 | Force kill; cannot be caught, no cleanup |

**Explain:** Try `kill` (SIGTERM) first so the process can clean up; use `kill -9` only if it does not respond. Only kill my own processes; never kill PID 1 or system services.

### Part C: Disk, memory, uptime (Hour 3)
```bash
df -h                   # disk space per filesystem
du -sh ~/internship     # size of my folder
du -h --max-depth=1 ~/internship | sort -h
free -h                 # RAM and swap
uptime                  # time up, users, load average
nproc                   # CPU core count (to read load average)
```
**Explain:**
- `df` reports space for whole filesystems; `du` reports space used by specific folders/files.
- In `free -h`, focus on **available**, not "free".
- A load average of 1.0 per CPU core means fully busy.

### Evidence
```bash
{ date; df -h; echo; free -h; echo; uptime; echo; nproc; } > health_snapshot.txt
```

---

## Hour 4 — Services with systemctl

**Concept:** A *service* is a background program managed by `systemd`; `systemctl` controls it.

### Check support first (important on WSL)
```bash
ps -p 1 -o comm=        # prints "systemd" if systemd is PID 1
systemctl --version
```
If PID 1 is not `systemd`, `systemctl` will not work. Note this in the log and explain the commands instead (or use `service --status-all`).

### Read-only commands
```bash
systemctl status cron
systemctl list-units --type=service --state=running | head -15
systemctl is-active cron
systemctl is-enabled cron
systemctl list-unit-files --type=service | head -15
```

### Change state (harmless service only, e.g. cron)
```bash
sudo systemctl stop cron
systemctl status cron
sudo systemctl start cron
systemctl status cron
```

| Command | Purpose |
|---|---|
| `status` | Current state and recent logs |
| `start` / `stop` | Run or halt now |
| `restart` | Stop then start |
| `enable` / `disable` | Start or don't start at boot |
| `is-active` | Is it running now? |

**Explain:** `start/stop` affect the current session; `enable/disable` affect boot behaviour. Never stop services I do not understand.

### Evidence
```bash
systemctl status cron > service_status.txt 2>&1
```

---

## Hour 5 — Lab: run, monitor, and document a process lifecycle

**Goal:** Follow one process from start to finish and record each stage.

### Step 1: Create a sample process
```bash
cat > worker.sh << 'EOF'
#!/bin/bash
echo "Worker started with PID $$"
i=0
while true; do
  i=$((i+1))
  echo "tick $i $(date +%T)" >> worker.log
  sleep 2
done
EOF
chmod +x worker.sh
```

### Step 2: Start it (birth)
```bash
./worker.sh &
echo $!                 # PID of the last background job
jobs -l
```

### Step 3: Monitor it (running)
```bash
ps -o pid,ppid,stat,%cpu,%mem,etime,cmd -p <PID>
tail -n 5 worker.log
top -p <PID>            # press q to quit
head -10 /proc/<PID>/status
ls -l /proc/<PID>/cwd
```

### Step 4: Suspend and resume (state changes)
```bash
kill -SIGSTOP <PID>
ps -o pid,stat,cmd -p <PID>      # STAT shows T
tail -n 2 worker.log             # log stops growing
kill -SIGCONT <PID>
ps -o pid,stat,cmd -p <PID>      # back to S
```

### Step 5: Terminate (death)
```bash
kill <PID>                       # SIGTERM
ps -p <PID>                      # gone
jobs
tail -n 3 worker.log
ps aux | grep worker | grep -v grep     # should show nothing
```

### Lifecycle table

| Stage | Command | Observed state |
|---|---|---|
| Created / started | `./worker.sh &` | PID assigned, STAT `S` |
| Running | `ps`, `top -p` | Log grows every 2s |
| Stopped | `kill -SIGSTOP` | STAT `T`, log stops |
| Resumed | `kill -SIGCONT` | STAT `S`, log grows |
| Terminated | `kill <PID>` | Process gone from `ps` |

### Evidence
```bash
{ echo "PID: <PID>"; cat worker.log; } > lifecycle_evidence.txt
```

---

## Hour 6 — Review, learning log, evidence, submit

### Deliverable 1: System-health snapshot
File: `health_snapshot.txt` (from Hour 3). Add a short interpretation:
- **Disk:** which filesystem is fullest, and what percentage? _fill in_
- **Memory:** how much is *available*? _fill in_
- **Load:** compared to `nproc`, is the system busy? _fill in_

### Deliverable 2: Process-management notes
Create `process_notes.md` containing:
1. The lifecycle table from Hour 5
2. The signals table (SIGTERM, SIGKILL, SIGSTOP, SIGCONT)
3. A short note on `systemctl` (or why it is unsupported in my environment)

### Learning log (`learning_log.md`, 3–5 lines)
1. What a process is, and how `ps` and `top` differ.
2. Why I use `kill` before `kill -9`.
3. Difference between `df` and `du`.
4. One mistake or surprise I had today.

### Final folder check
```bash
ls -l ~/internship/day5
```
Expected: `ps_snapshot.txt`, `top_snapshot.txt`, `health_snapshot.txt`, `service_status.txt`, `worker.sh`, `worker.log`, `lifecycle_evidence.txt`, `process_notes.md`, `learning_log.md`, plus screenshots.

### Mentor check: be ready to explain
- What is the difference between a process and a job?
- Why does `kill` default to SIGTERM and not SIGKILL?
- What does `Ctrl+Z` do, and how is it different from 
`Ctrl+C`?
- What is the load average, and how do you judge whether it is high?
- Why can `df` and `du` show different numbers?
- What does `systemctl enable` do compared to `start`?
