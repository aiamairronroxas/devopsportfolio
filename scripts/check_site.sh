#!/usr/bin/env bash
# Checks that the portfolio has the files it needs before it is packaged.
fail=0

check_file() {
  if [ -f "$1" ]; then
    echo "PASS: $1 exists"
  else
    echo "FAIL: $1 is missing"
    fail=1
  fi
}

check_file index.html
check_file assets/styles/main.css
check_file assets/scripts/main.js
check_file README.md

if grep -q "<title>" index.html; then
  echo "PASS: page has a title"
else
  echo "FAIL: page has no title"
  fail=1
fi

if grep -q "assets/styles/main.css" index.html; then
  echo "PASS: page links its stylesheet"
else
  echo "FAIL: page does not link its stylesheet"
  fail=1
fi

if [ "$fail" -ne 0 ]; then
  echo "Site checks FAILED"
  exit 1
fi
echo "All site checks passed"
