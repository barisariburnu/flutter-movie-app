# Flutter Movie App 🎬

A beautifully designed Flutter movie application showcasing **Clean Architecture** with **BLoC pattern**. Browse trending movies, explore detailed information, watch trailers, and discover your next favorite film with this feature-rich app powered by The Movie Database (TMDb) API.

![Flutter](https://img.shields.io/badge/Flutter-3.0+-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-2.12+-0175C2?logo=dart&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green.svg)

## ✨ Features

- **🎥 Movie Browsing**: Explore trending, popular, now playing, and upcoming movies
- **📱 Responsive Design**: Optimized UI using Flutter ScreenUtil for different screen sizes
- **🎬 Movie Details**: View comprehensive information including cast, crew, ratings, and synopsis
- **▶️ Trailer Playback**: Watch movie trailers directly within the app
- **🌍 Multi-language Support**: Available in English and Spanish
- **🎨 Beautiful UI**: Modern, dark-themed interface with smooth animations
- **📡 Offline-First**: Cached network images for better performance
- **🏗️ Clean Architecture**: Separation of concerns with presentation, domain, and data layers
- **🔄 State Management**: Robust state management using BLoC pattern
- **💬 User Feedback**: Optional integrated feedback system with Wiredash

## 📸 Screenshots

<!-- Add screenshots here when available -->
_Screenshots coming soon..._

## 🏛️ Architecture

This project follows **Clean Architecture** principles with three main layers:

```
lib/
├── presentation/    # UI layer (Widgets, Screens, BLoCs)
├── domain/          # Business logic layer (Entities, Use Cases, Repository Interfaces)
└── data/            # Data layer (Models, Repository Implementations, Data Sources)
```

### Key Architectural Components:

- **BLoC Pattern**: For predictable state management
- **Dependency Injection**: Using get_it for loose coupling
- **Repository Pattern**: Abstract data sources from business logic
- **Use Cases**: Single responsibility business logic units
- **Entities**: Core business models

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.0 or higher)
- Dart SDK (2.12 or higher)
- Android Studio / VS Code
- TMDb API Key

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/barisariburnu/flutter-movie-app.git
   cd flutter-movie-app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure TMDb API Key**
   
   a. Get your free API key from [The Movie Database](https://www.themoviedb.org/settings/api)
   
   b. Copy the environment example file:
   ```bash
   cp .env.example .env
   ```
   
   c. Open `.env` and add your API key:
   ```env
   TMDB_API_KEY=your_actual_api_key_here
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## 🔧 Configuration

### Required Configuration

- **TMDb API Key**: Required for the app to fetch movie data
  - Sign up at [TMDb](https://www.themoviedb.org/)
  - Navigate to Settings → API
  - Copy your API key to `.env`

### Optional Configuration

- **Wiredash** (Feedback System): Optional for collecting user feedback
  - Sign up at [Wiredash](https://wiredash.io/)
  - Add credentials to `.env`:
    ```env
    WIREDASH_PROJECT_ID=your_project_id
    WIREDASH_SECRET=your_secret
    ```

## 📦 Dependencies

### Core Dependencies
- **flutter_bloc** (^7.1.0) - State management
- **get_it** (^7.2.0) - Dependency injection
- **http** (^0.13.3) - HTTP client
- **dartz** (^0.10.0) - Functional programming
- **equatable** (^2.0.3) - Value equality

### UI Dependencies
- **google_fonts** (^2.1.0) - Custom fonts
- **flutter_screenutil** (^5.0.0+2) - Responsive UI
- **cached_network_image** (^3.1.0) - Image caching
- **flutter_svg** (^0.22.0) - SVG support
- **youtube_player_flutter** (^8.0.0) - Trailer playback

### Utility Dependencies
- **flutter_dotenv** (^5.0.2) - Environment variable management
- **wiredash** (^0.7.0+1) - User feedback (optional)

## 📱 Supported Platforms

- ✅ Android
- ✅ iOS
- ✅ Web (experimental)

## 🤝 Contributing

Contributions are welcome! Please check out our [Contributing Guidelines](CONTRIBUTING.md) for details on how to get started.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **TMDb API** - This product uses the TMDb API but is not endorsed or certified by TMDb
- **Flutter Team** - For the amazing framework
- **Community Contributors** - For their valuable input and contributions

## 📧 Contact

**Barış Arıburnu**
- GitHub: [@barisariburnu](https://github.com/barisariburnu)

## 🔗 Links

- [TMDb API Documentation](https://developers.themoviedb.org/3)
- [Flutter Documentation](https://flutter.dev/docs)
- [BLoC Pattern](https://bloclibrary.dev/)

---

**Note**: This app is developed for educational purposes and is not affiliated with or endorsed by The Movie Database (TMDb).

⭐ If you find this project helpful, please give it a star!
