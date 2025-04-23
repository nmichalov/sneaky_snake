from django.shortcuts import render

# Create your views here.

def home(request):
    return render(request, 'main/home.html', {
        'title': 'Welcome to Django',
        'message': 'This is a simple Django application!'
    })
