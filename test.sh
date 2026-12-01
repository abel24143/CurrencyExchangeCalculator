#!/bin/bash

URL="http://localhost:8000"

echo "Testing currency website..."
echo "-----------------------------"

# Test 1: Website loads
response=$(curl -s "$URL")

if echo "$response" | grep -q "Currency Converter"; then
    echo "PASS: Website loads"
else
    echo "FAIL: Website does not load"
    exit 1
fi

# Test 2: EUR to USD
response=$(curl -s -X POST "$URL/convert" \
    -H "Content-Type: application/json" \
    -d '{"amount":100,"from":"EUR","to":"USD"}')

if echo "$response" | grep -q "108.00 USD"; then
    echo "PASS: EUR to USD conversion"
else
    echo "FAIL: EUR to USD conversion"
    echo "$response"
    exit 1
fi

# Test 3: EUR to ETB
response=$(curl -s -X POST "$URL/convert" \
    -H "Content-Type: application/json" \
    -d '{"amount":1,"from":"EUR","to":"ETB"}')

if echo "$response" | grep -q "179.45 ETB"; then
    echo "PASS: EUR to ETB conversion"
else
    echo "FAIL: EUR to ETB conversion"
    echo "$response"
    exit 1
fi

# Test 4: ETB to EUR
response=$(curl -s -X POST "$URL/convert" \
    -H "Content-Type: application/json" \
    -d '{"amount":100,"from":"ETB","to":"EUR"}')

if echo "$response" | grep -q "0.56 EUR"; then
    echo "PASS: ETB to EUR conversion"
else
    echo "FAIL: ETB to EUR conversion"
    echo "$response"
    exit 1
fi

echo "-----------------------------"
echo "All website tests passed!"