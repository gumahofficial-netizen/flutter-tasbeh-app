# Tasbeh Counter App

A beautiful and intuitive Islamic prayer counter (Tasbeh) application built with Flutter. Perfect for keeping track of your Islamic prayers and dhikr (remembrance of Allah).

## Features

✨ **Key Features:**
- 📿 Multiple tasbeh counters with beautiful cards
- 🎯 Set target counts for each tasbeh
- 💾 Persistent data storage with SharedPreferences
- 🌓 Dark and Light theme support
- ➕ Add custom tasbehs
- ✏️ Edit and delete tasbehs
- 🔄 Reset individual or all counters
- 📊 Progress tracking with visual indicators
- 🎉 Target achievement celebration
- 📱 Responsive design

## Default Tasbehs

The app comes pre-loaded with the following tasbehs:
- **Subhanallah** (سبحان الله) - Target: 33
- **Alhamdulillah** (الحمد لله) - Target: 33
- **Allahu Akbar** (الله أكبر) - Target: 34
- **La ilaha illallah** (لا إله إلا الله) - Unlimited
- **Custom** - For your personal tasbehs

## Installation

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK
- Android Studio / Xcode (for emulator/device)

### Steps

1. **Clone the repository**
```bash
git clone https://github.com/gumahofficial-netizen/flutter-tasbeh-app.git
cd flutter-tasbeh-app
```

2. **Get dependencies**
```bash
flutter pub get
```

3. **Run the app**
```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── tasbeh_model.dart    # Data model
├── providers/
│   └── tasbeh_provider.dart # State management with Provider
├── screens/
│   └── home_screen.dart     # Main screen
├── theme/
│   └── app_theme.dart       # Theme configuration
└── widgets/
    ├── tasbeh_card.dart              # Individual tasbeh card
    ├── add_tasbeh_dialog.dart        # Add new tasbeh dialog
    └── edit_tasbeh_dialog.dart       # Edit tasbeh dialog
```

## Usage

### Basic Operations

1. **Increment Counter**: Tap on any tasbeh card
2. **Decrement Counter**: Long press and select "Decrement" or use the minus button
3. **Add New Tasbeh**: Tap the floating action button or long press any card
4. **Edit Tasbeh**: Long press a card and select "Edit"
5. **Delete Tasbeh**: Long press a card and select "Delete"
6. **Reset Single Counter**: Long press a card and select "Reset"
7. **Reset All Counters**: Tap the refresh button in the app bar

### Features in Detail

#### Adding a Tasbeh
1. Tap the floating action button
2. Enter the tasbeh name (e.g., "Subhanallah")
3. Enter the target count (0 for unlimited)
4. Tap "Add"

#### Setting a Target
- When you set a target count > 0:
  - A progress bar appears below the counter
  - The app shows "X / Target" below the count
  - When reached, you'll see a celebration message

#### Data Persistence
- All counters and their states are automatically saved
- Data persists even after closing the app
- Last modified timestamp is tracked for each tasbeh

## Technologies Used

- **Flutter** - UI Framework
- **Provider** - State Management
- **SharedPreferences** - Data Persistence
- **Material Design 3** - Design System

## Dependencies

```yaml
provider: ^6.0.0
shared_preferences: ^2.2.0
vibration: ^1.8.0
just_audio: ^0.9.36
```

## Customization

### Theme Colors

Edit `lib/theme/app_theme.dart` to customize colors:

```dart
static const Color primaryLight = Color(0xFF1F7A5F);  // Change this
static const Color accentLight = Color(0xFF00D9A3);   // And this
```

### Default Tasbehs

Modify the default tasbehs in `lib/providers/tasbeh_provider.dart`:

```dart
static const List<Map<String, dynamic>> defaultTasbehs = [
  {'name': 'Your Tasbeh', 'target': 33},
  // Add more defaults here
];
```

## Building APK and AAB

### Generate Release APK
```bash
flutter build apk --release
```

### Generate AAB (for Play Store)
```bash
flutter build appbundle --release
```

## Future Enhancements

- 🔊 Sound effects and vibration feedback
- 📱 Widget for home screen quick access
- 🎨 Custom colors for each tasbeh
- 📈 Statistics and history tracking
- 🔔 Notifications and reminders
- 🌐 Multi-language support
- ☁️ Cloud backup and sync
- ⌚ Wear OS support

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

If you encounter any issues or have suggestions, please open an issue on GitHub.

## Acknowledgments

- Flutter team for the amazing framework
- Provider package for state management
- Material Design for UI guidelines

---

**Made with ❤️ for the Muslim community**

May Allah accept from us all! (اللهم تقبل منا)
