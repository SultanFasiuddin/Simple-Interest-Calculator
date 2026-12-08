
#!/bin/bash

# Simple Interest Calculator

echo "===== Simple Interest Calculator ====="

read -p "Enter Principal Amount: " principal
read -p "Enter Rate of Interest: " rate
read -p "Enter Time Period (in years): " time

# Validate inputs
if ! [[ $principal =~ ^[0-9]+([.][0-9]+)?$ ]] ||
   ! [[ $rate =~ ^[0-9]+([.][0-9]+)?$ ]] ||
   ! [[ $time =~ ^[0-9]+([.][0-9]+)?$ ]]; then
    echo "Error: Please enter valid positive numbers."
    exit 1
fi

# Calculate Simple Interest and Total Amount
awk -v p="$principal" -v r="$rate" -v t="$time" '
BEGIN {
    si = (p * r * t) / 100
    total = p + si

    printf "\n===== Calculation Result =====\n"
    printf "Principal Amount: %.2f\n", p
    printf "Rate of Interest: %.2f%%\n", r
    printf "Time Period: %.2f years\n", t
    printf "Simple Interest: %.2f\n", si
    printf "Total Amount: %.2f\n", total
}'
