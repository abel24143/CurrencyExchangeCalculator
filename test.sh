#!/bin/bash

IMAGE="currency-calculator:1.0"

passed=0
failed=0

run_test() {
    description="$1"
    expected="$2"
    expected_status="$3"
    shift 3

    output=$(docker run --rm "$IMAGE" "$@" 2>&1)
    actual_status=$?

    if [[ "$output" == *"$expected"* ]] &&
       [[ "$actual_status" -eq "$expected_status" ]]; then

        echo "PASS: $description"
        ((passed+=1))

    else
        echo "FAIL: $description"
        echo "Expected output: $expected"
        echo "Actual output: $output"
        echo "Expected exit code: $expected_status"
        echo "Actual exit code: $actual_status"
        ((failed+=1))
    fi
}

# Valid conversion tests
run_test "EUR to USD" "108.00 USD" 0 100 EUR USD
run_test "USD to EUR" "92.59 EUR" 0 100 USD EUR

# Ethiopian Birr tests
run_test "EUR to ETB" "179.45 ETB" 0 1 EUR ETB
run_test "ETB to EUR" "0.56 EUR" 0 100 ETB EUR

# Invalid input tests
run_test "Invalid currency" "unsupported currency" 1 100 EUR ABC
run_test "Invalid amount" "invalid amount" 1 abc EUR USD
run_test "Negative amount" "invalid amount" 1 -10 EUR USD

echo "-------------------------"
echo "Tests passed: $passed"
echo "Tests failed: $failed"

if [ "$failed" -gt 0 ]; then
    exit 1
fi

echo "All application tests passed!"