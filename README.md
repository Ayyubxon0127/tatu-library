# TATU Library - Advanced Mobile Library Management System

## 📚 Loyiha Haqida

TATU Library - bu Toshkent Axborot Texnologiyalari Universiteti kutubxonasi uchun ishlab chiqilgan zamonaviy mobil ilova. Flutter framework asosida Clean Architecture prinsiplariga rioya qilingan holda yaratilgan.

## 🎯 Asosiy Xususiyatlar

- ✅ **Kitoblar Katalogi**: Barcha mavjud kitoblarni ko'rish
- 🔍 **Qidirish**: Kitob nomi, muallif yoki kategoriya bo'yicha qidirish
- 📱 **QR Kod Skanerlash**: Kitoblarni QR kod orqali topish
- 📖 **Kitob Tafsilotlari**: Kitob haqida to'liq ma'lumot
- 🎫 **Bron Qilish**: Mavjud kitoblarni bron qilish imkoniyati
- 👤 **Profil**: Foydalanuvchi profili va statistika

## 🏗️ Arxitektura

Loyiha **Clean Architecture** prinsiplariga asoslangan:

```
lib/
├── core/
│   ├── constants/       # Doimiy qiymatlar (ranglar, o'lchamlar)
│   ├── theme/          # Ilova temalari
│   ├── error/          # Xatoliklarni boshqarish
│   ├── utils/          # Yordamchi funksiyalar
│   └── di/             # Dependency Injection
├── data/
│   ├── models/         # Data modellari
│   ├── repositories/   # Repository implementation
│   └── datasources/    # Firebase datasources
├── domain/
│   ├── entities/       # Business entities
│   ├── repositories/   # Repository interfaces
│   └── usecases/       # Business logic
└── presentation/
    ├── bloc/           # State management (BLoC)
    ├── views/          # UI screens
    └── widgets/        # Reusable widgets
```

## 🛠️ Texnologiyalar

- **Framework**: Flutter 3.0+
- **State Management**: Flutter BLoC
- **Dependency Injection**: Get_it
- **Backend**: Firebase (Firestore + Auth)
- **Caching**: Cached Network Image
- **QR Scanner**: Mobile Scanner
- **UI**: Google Fonts, Shimmer

## 📦 Paketlar

```yaml
dependencies:
  flutter_bloc: ^8.1.3
  get_it: ^7.6.4
  firebase_core: ^2.24.2
  cloud_firestore: ^4.13.6
  firebase_auth: ^4.15.3
  cached_network_image: ^3.3.0
  google_fonts: ^6.1.0
  shimmer: ^3.0.0
  mobile_scanner: ^3.5.5
  equatable: ^2.0.5
  dartz: ^0.10.1
```

## 🚀 O'rnatish va Ishga Tushirish

### 1. Talablar
- Flutter SDK 3.0+
- Dart SDK 3.0+
- Android Studio / VS Code
- Firebase loyihasi

### 2. Loyihani Klonlash
```bash
git clone <repository-url>
cd tatu_library
```

### 3. Dependencylarni O'rnatish
```bash
flutter pub get
```

### 4. Firebase Konfiguratsiyasi

#### Android uchun:
1. Firebase Console'da loyiha yarating
2. Android app qo'shing
3. `google-services.json` faylini yuklab oling
4. Faylni `android/app/` papkasiga joylashtiring
5. `android/build.gradle` faylida classpath qo'shing:
```gradle
classpath 'com.google.gms:google-services:4.3.15'
```
6. `android/app/build.gradle` faylida plugin qo'shing:
```gradle
apply plugin: 'com.google.gms.google-services'
```

#### iOS uchun:
1. Firebase Console'da iOS app qo'shing
2. `GoogleService-Info.plist` faylini yuklab oling
3. Faylni Xcode orqali `ios/Runner` papkasiga qo'shing

### 5. Firestore Ma'lumotlar Bazasi

Firestore'da quyidagi collectionlarni yarating:

**books** collection (kitoblar):
```json
{
  "title": "Kitob nomi",
  "author": "Muallif ismi",
  "category": "Kategoriya",
  "imageUrl": "https://example.com/image.jpg",
  "isAvailable": true,
  "qrCode": "BOOK001",
  "description": "Kitob tavsifi",
  "publishYear": "2024",
  "totalCopies": 5,
  "availableCopies": 3
}
```

**users** collection (foydalanuvchilar):
```json
{
  "name": "Student Name",
  "studentId": "12345678",
  "email": "student@tatu.uz",
  "borrowedBooks": [],
  "photoUrl": "",
  "faculty": "Computer Science",
  "course": "3"
}
```

### 6. Ilovani Ishga Tushirish
```bash
flutter run
```

## 🎨 Dizayn Tizimi

### Ranglar (TATU Brend)
- **Primary**: #003366 (To'q ko'k)
- **Secondary**: #0066CC
- **Accent**: #00AAFF
- **Background**: #F5F7FA
- **White**: #FFFFFF
- **Grey**: #9E9E9E

### Komponentlar
- Modern kartochkalar (shadow effekti bilan)
- Yumaloq burchaklar (8-20px)
- Gradient buttonlar
- Shimmer loading effekti
- Smooth animatsiyalar

## 📱 Ekranlar

1. **Home Screen**: Kitoblar ro'yxati (Grid view)
2. **Book Detail Screen**: Kitob tafsilotlari
3. **QR Scanner Screen**: QR kod skanerlash
4. **Profile Screen**: Foydalanuvchi profili

## 🔐 Xavfsizlik

- Firebase Authentication orqali foydalanuvchilarni autentifikatsiya
- Firestore Security Rules bilan ma'lumotlarni himoyalash
- User ID orqali shaxsiy ma'lumotlarni ajratish

## 📝 Firebase Security Rules (Tavsiya)

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /books/{bookId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null && request.auth.token.admin == true;
    }
    
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

## 🐛 Muammolarni Hal Qilish

### Firebase Connection Issues
- `google-services.json` faylini tekshiring
- Firebase Console'da app sozlamalari to'g'riligini tasdiqlang

### QR Scanner ishlamasa
- Kamera ruxsatlarini tekshiring
- Android: `AndroidManifest.xml`'da permissions
- iOS: `Info.plist`'da camera usage description

## 👨‍💻 Ishlab Chiquvchi

TATU Library - Senior Flutter Developer tomonidan yaratildi.

## 📄 Litsenziya

Bu loyiha TATU uchun maxsus ishlab chiqilgan.

## 🔄 Kelajakdagi Yangilanishlar

- [ ] Push notifications
- [ ] Offline mode
- [ ] Dark theme
- [ ] Multi-language support
- [ ] Book recommendations
- [ ] Social features
