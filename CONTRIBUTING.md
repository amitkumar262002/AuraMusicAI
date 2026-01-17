# 🤝 Contributing to AuraMusixAI

First off, thank you for considering contributing to AuraMusixAI! It's people like you that make AuraMusixAI such a great tool.

---

## 📋 Table of Contents

- [Code of Conduct](#code-of-conduct)
- [Getting Started](#getting-started)
- [How Can I Contribute?](#how-can-i-contribute)
- [Development Process](#development-process)
- [Code Style Guidelines](#code-style-guidelines)
- [Commit Guidelines](#commit-guidelines)
- [Pull Request Process](#pull-request-process)

---

## 📜 Code of Conduct

This project and everyone participating in it is governed by our Code of Conduct. By participating, you are expected to uphold this code.

### Our Pledge

- **Be Respectful**: Treat everyone with respect
- **Be Constructive**: Provide helpful, constructive feedback
- **Be Inclusive**: Welcome contributors of all backgrounds
- **Be Professional**: Keep interactions professional and courteous

---

## 🚀 Getting Started

### Prerequisites

1. Fork the repository
2. Clone your fork:
   ```bash
   git clone https://github.com/YOUR_USERNAME/AuraMusixAI.git
   cd AuraMusixAI
   ```

3. Add upstream remote:
   ```bash
   git remote add upstream https://github.com/ORIGINAL_OWNER/AuraMusixAI.git
   ```

4. Set up your development environment (see [SETUP.md](SETUP.md))

---

## 💡 How Can I Contribute?

### Reporting Bugs

**Before submitting a bug report:**
- Check the documentation
- Search existing issues
- Test with the latest version

**When submitting a bug report, include:**
- Clear, descriptive title
- Steps to reproduce
- Expected behavior
- Actual behavior
- Screenshots (if applicable)
- Environment details (OS, Flutter version, etc.)

**Template:**
```markdown
**Bug Description**
A clear description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior:
1. Go to '...'
2. Click on '....'
3. See error

**Expected Behavior**
What you expected to happen.

**Screenshots**
If applicable, add screenshots.

**Environment:**
- OS: [e.g. Windows 11]
- Flutter Version: [e.g. 3.38.5]
- App Version: [e.g. 1.0.0]
```

### Suggesting Enhancements

**Enhancement suggestions include:**
- New features
- UI/UX improvements
- Performance optimizations
- Code refactoring

**Template:**
```markdown
**Feature Description**
Clear description of the feature.

**Problem It Solves**
What problem does this solve?

**Proposed Solution**
How would you implement this?

**Alternatives Considered**
Other approaches you've thought about.

**Additional Context**
Any other relevant information.
```

### Contributing Code

**Types of contributions:**
- Bug fixes
- New features
- Documentation improvements
- Test coverage
- Performance improvements
- UI/UX enhancements

---

## 🛠️ Development Process

### 1. Create a Branch

```bash
# Update your main branch
git checkout main
git pull upstream main

# Create a feature branch
git checkout -b feature/your-feature-name
```

**Branch naming convention:**
- `feature/feature-name` - New features
- `fix/bug-name` - Bug fixes
- `docs/doc-name` - Documentation
- `refactor/refactor-name` - Code refactoring
- `test/test-name` - Adding tests

### 2. Make Your Changes

- Write clean, readable code
- Follow coding standards (see below)
- Add comments where necessary
- Update documentation if needed

### 3. Test Your Changes

```bash
# Run analyzer
flutter analyze

# Run tests
flutter test

# Test on device
flutter run
```

### 4. Commit Your Changes

```bash
git add .
git commit -m "feat: add amazing feature"
```

See [Commit Guidelines](#commit-guidelines) for commit message format.

###5. Push to Your Fork

```bash
git push origin feature/your-feature-name
```

### 6. Create Pull Request

- Go to GitHub and create a pull request
- Fill in the PR template
- Link related issues
- Request review

---

## 📐 Code Style Guidelines

### Dart Code Style

**Follow official Dart style guide:**
- [Effective Dart](https://dart.dev/guides/language/effective-dart)
- [Flutter Style Guide](https://github.com/flutter/flutter/wiki/Style-guide-for-Flutter-repo)

### Naming Conventions

```dart
// Classes: PascalCase
class TrackModel { }
class MubertService { }

// Variables & Functions: camelCase
String trackTitle = 'Song';
void generateTrack() { }

// Constants: SCREAMING_SNAKE_CASE
const int MAX_DURATION = 1500;
const String API_BASE_URL = 'https://...';

// Private members: _camelCase
String _internalData;
void _privateMethod() { }

// Files: snake_case.dart
track_model.dart
mubert_service.dart
```

### Code Formatting

```bash
# Format code
flutter format .

# Or in VS Code
# Right-click > Format Document
# Or Shift + Alt + F
```

### Documentation

**Public APIs must have dartdoc comments:**

```dart
/// Generates a track from text prompt.
///
/// [prompt] The text description for music generation.
/// [duration] Track duration in seconds.
///
/// Returns a [Future] that completes with [TrackModel].
///
/// Throws [MubertException] if generation fails.
///
/// Example:
/// ```dart
/// final track = await generateFromText(
///   prompt: 'Upbeat electronic music',
///   duration: 120,
/// );
/// ```
Future<TrackModel> generateFromText({
  required String prompt,
  required int duration,
}) async {
  // Implementation
}
```

### Widget Structure

```dart
class MyWidget extends StatelessWidget {
  // 1. Constructor
  const MyWidget({super.key});

  // 2. Properties
  final String title;

  // 3. Build method
  @override
  Widget build(BuildContext context) {
    return _buildContent();
  }

  // 4. Private helper methods
  Widget _buildContent() {
    // ...
  }
}
```

### State Management

```dart
// Use Provider for state management
class TrackProvider extends ChangeNotifier {
  List<TrackModel> _tracks = [];

  List<TrackModel> get tracks => _tracks;

  Future<void> loadTracks() async {
    // Load tracks
    _tracks = await fetchTracks();
    notifyListeners(); // Notify UI
  }
}
```

---

## 📝 Commit Guidelines

### Commit Message Format

```
<type>(<scope>): <subject>

<body>

<footer>
```

### Types

- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation only
- `style`: Formatting, missing semi-colons, etc.
- `refactor`: Code refactoring
- `test`: Adding tests
- `chore`: Maintenance tasks

### Examples

```bash
# Feature
feat(player): add audio visualizer

# Bug fix
fix(api): handle timeout errors properly

# Documentation
docs(readme): update installation instructions

# Refactoring
refactor(models): simplify track model structure

# Tests
test(services): add unit tests for mubert service
```

### Detailed Commit

```
feat(generation): add image-to-music generation

- Implement image picker
- Add image upload to Mubert API
- Create ImageToMusicScreen
- Add tests for image processing

Closes #123
```

---

## 🔍 Pull Request Process

### PR Checklist

Before submitting, ensure:

- [ ] Code follows style guidelines
- [ ] Self-review of code completed
- [ ] Comments added for complex code
- [ ] Documentation updated
- [ ] No new warnings from analyzer
- [ ] Tests added/updated
- [ ] All tests pass
- [ ] UI tested on device
- [ ] Screenshots/videos included (for UI changes)

### PR Template

```markdown
## Description
Brief description of changes.

## Type of Change
- [ ] Bug fix
- [ ] New feature
- [ ] Breaking change
- [ ] Documentation update

## Testing
How has this been tested?

## Screenshots
If applicable, add screenshots.

## Checklist
- [ ] Code follows style guidelines
- [ ] Self-reviewed code
- [ ] Commented complex code
- [ ] Updated documentation
- [ ] No new warnings
- [ ] Added tests
- [ ] All tests pass
```

### Review Process

1. **Automated Checks**
   - Code analysis
   - Tests
   - Build verification

2. **Code Review**
   - At least 1 approval required
   - Address all review comments
   - Request re-review if needed

3. **Merge**
   - Squash and merge (default)
   - Delete branch after merge

---

## 🏗️ Project-Specific Guidelines

### Adding New Features

1. **Discuss First**
   - Open an issue
   - Discuss implementation
   - Get feedback

2. **Follow Architecture**
   - Use Clean Architecture layers
   - Separate concerns properly
   - Follow existing patterns

3. **Update Tests**
   - Add unit tests
   - Add widget tests if needed
   - Ensure coverage doesn't decrease

4. **Update Documentation**
   - Update relevant .md files
   - Add code comments
   - Update API docs if needed

### Working with Mubert API

- Test with your own API keys
- Don't commit real credentials
- Handle errors gracefully
- Add appropriate logging
- Cache responses when possible

### UI/UX Contributions

- Follow Material 3 guidelines
- Maintain consistent styling
- Use app theme colors
- Test on multiple screen sizes
- Add animations thoughtfully
- Ensure accessibility

---

## 🧪 Testing Guidelines

### Unit Tests

```dart
// test/services/mubert_service_test.dart
void main() {
  group('MubertService', () {
    test('should generate track from text', () async {
      // Arrange
      final service = MubertService();
      
      // Act
      final track = await service.generateFromText(
        prompt: 'Test music',
        duration: 60,
      );
      
      // Assert
      expect(track, isNotNull);
      expect(track.duration, 60);
    });
  });
}
```

### Widget Tests

```dart
// test/widgets/track_card_test.dart
void main() {
  testWidgets('TrackCard displays track title', (tester) async {
    // Arrange
    final track = TrackModel(/* ... */);
    
    // Act
    await tester.pumpWidget(
      MaterialApp(
        home: TrackCard(track: track),
      ),
    );
    
    // Assert
    expect(find.text(track.displayTitle), findsOneWidget);
  });
}
```

---

## 🐛 Debugging Tips

### Enable Verbose Logging

```dart
// lib/config/app_config.dart
static const bool enableVerboseLogging = true;
```

### Use Flutter DevTools

```bash
flutter pub global activate devtools
flutter pub global run devtools
```

### Common Issues

1. **API Errors**: Check credentials in config
2. **Build Failures**: Run `flutter clean && flutter pub get`
3. **Audio Issues**: Check permissions in AndroidManifest.xml
4. **State Issues**: Verify Provider usage

---

## 📚 Resources

### Official Documentation
- [Flutter Docs](https://docs.flutter.dev/)
- [Dart Docs](https://dart.dev/guides)
- [Material Design](https://m3.material.io/)

### Project Documentation
- [README.md](README.md) - Project overview
- [SETUP.md](SETUP.md) - Setup guide
- [MUBERT_API.md](MUBERT_API.md) - API reference
- [PROJECT_STRUCTURE.md](PROJECT_STRUCTURE.md) - Architecture

### Community
- GitHub Discussions
- Discord Server (link in README)
- Stack Overflow tag: `auramusixai`

---

## 🎯 Areas Needing Contribution

### High Priority
- [ ] Implement Mubert Service
- [ ] Create Home Screen UI
- [ ] Add Player functionality
- [ ] Implement caching

### Medium Priority
- [ ] Add search functionality
- [ ] Create playlist management
- [ ] Add offline mode
- [ ] Improve error handling

### Nice to Have
- [ ] Add animations
- [ ] Create custom visualizers
- [ ] Add social features
- [ ] Implement voice commands

---

## 🙏 Recognition

Contributors will be:
- Listed in README.md
- Mentioned in release notes
- Credited in about page
- Given GitHub contributor badge

---

## ❓ Questions?

- Open a GitHub Discussion
- Check existing issues
- Read the documentation
- Ask in Discord

---

## 📄 License

By contributing, you agree that your contributions will be licensed under the MIT License.

---

<div align="center">

**Thank you for contributing to AuraMusixAI! 🎵**

**Together, we're building something amazing! 🚀**

</div>
