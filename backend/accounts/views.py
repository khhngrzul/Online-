from rest_framework import generics, status
from rest_framework.exceptions import PermissionDenied
from rest_framework.permissions import AllowAny, IsAuthenticated
from rest_framework.response import Response
from rest_framework.views import APIView
from rest_framework_simplejwt.views import TokenObtainPairView, TokenRefreshView

from .models import StudentProfile, TuitionBalance
from .payment_serializers import TuitionBalanceSerializer
from .school_info import SchoolInfoUnavailable, answer_school_question
from .serializers import LoginSerializer, RegisterSerializer, UserProfileSerializer


class RegisterView(generics.CreateAPIView):
    serializer_class = RegisterSerializer
    permission_classes = [AllowAny]


class LoginView(TokenObtainPairView):
    serializer_class = LoginSerializer
    permission_classes = [AllowAny]


class MeView(APIView):
    permission_classes = [IsAuthenticated]

    def get(self, request):
        return Response(UserProfileSerializer(request.user).data)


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
