# Habit Tracker

A beautiful and intuitive Flutter application designed to help users build and maintain healthy habits through consistent tracking and progress visualization.

## 📱 Features

### 🏠 Home Screen
- **Welcome Animation**: Engaging Lottie animation to greet users
- **Last Sync Display**: Shows the date and time of the last habit activity
- **Quick Access**: Direct navigation to log daily habits
- **First-Time Users**: Encouraging message to start building habits

### 📊 Habit List (Dashboard)
- **Habit Overview**: View all your active habits in a clean list
- **Progress Tracking**: Visual indicators for each habit's status
- **Easy Navigation**: Tap any habit to log attendance
- **Add New Habits**: Quick access to create new habits
- **Empty State**: Helpful guidance when no habits exist yet

### ➕ Add New Habit
- **Habit Selection**: Choose from 10 predefined habit categories:
  - 🏃 Exercise
  - 📚 Reading
  - 🧘 Meditation
  - ✍️ Journaling
  - 💧 Hydration
  - 😴 Sleep
  - 🥗 Healthy Eating
  - 🎓 Learning
  - 🚶 Walking
  - 🤸 Stretching
- **Date Range**: Set start and end dates for habit tracking
- **Smart Defaults**: End date automatically sets to 21 days after start date

### ✅ Habit Attendance
- **Daily Logging**: Mark habits as completed for each day
- **Visual Calendar**: See your progress over time
- **Streak Tracking**: Maintain consistency with clear progress indicators
- **Future Planning**: View upcoming habit days

## 🎨 Design & UI

### Color Scheme
- **Primary**: Soft pastel purple (`#9F83D8`)
- **Background**: Light purple gradient (`#F4EEFB` to `#EDE0F8`)
- **Accent**: Purple tones throughout the interface
- **Typography**: Poppins font family for modern, clean text

### User Experience
- **Material Design 3**: Modern Android design system
- **Smooth Animations**: Lottie animations for enhanced engagement
- **Intuitive Navigation**: Simple bottom navigation and app bar
- **Responsive Layout**: Optimized for various screen sizes
- **Dark Mode Ready**: Color scheme supports future dark mode implementation

## 🛠️ Technical Stack

### Framework & Language
- **Flutter**: Cross-platform mobile development
- **Dart**: Programming language

### State Management
- **Bloc Pattern**: Business logic component architecture
- **Flutter Bloc**: State management library

### Navigation
- **Go Router**: Declarative routing for Flutter

### Database
- **ObjectBox**: High-performance NoSQL database
- **Local Storage**: Persistent data storage on device

### Dependencies
- `flutter_bloc`: State management
- `get_it`: Dependency injection
- `go_router`: Navigation
- `lottie`: Vector animations
- `objectbox`: Database
- `shared_preferences`: Simple data persistence

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (^3.11.0)
- Dart SDK (^3.11.0)
- Android Studio / VS Code with Flutter extensions

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/your-username/habit-tracker.git
   cd habit-tracker
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate ObjectBox code**
   ```bash
   flutter pub run build_runner build
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

### Build for Production

**Android APK:**
```bash
flutter build apk --release
```

**iOS (on macOS):**
```bash
flutter build ios --release
```

## 📁 Project Structure

```
lib/
├── app.dart                    # Main app widget
├── main.dart                   # App entry point
├── core/                       # Core functionality
│   ├── constants/              # App constants and strings
│   ├── data/                   # Data layer (repositories, models)
│   ├── di/                     # Dependency injection setup
│   ├── router/                 # App routing configuration
│   └── theme/                  # App theming and colors
├── features/                   # Feature-based architecture
│   ├── add_habit/              # Add new habit feature
│   ├── dashboard/              # Habit list dashboard
│   ├── habit_attendance/       # Habit logging feature
│   ├── home/                   # Home screen
│   └── splash/                 # Splash screen
└── objectbox.g.dart           # Generated ObjectBox database code
```

## 🔧 Configuration

### Splash Screen
The app uses `flutter_native_splash` for a native splash screen experience. Configuration is in `pubspec.yaml`:

```yaml
flutter_native_splash:
  color: "#121212"
  android_12:
    color: "#121212"
    icon_background_color: "#121212"
```

### Fonts
Custom Poppins font family is included in `assets/fonts/` and configured in `pubspec.yaml`.

## 📱 Supported Platforms

- **Android**: API 21+ (Android 5.0+)
- **iOS**: iOS 11.0+
- **Web**: Modern web browsers
- **Desktop**: Windows, macOS, Linux

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **Flutter**: For the amazing cross-platform framework
- **ObjectBox**: For the high-performance database solution
- **Lottie**: For beautiful animations
- **Material Design**: For the design system inspiration

---

**Made with ❤️ using Flutter**