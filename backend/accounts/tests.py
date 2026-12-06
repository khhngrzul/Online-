from io import BytesIO
from tempfile import TemporaryDirectory

from django.contrib.auth import get_user_model
from django.core.files.uploadedfile import SimpleUploadedFile
from rest_framework import status
from rest_framework.test import APITestCase
from django.test import override_settings
from PIL import Image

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

    def test_authenticated_student_can_save_profile_image(self):
        registration = self.client.post(
            self.register_url,
            self.registration_data,
            format='json',
        )
        user = get_user_model().objects.get(username='STU24001')
        image_buffer = BytesIO()
        Image.new('RGB', (1, 1), color='red').save(image_buffer, format='PNG')

        with TemporaryDirectory() as media_root:
            with override_settings(MEDIA_ROOT=media_root):
                self.client.force_authenticate(user=user)
                response = self.client.patch(
                    self.me_url,
                    {
                        'image': SimpleUploadedFile(
                            'profile.png',
                            image_buffer.getvalue(),
                            content_type='image/png',
                        ),
                    },
                    format='multipart',
                )

        self.assertEqual(registration.status_code, status.HTTP_201_CREATED)
        self.assertEqual(response.status_code, status.HTTP_200_OK)
        self.assertTrue(StudentProfile.objects.get(user=user).image)
        self.assertIn('/media/profiles/', response.data['image'])

    def test_presence_heartbeat_returns_active_student_codes(self):
        self.client.post(
            self.register_url,
            self.registration_data,
            format='json',
        )
        user = get_user_model().objects.get(username='STU24001')
        self.client.force_authenticate(user=user)

        response = self.client.post('/api/auth/presence/', {}, format='json')

        self.assertEqual(response.status_code, status.HTTP_200_OK)
        self.assertIn('STU24001', response.data['online_codes'])
        self.assertIsNotNone(StudentProfile.objects.get(user=user).last_seen)

    def test_authenticated_student_can_find_newly_registered_students(self):
        self.client.post(
            self.register_url,
            self.registration_data,
            format='json',
        )
        new_student_data = {
            **self.registration_data,
            'last_name': 'Blue',
            'first_name': 'Sky',
            'student_code': 'STU24002',
            'email': 'sky@example.com',
        }
        self.client.post(
            self.register_url,
            new_student_data,
            format='json',
        )
        current_user = get_user_model().objects.get(username='STU24001')
        self.client.force_authenticate(user=current_user)

        response = self.client.get('/api/auth/students/?search=Sky%20Blue')

        self.assertEqual(response.status_code, status.HTTP_200_OK)
        self.assertEqual(len(response.data), 1)
        self.assertEqual(response.data[0]['student_code'], 'STU24002')
        self.assertEqual(response.data[0]['name'], 'Blue Sky')
        self.assertIn('is_online', response.data[0])
        self.assertNotIn('email', response.data[0])
        self.assertNotIn('phone_number', response.data[0])
