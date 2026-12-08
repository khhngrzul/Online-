from django.contrib import admin

from .models import StudentProfile


@admin.register(StudentProfile)
class StudentProfileAdmin(admin.ModelAdmin):
    list_display = ('user', 'role', 'student_code', 'department', 'course')
    list_filter = ('role', 'department')
    search_fields = (
        'user__username',
        'user__first_name',
        'user__last_name',
        'student_code',
    )
    autocomplete_fields = ('user',)
