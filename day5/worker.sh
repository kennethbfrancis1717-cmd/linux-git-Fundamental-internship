#!/bin/bash
echo "Worker started with PID $$"
i=0
while true; do
  i=$((i+1))
  echo "tick $i $(date +%T)" >> worker.log
  sleep 2
done
