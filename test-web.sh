#!/bin/bash

URL="http://localhost:8000"

echo "Testing currency website..."

response=$(curl -s "$URL")

if echo "$response" | grep -q "Currency Converter"; then
    echo "PASS: Website loads"
else
    echo "FAIL: Website does not load"
    exit 1
fi

response=$(curl -s -X POST "$URL/convert" \
    -H "Content-Type: application/json" \
    -d '{"amount":100,"from":"EUR","to":"USD"}')

if echo "$response" | grep -q "108.00 USD"; then
    echo "PASS: Currency conversion works"
else
    echo "FAIL: Currency conversion failed"
    echo "$response"
    exit 1
fi

echo "All website tests passed!"