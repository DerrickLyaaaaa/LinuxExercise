#!/bin/bash

mkdir -p five

for dir_number in {1..5}
do
  mkdir -p "five/dir${dir_number}"

  for file_number in {1..4}
  do
    file="five/dir${dir_number}/file${file_number}"
    : > "$file"

    for line_number in $(seq 1 "$file_number")
    do
      echo "$file_number" >> "$file"
    done
  done
done
