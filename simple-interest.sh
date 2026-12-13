#!/usr/bin/env bash
set -euo pipefail

read -r -p "Enter principal amount: " principal
read -r -p "Enter annual rate of interest (%): " rate
read -r -p "Enter time period (years): " time

number_pattern='^[0-9]+([.][0-9]+)?$'
if [[ ! "$principal" =~ $number_pattern || ! "$rate" =~ $number_pattern || ! "$time" =~ $number_pattern ]]; then
  echo "Please enter non-negative numbers for principal, rate, and time." >&2
  exit 1
fi

interest=$(awk -v p="$principal" -v r="$rate" -v t="$time" 'BEGIN { printf "%.2f", p * r * t / 100 }')
total=$(awk -v p="$principal" -v r="$rate" -v t="$time" 'BEGIN { printf "%.2f", p + (p * r * t / 100) }')

printf "Simple interest: %s\n" "$interest"
printf "Total amount: %s\n" "$total"
