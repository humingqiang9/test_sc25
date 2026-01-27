import random
import string

def get_random_filename(length=8):
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length)) + '.py'

# Generate a random filename
filename = get_random_filename()

# Create the Django view code
view_code = '''from django.shortcuts import render

def index(request):
    """
    A simple Django view that renders a template.
    
    Args:
        request: The HTTP request object
        
    Returns:
        Rendered HttpResponse with the template
    """
    context = {
        'message': 'Hello, this is a randomly generated Django view!',
        'random_value': 'Generated using Python random module'
    }
    return render(request, 'index.html', context)
'''

# Write the view to the random file
with open(filename, 'w') as f:
    f.write(view_code)

print(f"Django view created in file: {filename}")
print("The view renders a template called 'index.html' with a simple message.")
