from django.contrib.auth import get_user_model, password_validation
from django.db import transaction
from django.db.models import Q, Value
from django.db.models.functions import Concat, Lower
from rest_framework import serializers
from rest_framework.exceptions import AuthenticationFailed
from rest_framework_simplejwt.serializers import TokenObtainPairSerializer

from .models import StudentProfile

User = get_user_model()


class RegisterSerializer(serializers.ModelSerializer):
    last_name = serializers.CharField(max_length=150)
    first_name = serializers.CharField(max_length=150)
    student_code = serializers.CharField(max_length=30, write_only=True)
    phone_number = serializers.CharField(max_length=20, write_only=True)
    email = serializers.EmailField()
    course = serializers.CharField(
        max_length=20,
        required=False,
        allow_blank=True,
        write_only=True,
    )
    department = serializers.CharField(
        max_length=100,
        required=False,
        allow_blank=True,
        write_only=True,
    )
    password = serializers.CharField(
        write_only=True,
        min_length=8,
        style={'input_type': 'password'},
    )

    class Meta:
        model = User
        fields = (
            'id',
            'last_name',
            'first_name',
            'student_code',
            'phone_number',
            'course',
            'department',
            'email',
            'password',
        )

    def validate_student_code(self, value):
        value = value.strip()
        if (
            not value
            or User.objects.filter(username__iexact=value).exists()
            or StudentProfile.objects.filter(student_code__iexact=value).exists()
        ):
            raise serializers.ValidationError(
                'Энэ оюутны код бүртгэлтэй байна.'
            )
        return value

    def validate_email(self, value):
        value = value.strip().lower()
        if User.objects.filter(email__iexact=value).exists():
            raise serializers.ValidationError(
                'Энэ имэйл хаяг бүртгэлтэй байна.'
            )
        return value

    def validate_password(self, value):
        password_validation.validate_password(value)
        return value

    @transaction.atomic
    def create(self, validated_data):
        student_code = validated_data.pop('student_code')
        phone_number = validated_data.pop('phone_number')
        course = validated_data.pop('course', '')
        department = validated_data.pop('department', '')
        password = validated_data.pop('password')

        user = User.objects.create_user(
            username=student_code,
            password=password,
            **validated_data,
        )
        StudentProfile.objects.create(
            user=user,
            student_code=student_code,
            phone_number=phone_number,
            course=course,
            department=department,
        )
        return user

    def to_representation(self, instance):
        data = super().to_representation(instance)
        profile = instance.student_profile
        data['student_code'] = profile.student_code
        data['phone_number'] = profile.phone_number
        data['course'] = profile.course
        data['department'] = profile.department
        data['role'] = profile.role
        return data


class LoginSerializer(TokenObtainPairSerializer):
    def validate(self, attrs):
        identifier = attrs.get(self.username_field, '').strip()
        password = attrs.get('password', '')
        if not identifier or not password:
            raise AuthenticationFailed('Оюутны код эсвэл нууц үг буруу байна.')

        normalized_identifier = identifier.casefold()
        candidates = (
            User.objects.filter(is_active=True)
            .annotate(
                full_name=Lower(Concat('first_name', Value(' '), 'last_name')),
                reverse_full_name=Lower(
                    Concat('last_name', Value(' '), 'first_name')
                ),
            )
            .filter(
                Q(username__iexact=identifier)
                | Q(email__iexact=identifier)
                | Q(student_profile__student_code__iexact=identifier)
                | Q(full_name=normalized_identifier)
                | Q(reverse_full_name=normalized_identifier)
            )
            .distinct()
        )
        matches = [
            user for user in candidates[:10] if user.check_password(password)
        ]
        if len(matches) != 1:
            raise AuthenticationFailed(
                'Оюутны код, имэйл эсвэл нууц үг буруу байна.'
            )

        refresh = self.get_token(matches[0])
        return {
            'refresh': str(refresh),
            'access': str(refresh.access_token),
        }


class UserProfileSerializer(serializers.ModelSerializer):
    student_code = serializers.SerializerMethodField()
    phone_number = serializers.SerializerMethodField()
    course = serializers.SerializerMethodField()
    department = serializers.SerializerMethodField()
    image = serializers.SerializerMethodField()
    role = serializers.SerializerMethodField()

    class Meta:
        model = User
        fields = (
            'id',
            'last_name',
            'first_name',
            'student_code',
            'phone_number',
            'course',
            'department',
            'email',
            'image',
            'role',
        )

    def _profile(self, user):
        try:
            return user.student_profile
        except StudentProfile.DoesNotExist:
            return None

    def get_student_code(self, user):
        profile = self._profile(user)
        return (profile.student_code or user.username) if profile else user.username

    def get_phone_number(self, user):
        profile = self._profile(user)
        return profile.phone_number if profile else ''

    def get_course(self, user):
        profile = self._profile(user)
        return profile.course if profile else ''

    def get_department(self, user):
        profile = self._profile(user)
        return profile.department if profile else ''

    def get_image(self, user):
        profile = self._profile(user)
        if not profile or not profile.image:
            return None
        request = self.context.get('request')
        image_url = profile.image.url
        return request.build_absolute_uri(image_url) if request else image_url

    def get_role(self, user):
        if user.is_superuser:
            return StudentProfile.Role.ADMIN
        profile = self._profile(user)
        return profile.role if profile else StudentProfile.Role.STUDENT


class StudentDirectorySerializer(serializers.ModelSerializer):
    student_code = serializers.SerializerMethodField()
    name = serializers.SerializerMethodField()
    image = serializers.SerializerMethodField()
    is_online = serializers.BooleanField(read_only=True)
    role = serializers.CharField(read_only=True)

    class Meta:
        model = StudentProfile
        fields = (
            'student_code',
            'name',
            'department',
            'course',
            'image',
            'is_online',
            'role',
        )

    def get_name(self, profile):
        user = profile.user
        return f'{user.last_name} {user.first_name}'.strip() or user.username

    def get_student_code(self, profile):
        return profile.student_code or profile.user.username

    def get_image(self, profile):
        if not profile.image:
            return None
        request = self.context.get('request')
        return (
            request.build_absolute_uri(profile.image.url)
            if request
            else profile.image.url
        )
