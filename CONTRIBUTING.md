# Contributing to Flutter Movie App

First off, thank you for considering contributing to Flutter Movie App! It's people like you that make this project such a great tool for learning Flutter and Clean Architecture.

## Table of Contents

- [Code of Conduct](#code-of-conduct)
- [How Can I Contribute?](#how-can-i-contribute)
  - [Reporting Bugs](#reporting-bugs)
  - [Suggesting Enhancements](#suggesting-enhancements)
  - [Pull Requests](#pull-requests)
- [Development Setup](#development-setup)
- [Style Guidelines](#style-guidelines)
  - [Git Commit Messages](#git-commit-messages)
  - [Dart Style Guide](#dart-style-guide)
  - [Architecture Guidelines](#architecture-guidelines)
- [Additional Notes](#additional-notes)

## Code of Conduct

This project and everyone participating in it is governed by a simple rule: **Be respectful and constructive**. By participating, you are expected to uphold this principle.

## How Can I Contribute?

### Reporting Bugs

Before creating bug reports, please check the existing issues to avoid duplicates. When you create a bug report, include as many details as possible:

- **Use a clear and descriptive title**
- **Describe the exact steps to reproduce the problem**
- **Provide specific examples** (code snippets, screenshots, etc.)
- **Describe the behavior you observed** and what you expected to see
- **Include details about your environment:**
  - Flutter version (`flutter --version`)
  - Dart version
  - OS version
  - Device/Emulator specs

**Example Bug Report:**

```markdown
## Bug: Movie details not loading on iOS

### Steps to Reproduce:
1. Launch app on iOS simulator (iPhone 13, iOS 15.0)
2. Tap on any movie from the trending list
3. Wait for 5+ seconds

### Expected Behavior:
Movie details page should load with cast, trailers, and synopsis

### Actual Behavior:
Loading spinner continues indefinitely, no error message shown

### Environment:
- Flutter: 3.0.5
- Dart: 2.17.6
- iOS: 15.0
- Device: iPhone 13 Simulator
```

### Suggesting Enhancements

Enhancement suggestions are tracked as GitHub issues. When creating an enhancement suggestion, include:

- **Clear and descriptive title**
- **Detailed description** of the proposed feature
- **Rationale**: Why would this be useful?
- **Examples**: How would it work? (mockups, code examples, etc.)
- **Alternatives considered**

### Pull Requests

1. **Fork the repository** and create your branch from `main`
2. **Follow the development setup** below
3. **Make your changes** following our style guidelines
4. **Test your changes** thoroughly
5. **Update documentation** if needed
6. **Submit a pull request**

#### Pull Request Guidelines:

- Fill in the PR template completely
- Link to related issues
- Include screenshots for UI changes
- Ensure all tests pass
- Follow the code style guidelines
- Keep PRs focused on a single concern

## Development Setup

### 1. Clone your fork

```bash
git clone https://github.com/YOUR_USERNAME/flutter-movie-app.git
cd flutter-movie-app
```

### 2. Add upstream remote

```bash
git remote add upstream https://github.com/barisariburnu/flutter-movie-app.git
```

### 3. Install dependencies

```bash
flutter pub get
```

### 4. Configure environment

```bash
cp .env.example .env
# Add your TMDb API key to .env
```

### 5. Create a branch

```bash
git checkout -b feature/my-new-feature
```

### 6. Make your changes

Follow the architecture and style guidelines below.

### 7. Test your changes

```bash
flutter test
flutter run
```

### 8. Commit and push

```bash
git add .
git commit -m "feat: add my new feature"
git push origin feature/my-new-feature
```

### 9. Create Pull Request

Go to GitHub and create a pull request from your fork.

## Style Guidelines

### Git Commit Messages

We follow [Conventional Commits](https://www.conventionalcommits.org/):

- **feat**: A new feature
- **fix**: A bug fix
- **docs**: Documentation only changes
- **style**: Changes that don't affect code meaning (formatting, etc.)
- **refactor**: Code changes that neither fix bugs nor add features
- **perf**: Performance improvements
- **test**: Adding or updating tests
- **chore**: Changes to build process or auxiliary tools

**Examples:**

```
feat: add movie search functionality
fix: resolve crash on empty movie list
docs: update README with new screenshots
style: format code according to Dart style guide
refactor: extract movie card widget
perf: optimize image loading with caching
test: add unit tests for movie repository
chore: update dependencies to latest versions
```

### Dart Style Guide

- Follow the [official Dart style guide](https://dart.dev/guides/language/effective-dart/style)
- Use `dart format` to format your code
- Run `dart analyze` to check for issues
- Maximum line length: 80 characters (flexible to 120 for readability)
- Use meaningful variable and function names
- Add documentation comments for public APIs

### Architecture Guidelines

This project follows **Clean Architecture** with three layers:

#### 1. Presentation Layer (`lib/presentation/`)
- **Widgets**: Reusable UI components
- **Screens**: Full-page views
- **BLoCs**: State management logic
- Keep widgets focused and composable
- BLoCs should emit states, not perform business logic

#### 2. Domain Layer (`lib/domain/`)
- **Entities**: Core business objects (immutable)
- **Use Cases**: Single-responsibility business logic
- **Repository Interfaces**: Abstract contracts
- No Flutter dependencies
- Pure Dart code only

#### 3. Data Layer (`lib/data/`)
- **Models**: Data transfer objects (extend Entities)
- **Repository Implementations**: Concrete data access
- **Data Sources**: Remote/Local data providers
- Handle data transformation

#### Best Practices:
- **Dependency Rule**: Dependencies point inward (Presentation → Domain ← Data)
- **Single Responsibility**: Each class has one job
- **Dependency Injection**: Use `get_it` for loose coupling
- **Testability**: Write testable code
- **Immutability**: Prefer immutable objects

### Testing Guidelines

- Write unit tests for use cases and repositories
- Write widget tests for custom widgets
- Keep tests simple and focused
- Mock external dependencies
- Aim for meaningful test coverage (not just high numbers)

## Project Structure

```
lib/
├── common/              # Shared utilities, constants, extensions
├── data/                # Data layer
│   ├── core/            # API clients, constants
│   ├── models/          # Data models
│   ├── data_sources/    # Remote/Local data sources
│   └── repositories/    # Repository implementations
├── domain/              # Domain layer
│   ├── entities/        # Business entities
│   ├── repositories/    # Repository interfaces
│   └── usecases/        # Business logic use cases
├── presentation/        # Presentation layer
│   ├── blocs/           # BLoC state management
│   ├── journeys/        # Screens and pages
│   ├── widgets/         # Reusable widgets
│   └── themes/          # Theme configuration
└── di/                  # Dependency injection setup
```

## Additional Notes

### Adding New Dependencies

- Check if the dependency is necessary
- Prefer well-maintained packages
- Update `pubspec.yaml`
- Run `flutter pub get`
- Update documentation if needed

### Adding New Features

1. Create a use case in the domain layer
2. Implement repository method if needed
3. Create/update BLoC for state management
4. Build UI components
5. Wire up with dependency injection
6. Add tests
7. Update documentation

### Question?

Feel free to open an issue with the `question` label or reach out to the maintainer.

---

Thank you for contributing! 🎉
