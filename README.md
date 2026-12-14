# ApnaCare

NestJS + Postgres API (`backend/`) and Flutter app (`mobile/`, Android + iOS).

## Run

```powershell
cd backend
copy .env.example .env        # then set JWT_SECRET (32+ chars)
docker compose -f ../docker-compose.yml up -d db   # Postgres on host port 5433
npm install
npm run start:dev             # http://localhost:3000/api/v1
```

```powershell
cd mobile
flutter run                   # Android emulator talks to the API via 10.0.2.2
```

On a physical phone, point the app at your PC's LAN IP:
`flutter run --dart-define=API_BASE_URL=http://192.168.x.x:3000/api/v1`

`tool/patch_platforms.js` is already applied. Re-run it only if you regenerate the
`android/` or `ios/` folders with `flutter create`.

## API

| Method | Path | Auth |
|---|---|---|
| GET | `/api/v1/health` | – |
| POST | `/api/v1/auth/register` `{email, password, fullName, phone?}` | – |
| POST | `/api/v1/auth/login` `{email, password}` | – |
| GET | `/api/v1/users/me` | Bearer |
