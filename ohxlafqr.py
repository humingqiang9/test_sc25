from django.shortcuts import render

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
