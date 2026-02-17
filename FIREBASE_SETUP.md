# Firebase Setup Instructions

## Android Setup

1. **Firebase Console**
   - https://console.firebase.google.com/ ga o'ting
   - "Add project" tugmasini bosing
   - Loyiha nomini kiriting: "TATU Library"
   - Google Analytics'ni yoqish (optional)
   - Loyihani yarating

2. **Android App qo'shish**
   - Firebase Console'da Android ikonkasini bosing
   - Android package name: `uz.tatu.library`
   - App nickname: `TATU Library Android`
   - SHA-1 certificate (optional, lekin tavsiya etiladi)
   
3. **google-services.json yuklab olish**
   - Download `google-services.json` tugmasini bosing
   - Yuklab olingan faylni quyidagi joyga qo'ying:
     ```
     android/app/google-services.json
     ```

4. **Firestore Database yaratish**
   - Firebase Console → Build → Firestore Database
   - "Create database" tugmasini bosing
   - Start in test mode (keyinchalik production modega o'tkazish mumkin)
   - Location: tanlang (masalan, europe-west)

## iOS Setup

1. **iOS App qo'shish**
   - Firebase Console'da iOS ikonkasini bosing
   - iOS bundle ID: `uz.tatu.library`
   - App nickname: `TATU Library iOS`

2. **GoogleService-Info.plist yuklab olish**
   - Download `GoogleService-Info.plist` tugmasini bosing
   - Faylni Xcode orqali qo'shing:
     - Xcode'da loyihani oching
     - Runner → Runner papkasiga right-click → Add Files to "Runner"
     - `GoogleService-Info.plist` faylini tanlang
     - "Copy items if needed" checkboxini belgilang
     - "Add" tugmasini bosing

## Firestore Collections va Documents

### 1. Books Collection

Collection nomi: `books`

Sample document:
```json
{
  "title": "Clean Code",
  "author": "Robert C. Martin",
  "category": "Programming",
  "imageUrl": "https://images-na.ssl-images-amazon.com/images/I/41xShlnTZTL._SX376_BO1,204,203,200_.jpg",
  "isAvailable": true,
  "qrCode": "BOOK001",
  "description": "A Handbook of Agile Software Craftsmanship",
  "publishYear": "2008",
  "totalCopies": 5,
  "availableCopies": 3
}
```

Qo'shimcha kitoblar qo'shish uchun:
- Firestore Console'da `books` collection ochiladi
- "Add document" tugmasini bosing
- Auto-ID yoki custom ID tanlang
- Yuqoridagi formatda ma'lumotlarni kiriting

### 2. Users Collection

Collection nomi: `users`

Sample document (User ID = document ID):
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

## Firebase Security Rules

Firestore → Rules'ga o'ting va quyidagi qoidalarni kiriting:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // Books collection - Read: anyone authenticated, Write: admin only
    match /books/{bookId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null && 
                     get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'admin';
    }
    
    // Users collection - Users can only read/write their own data
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
      allow read: if request.auth != null;
    }
    
    // Borrowings collection
    match /borrowings/{borrowingId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null;
      allow update, delete: if request.auth != null && 
                              (resource.data.userId == request.auth.uid || 
                               get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'admin');
    }
  }
}
```

## Firebase Authentication Setup

1. Firebase Console → Build → Authentication
2. "Get started" tugmasini bosing
3. Sign-in methods:
   - Email/Password'ni yoqing
   - Google Sign-In'ni yoqing (optional)

4. Users'ni qo'shish:
   - Users tab'ga o'ting
   - "Add user" tugmasini bosing
   - Email va parol kiriting

## Test Data

Firestore'ga test ma'lumotlari qo'shish uchun:

### Books Collection Test Data

```javascript
// Document ID: book1
{
  "title": "Algoritmar va Ma'lumotlar Tuzilmalari",
  "author": "Thomas H. Cormen",
  "category": "Computer Science",
  "imageUrl": "https://m.media-amazon.com/images/I/41T0iBxY8FL.jpg",
  "isAvailable": true,
  "qrCode": "BOOK001",
  "description": "Dasturlash tillardagi algoritmar va ma'lumotlar tuzilmalari",
  "publishYear": "2009",
  "totalCopies": 10,
  "availableCopies": 7
}

// Document ID: book2
{
  "title": "Python Programming",
  "author": "Mark Lutz",
  "category": "Programming",
  "imageUrl": "https://m.media-amazon.com/images/I/51-68oE7PbL.jpg",
  "isAvailable": true,
  "qrCode": "BOOK002",
  "description": "Pythonda dasturlashni o'rganish",
  "publishYear": "2020",
  "totalCopies": 8,
  "availableCopies": 5
}

// Document ID: book3
{
  "title": "Flutter Complete Reference",
  "author": "Alberto Miola",
  "category": "Mobile Development",
  "imageUrl": "https://m.media-amazon.com/images/I/51nN6bPZ1BL.jpg",
  "isAvailable": false,
  "qrCode": "BOOK003",
  "description": "Flutter bilan mobil ilovalar yaratish",
  "publishYear": "2021",
  "totalCopies": 5,
  "availableCopies": 0
}
```

## Tekshirish

1. Terminal'da loyiha papkasiga o'ting
2. `flutter pub get` buyrug'ini bajaring
3. `flutter run` buyrug'i bilan ilovani ishga tushiring
4. Firebase connection'ni tekshirish uchun:
   - Ilovani oching
   - Agar kitoblar ro'yxati ko'rinsa - Firebase to'g'ri ulangan
   - Agar xatolik bo'lsa - Loglarni tekshiring

## Troubleshooting

### Android
- `google-services.json` fayli to'g'ri joyda ekanligini tekshiring
- `android/app/build.gradle` faylida `apply plugin: 'com.google.gms.google-services'` qatori borligini tekshiring

### iOS
- `GoogleService-Info.plist` fayli Xcode'da Runner papkasida ekanligini tekshiring
- Podfile'da Firebase podlari to'g'ri sozlanganligini tekshiring

### General
- Internet ulanishi borligini tekshiring
- Firebase Console'da loyiha to'g'ri sozlanganligini tasdiqlang
