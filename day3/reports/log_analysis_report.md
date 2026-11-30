# Log Analysis Report — Day 3

**Log file:** `data/app.log`
**Date analyzed:** [YYYY-MM-DD]
**Total lines:** [run `wc -l`]

## Summary by level

| Level | Count |
|-------|-------|
| INFO  | [n]   |
| WARN  | [n]   |
| ERROR | [n]   |

## Error breakdown

| Error message | Count |
|---------------|-------|
| Database connection timeout | [n] |
| Failed to send email | [n] |
| Disk space low | [n] |

## User activity

| User | Login count |
|------|-------------|
| alice | [n] |
| bob | [n] |
| charlie | [n] |
| dave | [n] |

## Time range
- First event: [timestamp]
- Last event: [timestamp]

## Commands used

```bash
wc -l app.log
grep -c "ERROR" app.log
grep "ERROR" app.log | sort | uniq -c | sort -nr
grep "User login" app.log | grep -oP "user=\K\w+" | sort | uniq -c
