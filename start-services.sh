#!/bin/bash

# Get current directory to ensure we return correctly
PROJECT_ROOT=$(pwd)

# Start the Python name extraction service
echo "Starting Python name extraction service..."
cd python_extractor
python app.py &
PYTHON_PID=$!

# Return to project root immediately
cd "$PROJECT_ROOT"

# Wait a moment for Python service to start
sleep 3

# Check if Python service is running
if curl -s http://127.0.0.1:7001/health > /dev/null 2>&1; then
    echo "Python service is running on port 7001"
else
    echo "Warning: Python service may not be running properly"
fi

# Clean up background processes when this script exits
trap "kill $PYTHON_PID 2>/dev/null; exit" INT TERM EXIT

# Start the Node.js application
echo "Starting Node.js application..."
npm run dev