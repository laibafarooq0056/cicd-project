#!/bin/bash

echo "Starting automated tests..."

# Test 1: Check HTML file
if [ -f index.html ]; then
    echo "PASS: HTML file exists"
else
    echo "FAIL: HTML file missing"
    exit 1
fi

# Test 2: Check CSS file
if [ -f style.css ]; then
    echo "PASS: CSS file exists"
else
    echo "FAIL: CSS file missing"
    exit 1
fi

# Test 3: Check JavaScript file
if [ -f app.js ]; then
    echo "PASS: JavaScript file exists"
else
    echo "FAIL: JavaScript file missing"
    exit 1
fi

# Test 4: Check website heading
if grep -q "Welcome to My CI/CD Project" index.html; then
    echo "PASS: Website heading found"
else
    echo "FAIL: Website heading missing"
    exit 1
fi

echo "All automated tests passed!"
