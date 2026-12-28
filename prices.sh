#!/bin/sh
# Checks that every price is a whole number.
if grep '^price: ' tours/*.txt | grep -v ': [0-9][0-9]*$'; then
  echo "These prices are not whole numbers."
  exit 1
fi
echo "All prices are numbers."
