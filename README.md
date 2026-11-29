# Campus Hub

## Run locally

Install Flutter (Dart SDK `>=3.4.0`) and Python 3. The app uses the Django
project in `auth_backend/backend`.

In PowerShell, start the backend:

```powershell
cd auth_backend\backend
python -m venv venv
.\venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
python manage.py migrate
python manage.py runserver 0.0.0.0:8001
```

In a second terminal at the repository root, start Flutter:

```powershell
flutter pub get
flutter run -d chrome
```

The app connects to `http://127.0.0.1:8001` in a browser and uses
`http://10.0.2.2:8001` for the Android emulator. To use a different backend,
pass `--dart-define=API_BASE_URL=https://your-api.example.com` to `flutter run`.
Local development uses SQLite and filesystem media storage; no cloud credentials
are required.

## Deploy to Vercel

Deploy the same GitHub branch as two Vercel projects:

1. **Django API**: set the project root to `auth_backend/backend`. Add these
   Environment Variables for Production (and Preview if used):
   - `DATABASE_URL`: a Neon PostgreSQL connection string (use the pooled URL).
   - `SECRET_KEY`: a strong, unique Django secret.
   - `CORS_ALLOWED_ORIGINS`: the deployed Flutter site's full `https://` URL.
   - `AWS_STORAGE_BUCKET_NAME`, `AWS_ACCESS_KEY_ID`,
     `AWS_SECRET_ACCESS_KEY`, `AWS_S3_ENDPOINT_URL`, and
     `AWS_S3_REGION_NAME`: credentials and endpoint for the existing
     S3-compatible image storage.
   - Optionally, `AWS_S3_CUSTOM_DOMAIN` if the bucket has a public CDN domain.

   The backend build collects static files and applies Django migrations.
2. **Flutter web**: create another Vercel project from the repository root.
   Set `API_BASE_URL` to the deployed Django API origin, such as
   `https://<api-project>.vercel.app`. `vercel.json` builds Flutter Web and
   configures SPA routing.

Never commit database URLs, storage credentials, or Django secrets. Enter them
in the Vercel project settings. Neon is a PostgreSQL provider recommendation;
the database and S3-compatible bucket remain external managed services.
