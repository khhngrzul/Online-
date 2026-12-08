# Campus Hub — Flutter

Оюутны солилцоо, мэдээллийн апп (дарсны өнгө, оюутны кодоор нэвтрэх, зураг оруулах).

## Ажиллуулах

Flutter болон Python суулгасан байна.

1. Backend-ийг асаана:
   ```powershell
   cd backend
   python -m pip install -r requirements.txt
   python manage.py migrate
   $env:DEBUG = "true"
   python manage.py runserver 0.0.0.0:8000
   ```
   `$env:DEBUG = "true"`-г сервер асаадаг яг тэр terminal дээр runserver-ээс өмнө ажиллуулна. Шинэ оюутны эрхийг аппын **Бүртгүүлэх** хэсгээс үүсгэнэ.
2. Өөр terminal дээр Flutter-ийг асаана:
   ```powershell
   flutter pub get
   flutter run -d chrome
   ```
   Android emulator-ийн API хаягийг код автоматаар `10.0.2.2:8000` болгоно.
3. Өөр компьютер/утаснаас холбохдоо Flutter-ийг `--dart-define=API_BASE_URL=http://<backend-ийн-LAN-IP>:8000/api`-тай ажиллуулж, Django-ийн `ALLOWED_HOSTS` орчинд backend-ийн IP-г нэмнэ.
4. iOS: `ios/Runner/Info.plist` дотор `NSPhotoLibraryUsageDescription` байна.

## Өгөгдөл ба API

Зарын жагсаалт, ангилал, зурагтай зар нэмэх/устгах үйлдэл Django API-тай холбогдоно:

- `GET/POST /api/items/`
- `DELETE /api/items/<id>/`
- `GET /api/categories/`
- `POST /api/auth/register/`
- `POST /api/auth/login/` — JWT access/refresh токен буцаана
- `POST /api/auth/token/refresh/`
- `GET /api/auth/me/` — `Authorization: Bearer <access>` шаардлагатай
- `GET /api/auth/payments/me/` — нэвтэрсэн оюутны төлбөрийн бүртгэлийг л буцаана
- `GET /api/auth/school-info/?q=<асуулт>` — `mandakh.edu.mn`-ийн албан ёсны хуудсуудаас холбогдох мэдээлэл, эх сурвалж буцаана

Backend анх ажиллахад migration нь ангилал болон жишээ зар үүсгэнэ. Бүртгүүлэхдээ оюутны код, нэр, утас, и-мэйл, курс, тэнхим болон 8-аас дээш тэмдэгттэй нууц үг оруулна. Самбарын нийтлэл, чат, таалагдсан зар одоогоор Flutter-ийн local state-д хэвээр; эдгээр нь backend-д синк хийгдээгүй.

Сургалтын төлбөрийг `/admin/` хэсгийн **Төлбөрийн үлдэгдэл** цэсээр санхүүгийн ажилтан бүртгэнэ. `python manage.py createsuperuser` командаар админ эрх үүсгээд, ажилтныг админд нэмэн `Tuition balance`-ийн харах/нэмэх/өөрчлөх эрхийг олгоно. Шинэ backend хувилбар байршуулсны дараа `python manage.py migrate` командыг ажиллуулж, төлбөрийн хүснэгтийг үүсгэнэ. Оюутан аппын AI туслахаас зөвхөн өөрийн бүртгэлтэй хичээлийн жил, улирал, нийт төлбөр, төлсөн дүн, төлөв, үлдэгдэл болон төлөх хугацааг асууж харна. Сургуулийн ерөнхий асуултад албан ёсны сайтаас олдсон хэсэг болон холбоосыг харуулна. Төлбөрийн гүйлгээ өөрөө энэ хувилбарт апп дотор хийгдэхгүй.

## Бүтэц
```
lib/
  main.dart       апп эхлэх цэг + доод цэс
  models.dart     өнгө, модель, state, туслах функц
  api_service.dart Django REST API хүсэлтүүд
  nevtreh.dart    нэвтрэх / бүртгүүлэх (оюутны код)
  nuur.dart       нүүр + самбар
  zar_chat.dart   зар, зарын дэлгэрэнгүй, зар нэмэх, чат
  profile.dart    профайл + профайл засах
```
