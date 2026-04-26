#!/bin/bash

cat Property_Tax_Roll.csv |
grep "MADISON SCHOOLS" |
cut -d, -f7 |
{
  sum=0
  count=0

  while read value
  do
    sum=$((sum + value))
    count=$((count + 1))
  done

  if [ "$count" -eq 0 ]
  then
    echo "No matching rows found." 1>&2
    exit 1
  fi

  echo "$sum / $count" | bc -l
}
