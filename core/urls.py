from core import views
from django.urls import path

urlpatterns = [
    path('',views.dashboard_view,name='dashboard'),
    path('health/',views.health_check,name='health')
]