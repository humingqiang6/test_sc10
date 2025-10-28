from django.shortcuts import render
from django.http import HttpResponse


def my_template_view(request):
    """
    A Django view that renders a template
    """
    context = {
        'title': 'My Page',
        'content': 'Welcome to my Django application!'
    }
    return render(request, 'my_template.html', context)


# Alternative view with basic HttpResponse
def hello_view(request):
    return HttpResponse("Hello, Django!")