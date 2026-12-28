#!/bin/sh
# Builds a web page with the tours, in the site folder.
version=$(git describe) || exit 1
mkdir -p site
{
  echo '<!DOCTYPE html>'
  echo '<html lang="en"><meta charset="utf-8">'
  echo '<title>City Tours</title>'
  echo '<h1>City Tours</h1>'
  echo '<ul>'
  for file in tours/*.txt; do
    title=$(sed -n 's/^title: //p' "$file")
    price=$(sed -n 's/^price: //p' "$file")
    hours=$(sed -n 's/^hours: //p' "$file")
    echo "<li>$title. Price: $price. Hours: $hours.</li>"
  done
  echo '</ul>'
  echo "<p>Office: $(sed -n 's/^  Open: //p' booking.txt)</p>"
  echo "<p>Version: $version</p>"
} > site/index.html
echo "Built site/index.html, version $version."
