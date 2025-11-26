# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- Initial open source release preparation
- Environment variable configuration for API keys
- Comprehensive README with setup instructions
- MIT License
- Contributing guidelines
- This changelog

### Changed
- Refactored API constants to use environment variables
- Made Wiredash feedback system optional and configurable
- Updated project description in pubspec.yaml

### Security
- Removed hardcoded API keys from source code
- Added .env to .gitignore to prevent credential leaks

## [1.0.0] - 2025-11-26

### Added
- Movie browsing (Trending, Popular, Now Playing, Coming Soon)
- Movie detail pages with comprehensive information
- Cast and crew information display
- Trailer playback integration with YouTube
- Multi-language support (English, Spanish)
- Dark theme UI with modern design
- Cached network images for better performance
- Clean Architecture implementation
- BLoC pattern for state management
- Dependency injection with get_it
- Responsive UI using Flutter ScreenUtil
- Optional user feedback system with Wiredash

### Technical Stack
- Flutter SDK 3.0+
- Dart 2.12+
- TMDb API integration
- HTTP client for API calls
- Dartz for functional programming
- Equatable for value equality
- Google Fonts for typography
- SVG support for vector graphics

---

## Release Notes Template

When releasing a new version, use this template:

```markdown
## [X.Y.Z] - YYYY-MM-DD

### Added
- New features and capabilities

### Changed
- Changes in existing functionality

### Deprecated
- Features that will be removed in upcoming releases

### Removed
- Removed features

### Fixed
- Bug fixes

### Security
- Security improvements
```

---

[Unreleased]: https://github.com/barisariburnu/flutter-movie-app/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/barisariburnu/flutter-movie-app/releases/tag/v1.0.0
