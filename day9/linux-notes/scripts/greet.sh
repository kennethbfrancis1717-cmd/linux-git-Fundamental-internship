#!/bin/bash
# greet.sh - greet the user by name
read -p "Enter your name: " name
echo "Hello, $name! Today is $(date +%A)."
