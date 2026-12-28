#!/bin/sh
# Checks that every tour has a title, a price, and its hours.
# It also looks for conflict marks that someone left behind.
status=0
for file in tours/*.txt; do
  for field in title price hours; do
    if ! grep -q "^$field: [[:alnum:]]" "$file"; then
      echo "$file: missing $field"
      status=1
    fi
  done
done
if git grep -n -E '^(<<<<<<<|>>>>>>>) '; then
  echo "Conflict marks left in these lines."
  status=1
fi
[ $status -eq 0 ] && echo "All tours are complete."
exit $status
