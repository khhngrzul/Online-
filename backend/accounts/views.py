from rest_framework import generics, status
from rest_framework.exceptions import PermissionDenied
from django.db.models import Q, Value
from django.db.models.functions import Concat
from django.utils import timezone
from rest_framework.permissions import AllowAny, IsAuthenticated
from rest_framework.parsers import FormParser, MultiPartParser
from rest_framework.response import Response
from rest_framework.views import APIView
from rest_framework_simplejwt.views import TokenObtainPairView, TokenRefreshView

from .models import PRESENCE_TIMEOUT, StudentProfile, TuitionBalance
from .payment_serializers import TuitionBalanceSerializer
from .school_info import SchoolInfoUnavailable, answer_school_question
from .serializers import (
    LoginSerializer,
    RegisterSerializer,
    StudentDirectorySerializer,
    UserProfileSerializer,
)


class RegisterView(generics.CreateAPIView):
    serializer_class = RegisterSerializer
    permission_classes = [AllowAny]


class LoginView(TokenObtainPairView):
    serializer_class = LoginSerializer
    permission_classes = [AllowAny]


class MeView(APIView):
    permission_classes = [IsAuthenticated]
    parser_classes = [MultiPartParser, FormParser]

    def get(self, request):
        serializer = UserProfileSerializer(
            request.user,
            context={'request': request},
        )
        return Response(serializer.data)

    def patch(self, request):
        profile = request.user.student_profile
        image = request.data.get('image')
        if image is not None:
            profile.image = image
            profile.save(update_fields=['image'])
        serializer = UserProfileSerializer(
            request.user,
            context={'request': request},
        )
        return Response(serializer.data)


class PresenceView(APIView):
    permission_classes = [IsAuthenticated]

    def post(self, request):
        now = timezone.now()
        StudentProfile.objects.filter(user=request.user).update(last_seen=now)
        online_profiles = StudentProfile.objects.select_related('user').filter(
            last_seen__gte=now - PRESENCE_TIMEOUT,
        )
        online_codes = [
            profile.student_code or profile.user.username
            for profile in online_profiles
        ]
        return Response({'online_codes': online_codes})


class StudentSearchView(generics.ListAPIView):
    serializer_class = StudentDirectorySerializer
    permission_classes = [IsAuthenticated]

    def get_queryset(self):
        students = StudentProfile.objects.select_related('user').filter(
            user__is_active=True,
        ).exclude(user=self.request.user)
        search = self.request.query_params.get('search', '').strip()
        if search:
            students = students.annotate(
                full_name=Concat(
                    'user__last_name',
                    Value(' '),
                    'user__first_name',
                ),
                reverse_full_name=Concat(
                    'user__first_name',
                    Value(' '),
                    'user__last_name',
                ),
            ).filter(
                Q(student_code__icontains=search)
                | Q(user__first_name__icontains=search)
                | Q(user__last_name__icontains=search)
                | Q(full_name__icontains=search)
                | Q(reverse_full_name__icontains=search)
                | Q(department__icontains=search)
                | Q(course__icontains=search)
            )
        return students.order_by('-user__date_joined', 'student_code')[:50]


class MyTuitionBalancesView(generics.ListAPIView):
    serializer_class = TuitionBalanceSerializer
    permission_classes = [IsAuthenticated]

    def get_queryset(self):
        try:
            profile = self.request.user.student_profile
        except StudentProfile.DoesNotExist:
            raise PermissionDenied('Оюутны профайл олдсонгүй.')
        return TuitionBalance.objects.filter(profile=profile)


class SchoolInfoView(APIView):
    permission_classes = [AllowAny]

    def get(self, request):
        question = request.query_params.get('q', '').strip()
        if not question or len(question) > 200:
            return Response(
                {'detail': 'Асуултаа 1-200 тэмдэгтээр оруулна уу.'},
                status=status.HTTP_400_BAD_REQUEST,
            )
        try:
            return Response(answer_school_question(question))
        except SchoolInfoUnavailable:
            return Response(
                {
                    'detail': (
                        'Мандах Их Сургуулийн сайтаас мэдээлэл татах боломжгүй байна. '
                        'https://mandakh.edu.mn сайтаас шалгана уу.'
                    )
                },
                status=status.HTTP_503_SERVICE_UNAVAILABLE,
            )


class RefreshView(TokenRefreshView):
    permission_classes = [AllowAny]
