import os
import uuid
from django.shortcuts import render


def render_and_save_template(request):
    """
    A Django view that renders a template and saves the rendered content
    to a randomly named .py file.
    
    The file is saved to a 'generated_files' directory within the project.
    Returns the filename and path to the user.
    """
    # Context data to pass to the template
    context = {
        'title': 'Generated Content',
        'message': 'This content was rendered and saved to a file.',
        'timestamp': '2024-01-01 00:00:00',
    }
    
    # Render the template with the context
    rendered_content = render(request, 'my_template.html', context).content.decode('utf-8')
    
    # Generate a random filename using UUID
    random_filename = f"{uuid.uuid4().hex}.py"
    
    # Define the directory to save files (create if it doesn't exist)
    save_directory = os.path.join(os.path.dirname(__file__), 'generated_files')
    os.makedirs(save_directory, exist_ok=True)
    
    # Full path to the file
    file_path = os.path.join(save_directory, random_filename)
    
    # Wrap the rendered HTML in a Python string variable for the .py file
    python_content = f'''# Auto-generated file containing rendered template content
# Filename: {random_filename}

rendered_template = """{rendered_content}"""
'''
    
    # Write the content to the file
    with open(file_path, 'w', encoding='utf-8') as f:
        f.write(python_content)
    
    # Return a response with the file information
    return render(request, 'file_saved.html', {
        'filename': random_filename,
        'file_path': file_path,
    })
