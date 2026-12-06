from rest_framework import status
from rest_framework.test import APITestCase

from .models import StudentProfile


class StudentAuthApiTests(APITestCase):
    def setUp(self):
        self.register_url = '/api/auth/register/'
        self.login_url = '/api/auth/login/'
        self.me_url = '/api/auth/me/'
        self.registration_data = {
            'last_name': 'Бат',
            'first_name': 'Оюутан',
            'student_code': 'STU24001',
            'phone_number': '99112233',
            'course': '2-р курс',
            'department': 'Програм хангамж',
            'email': 'student@example.com',
            'password': 'SafeCampus!2401',
        }

    def test_registration_creates_django_user_and_student_profile(self):
        response = self.client.post(
            self.register_url,
            self.registration_data,
            format='json',
        )

        self.assertEqual(response.status_code, status.HTTP_201_CREATED)
        self.assertEqual(response.data['student_code'], 'STU24001')
        self.assertEqual(response.data['course'], '2-р курс')
        profile = StudentProfile.objects.get(student_code='STU24001')
        self.assertEqual(profile.user.username, 'STU24001')
        self.assertTrue(profile.user.check_password('SafeCampus!2401'))

    def test_duplicate_student_code_is_rejected(self):
        self.client.post(
            self.register_url,
            self.registration_data,
            format='json',
        )
        duplicate = {
            **self.registration_data,
            'email': 'another@example.com',
        }

        response = self.client.post(
            self.register_url,
            duplicate,
            format='json',
        )

        self.assertEqual(response.status_code, status.HTTP_400_BAD_REQUEST)
        self.assertIn('student_code', response.data)

    def test_student_code_login_returns_tokens_and_me_profile(self):
        self.client.post(
            self.register_url,
            self.registration_data,
            format='json',
        )
        response = self.client.post(
            self.login_url,
            {
                'username': 'stu24001',
                'password': self.registration_data['password'],
            },
            format='json',
        )

        self.assertEqual(response.status_code, status.HTTP_200_OK)
        self.assertIn('access', response.data)
        self.assertIn('refresh', response.data)
        profile_response = self.client.get(
            self.me_url,
            HTTP_AUTHORIZATION=f"Bearer {response.data['access']}",
        )
        self.assertEqual(profile_response.status_code, status.HTTP_200_OK)
        self.assertEqual(profile_response.data['student_code'], 'STU24001')
        self.assertEqual(profile_response.data['department'], 'Програм хангамж')

    def test_invalid_login_is_rejected(self):
        response = self.client.post(
            self.login_url,
            {'username': 'STU24001', 'password': 'wrong-password'},
            format='json',
        )

        self.assertEqual(response.status_code, status.HTTP_401_UNAUTHORIZED)
