from django.shortcuts import render
from django.http import JsonResponse

# Create your views here.

def dashboard_view(request):
    return render(request,'dashboard.html')

def health_check(request):
    return JsonResponse(
        {'status':'healthy'}
    )