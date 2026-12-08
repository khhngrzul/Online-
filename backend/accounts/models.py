from datetime import timedelta

from django.conf import settings
from django.db import models
from django.utils import timezone

PRESENCE_TIMEOUT = timedelta(seconds=75)


class StudentProfile(models.Model):
    class Role(models.TextChoices):
        STUDENT = 'student', 'Оюутан'
        TEACHER = 'teacher', 'Багш'
        OFFICE = 'office', 'Сургалтын алба'
        ADMIN = 'admin', 'Админ'

    user = models.OneToOneField(
        settings.AUTH_USER_MODEL,
        on_delete=models.CASCADE,
        related_name='student_profile',
    )
    student_code = models.CharField(max_length=30, unique=True, null=True, blank=True)
    phone_number = models.CharField(max_length=20, blank=True)
    course = models.CharField(max_length=20, blank=True)
    department = models.CharField(max_length=100, blank=True)
    role = models.CharField(max_length=20, choices=Role.choices, default=Role.STUDENT)
    image = models.ImageField(upload_to='profiles/', blank=True, null=True)
    last_seen = models.DateTimeField(blank=True, null=True)

    @property
    def is_online(self):
        return (
            self.last_seen is not None
            and self.last_seen >= timezone.now() - PRESENCE_TIMEOUT
        )

    def __str__(self):
        return self.student_code or f'{self.user.get_full_name()} ({self.get_role_display()})'
