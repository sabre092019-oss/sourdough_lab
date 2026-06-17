# SOURDOUGH LAB

**Bake • Ferment • Share • Learn**

Platform komunitas sourdough dan artisan bread modern untuk Indonesia.

## Tentang Aplikasi

Sourdough Lab adalah aplikasi mobile (Android & iOS) yang dirancang untuk membangun komunitas pecinta sourdough dan artisan bread modern. Aplikasi ini menyediakan:

- 📖 Resep sourdough dan bread dari pemula hingga advanced
- 🧮 Calculator untuk bakers percentage dan hydration
- ⏱️ Timer fermentasi otomatis dengan notifikasi
- 📓 Baking journal untuk mencatat hasil baking
- 👥 Komunitas untuk berbagi foto dan tips
- 🍄 Starter tracker untuk monitoring starter
- 🤖 AI Recipe Generator dan Troubleshooter (Premium)

## Target User

- Pemula sourdough
- Home baker
- Artisan baker
- Bakery owner
- Komunitas baking Indonesia
- Pecinta fermentasi alami

## Tech Stack

### Frontend
- **Flutter** (Latest Stable)
- **Material Design 3**
- **Riverpod** (State Management)
- **GoRouter** (Navigation)

### Backend
- **Firebase Auth** (Authentication)
- **Cloud Firestore** (Database)
- **Firebase Storage** (File Storage)
- **Firebase Messaging** (Push Notifications)
- **Firebase Analytics** (Analytics)
- **Firebase Crashlytics** (Error Tracking)

### Local Storage
- **Hive** (NoSQL Local DB)
- **SharedPreferences** (Settings)

### Architecture
- **Clean Architecture**
- **Feature-First Structure**
- **Repository Pattern**
- **Dependency Injection (Riverpod)**

## Design System

### Color Palette
- **Primary**: #8B5E3C (Premium Brown)
- **Secondary**: #D9A066 (Warm Gold)
- **Accent**: #F5E6CC (Cream)
- **Background**: #FFFDF9 (Off-white)
- **Text**: #2E2E2E (Dark Gray)

### Typography
- **Headings**: Cinzel (Premium, Serif)
- **Body**: Raleway (Modern, Clean)

### Style
- Clean, Premium, Warm
- Modern, Instagram-worthy
- Soft shadows, Rounded corners

## Folder Structure

```
lib/
├── config/              # Configuration files
├── core/                # Core utilities, constants, DI
├── data/                # Data layer (datasources, models, repositories)
├── domain/              # Domain layer (entities, abstract repos)
├── presentation/        # Presentation layer (UI, providers, pages)
└── main.dart           # App entry point
```

Lihat `FOLDER_STRUCTURE.md` untuk struktur lengkap.

## Setup Instructions

### Prerequisites
- Flutter SDK (Latest Stable)
- Android Studio / Xcode
- Firebase Project
- Google Cloud Console

### Installation

1. **Clone Repository**
```bash
git clone <repository-url>
cd sourdough_lab
```

2. **Install Dependencies**
```bash
flutter pub get
```

3. **Setup Firebase**
```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login ke Firebase
firebase login

# Configure Firebase untuk project
flutterfire configure
```

4. **Generate Files**
```bash
# Generate Riverpod providers
dart run build_runner build

# Generate Hive adapters (jika menggunakan adapters)
dart run build_runner build
```

5. **Run Application**
```bash
# Development
flutter run

# Production
flutter run --release
```

## Firebase Setup

### Firestore Database
Buat collections sesuai dengan struktur di `FirestoreConstants`:
- users
- recipes
- recipe_categories
- community_posts
- comments
- likes
- bookmarks
- journals
- starter_logs
- notifications
- followers
- premium_users

### Firebase Security Rules
Lihat `firebase-security-rules.txt` untuk implementasi security rules.

### Firebase Storage
Buat folder struktur untuk:
- profile_images/
- recipe_images/
- community_images/
- journal_images/

## Available Features

### Phase 1 (Foundation) ✅
- Project structure
- Theme & design system
- Firebase configuration
- Authentication setup
- Error handling
- Logging system

### Phase 2 (Core Features) 🔄
- Authentication screens (Login, Register, Forgot Password)
- Home screen
- Recipe management
- Calculators
- User profiles
- Community features

### Phase 3 (Advanced Features) ⏳
- Starter tracker
- Fermentation timer
- Baking journal
- Community feed
- Notifications
- Admin panel

### Phase 4 (Premium Features) ⏳
- AI Recipe Generator
- AI Troubleshooter
- Analytics dashboard
- Export/Import recipes

## Development Guide

### Code Style
- Follow Dart Style Guide
- Use meaningful variable names
- Add documentation for public APIs
- Keep functions small and focused

### Commit Convention
```
feat: Add new feature
fix: Fix bug
docs: Update documentation
style: Format code
refactor: Refactor code
test: Add tests
chore: Update dependencies
```

### Testing
```bash
# Run unit tests
flutter test

# Run widget tests
flutter test test/widget

# Run integration tests
flutter test integration_test
```

## Troubleshooting

### Firebase Initialization Error
- Verify Firebase credentials in `firebase_options.dart`
- Ensure Firebase project is active
- Check internet connection

### Build Gradle Error
- Clear build: `flutter clean`
- Update Gradle: `flutter pub upgrade`
- Rebuild: `flutter pub get`

### State Management Error
- Ensure Riverpod providers are initialized
- Check provider dependencies
- Verify models are immutable

## Contributing

1. Create feature branch: `git checkout -b feature/feature-name`
2. Commit changes: `git commit -m 'feat: Add feature'`
3. Push to branch: `git push origin feature/feature-name`
4. Open pull request

## License

Proprietary - Sabre Workshop

## Support

Untuk pertanyaan atau masalah, hubungi:
- Email: support@sabreworkshop.com
- Discord: [Sabre Workshop Community]

---

**Version**: 1.0.0
**Last Updated**: June 2024
**Status**: Phase 1 Complete ✅
