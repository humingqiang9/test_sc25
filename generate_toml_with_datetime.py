import toml
import datetime
import random
import string

# Generate a random filename
def generate_random_filename():
    letters = string.ascii_lowercase + string.digits
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"config_{random_string}.toml"

# Create a configuration dictionary with datetime values
config = {
    "configuration": {
        "created_at": datetime.datetime.now(),
        "last_modified": datetime.datetime.now(),
        "version": "1.0.0",
        "settings": {
            "debug": True,
            "timeout": 30,
            "server": "localhost"
        }
    }
}

# Generate a random filename
filename = generate_random_filename()

# Write the configuration to the TOML file
with open(filename, 'w') as f:
    toml.dump(config, f)

print(f"TOML file with datetime values created: {filename}")
print(f"Content:\n{toml.dumps(config)}")