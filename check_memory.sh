#!/bin/bash

# Function to check system memory usage
check_memory_usage() {
    echo "Checking system memory usage..."
    echo "--------------------------------"
    free -h
    echo "--------------------------------"
    echo "Memory usage details:"
    cat /proc/meminfo | grep -E "(MemTotal|MemFree|MemAvailable|Buffers|Cached)"
}

# Generate a random name for the output script
random_name=$(mktemp --suffix=.sh)

# Write memory information to the randomly named file
{
    echo "#!/bin/bash"
    echo "# System Memory Information - Generated on $(date)"
    echo ""
    echo "# Memory Usage Summary:"
    check_memory_usage
} > "$random_name"

echo "Memory information saved to: $random_name"

# Make the generated file executable
chmod +x "$random_name"

# Display the contents of the generated file
echo "Contents of the generated file:"
echo "==============================="
cat "$random_name"