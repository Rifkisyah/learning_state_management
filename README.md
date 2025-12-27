# Learning State Management in Flutter

A Flutter project to learn and explore various state management techniques. This project contains examples of different state management solutions in Flutter.

## About The Project

This repository serves as a personal learning journal for understanding and implementing various state management patterns in Flutter. It's designed to be a simple and easy-to-understand resource for anyone looking to get started with state management in Flutter.

### State Management Solutions Explored

This repository aims to cover the following state management patterns:

- [x] BLoC / Cubit
- [ ] Provider
- [ ] Riverpod
- [ ] GetX
- [ ] MobX

## Getting Started

To get a local copy up and running, follow these simple steps.

### Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install)
- A code editor like [Android Studio](https://developer.android.com/studio) or [VS Code](https://code.visualstudio.com/) with the Flutter plugin.

### Installation

1. Clone the repo
   ```sh
   git clone https://github.com/[your-github-username]/learning_state_management.git
   ```
2. Navigate to the project directory
   ```sh
   cd learning_state_management
   ```
3. Install packages
   ```sh
   flutter pub get
   ```

## Project Structure

The project is organized by state management type. Each state management solution has its own directory under the `lib` folder, containing all related screens, logic, and components.

```
lib/
├── bloc/
│   ├── counter/
│   │   ├── counter_cubit.dart
│   │   ├── counter_page.dart
│   │   └── counter_view.dart
│   └── note/
│       ├── note_cubit.dart
│       ├── note_list_state.dart
│       ├── note_page.dart
│       └── note_view.dart
├── provider/
│   └── (examples will be here)
├── riverpod/
│   └── (examples will be here)
└── main.dart
```

## How to Run an Example

To run a specific state management example, you need to modify the `home` property of the `MaterialApp` widget in `lib/main.dart`.

For example, to run the BLoC Note example, set the `home` to `NotePage()`:

```dart
// lib/main.dart

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NotePage(), // <-- Change this to the desired example page
    );
  }
}
```

## Contributing

Contributions are what make the open source community such an amazing place to learn, inspire, and create. Any contributions you make are **greatly appreciated**.

If you have a suggestion that would make this better, please fork the repo and create a pull request. You can also simply open an issue with the tag "enhancement".
Don't forget to give the project a star! Thanks again!

1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

Distributed under the MIT License. See `LICENSE` for more information.

## Useful Resources

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)
- [Flutter documentation](https://docs.flutter.dev/)
