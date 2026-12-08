from django.contrib import admin

from .models import StudentProfile, TuitionBalance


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


@admin.register(TuitionBalance)
class TuitionBalanceAdmin(admin.ModelAdmin):
    list_display = (
        'profile',
        'academic_year',
        'semester',
        'total_amount',
        'paid_amount',
        'remaining_amount',
        'due_date',
        'updated_at',
    )
    list_filter = ('academic_year', 'semester')
    search_fields = (
        'profile__student_code',
        'profile__user__first_name',
        'profile__user__last_name',
    )
    readonly_fields = ('updated_at', 'updated_by')

    @admin.display(description='Үлдэгдэл')
    def remaining_amount(self, obj):
        return obj.remaining_amount

    def save_model(self, request, obj, form, change):
        obj.updated_by = request.user
        super().save_model(request, obj, form, change)