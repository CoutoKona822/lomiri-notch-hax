#!/bin/bash

# Create a mock getprop command that returns an empty string
cat > getprop <<'EOF'
#!/bin/bash
# This is a mock getprop that simulates the case where the device name is not found.
echo ""
EOF
chmod +x getprop

# Add the current directory to the PATH so our mock getprop is used
export PATH=".:$PATH"

# Run the script and capture its output and exit code
output=$(./apply-notch-hax.sh 2>&1)
exit_code=$?

# 1. Check that the script exited with an error
if [ $exit_code -eq 0 ]; then
  echo "Test Failed: The script did not exit with an error code."
  exit 1
fi

# 2. Check that the script printed the correct error message
expected_error=">> ERROR: Could not detect device name. Please specify a device to use, e.g."
if ! echo "$output" | grep -q "$expected_error"; then
  echo "Test Failed: The script did not print the expected error message."
  echo "Expected to find: '$expected_error'"
  echo "Actual output:"
  echo "$output"
  exit 1
fi

echo "Test Passed: The script correctly handled the case of an undetectable device."
exit 0
