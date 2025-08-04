#!/bin/bash
# Find and kill processes running on port 4000
echo "Checking for processes on port 4000..."
PIDS=$(lsof -t -i:4000)

if [ -z "$PIDS" ]; then
  echo "No processes found on port 4000."
else
  echo "Killing processes on port 4000: $PIDS"
  kill -9 $PIDS
  sleep 1 # Wait a moment for the port to be released
fi

# Start Jekyll server
echo "Starting Jekyll server..."
bundle exec jekyll serve
