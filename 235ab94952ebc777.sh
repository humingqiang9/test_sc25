#!/bin/bash

# Check disk usage and alert if over 80%
THRESHOLD=80

# Get disk usage percentage (removing the % symbol)
USAGE=$(df / | grep -v Filesystem | awk '{print $5}' | sed 's/%//')

# Convert to integer for comparison
USAGE_INT=$(echo $USAGE | sed 's/%//')

if [ $USAGE_INT -gt $THRESHOLD ]; then
    echo "ALERT: Disk usage is at ${USAGE}% which is above the threshold of ${THRESHOLD}%"
    # You could add additional alert mechanisms here (email, logging, etc.)
else
    echo "Disk usage is at ${USAGE}%, which is within acceptable limits."
fi