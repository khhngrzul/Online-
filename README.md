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
   `$env:DEBUG = "true"`-г зөвхөн локал хөгжүүлэлтийн сервер асаахдаа, runserver-ээс өмнө серверийнхээ terminal дээр ажиллуулна. Энэ нь `backend/media/` дахь зурагнуудыг локалд үзүүлэхэд хэрэгтэй; production дээр `DEBUG`-г `false` байлгаж, зурагт тусгай static/media storage ашиглана. Шинэ оюутны эрхийг аппын **Бүртгүүлэх** хэсгээс үүсгэнэ.
2. Өөр terminal дээр Flutter-ийг асаана:
   ```powershell
   flutter pub get
   flutter run -d chrome
   ```
   Android emulator-ийн API хаягийг код автоматаар `10.0.2.2:8000` болгоно.
3. Өөр компьютер/утаснаас холбохдоо Flutter-ийг `--dart-define=API_BASE_URL=http://<backend-ийн-LAN-IP>:8000/api`-тай ажиллуулж, Django-ийн `ALLOWED_HOSTS` орчинд backend-ийн IP-г нэмнэ.
4. iOS: `ios/Runner/Info.plist` дотор `NSPhotoLibraryUsageDescription` байна.

## Өгөгдөл ба API

Зар, самбарын нийтлэл, профайлын зураг болон чат Django backend-д хадгалагдана. Зурагнууд `backend/media/` хавтаст хадгалагддаг; локал `runserver`-ээр тэдгээрийг үзүүлэхийн тулд дээрх `DEBUG=true` тохиргоотой асаана.

- `GET/POST /api/items/`
- `DELETE /api/items/<id>/`
- `GET /api/categories/`
- `GET/POST /api/posts/` — нийтлэхэд JWT шаардлагатай
- `POST /api/posts/<id>/like/` — like/unlike; JWT шаардлагатай
- `GET/POST /api/posts/<id>/comments/` — сэтгэгдэл унших/бичих; бичихэд JWT шаардлагатай
- `GET /api/messages/?with=<оюутны-код>` — хоёр талын чат
- `POST /api/messages/` — `recipient_code`, `text`; JWT шаардлагатай
- `GET /api/messages/conversations/` — нэвтэрсэн оюутны чатууд
- `GET /api/notifications/` — тухайн оюутны мэдэгдлүүд
- `POST /api/notifications/mark_read/` — мэдэгдлүүдийг уншсан болгох
- `POST /api/auth/register/`
- `POST /api/auth/login/` — JWT access/refresh токен буцаана
- `POST /api/auth/token/refresh/`
- `GET/PATCH /api/auth/me/` — профайлын зураг солиход JWT шаардлагатай

Backend анх ажиллахад migration нь ангилал болон жишээ зар үүсгэнэ. Бүртгүүлэхдээ оюутны код, нэр, утас, и-мэйл, курс, тэнхим болон 8-аас дээш тэмдэгттэй нууц үг оруулна. Чатын дэлгэц нээлттэй үед мессежийг хоёр секунд тутам, апп нээлттэй үед мэдэгдлийг зургаан секунд тутам шалгана. Энэ нь апп доторх мэдэгдэл; апп хаалттай үед Android/iOS системийн push мэдэгдэл илгээх тохиргоо хийгдээгүй.

## Бүтэц
```
lib/
  main.dart       апп эхлэх цэг + доод цэс
  models.dart     өнгө, модель, state, туслах функц
  api_service.dart Django REST API хүсэлтүүд
  nevtreh.dart    нэвтрэх / бүртгүүлэх (оюутны код)
  nuur.dart       нүүр + самбар
  zar_chat.dart   зар, зарын дэлгэрэнгүй, зар нэмэх, чатын жагсаалт
  chat_page.dart  хоёр оюутны чат
  notifications.dart мэдэгдлийн жагсаалт
  profile.dart    профайл + профайл засах
```
