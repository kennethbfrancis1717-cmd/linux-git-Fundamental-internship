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
