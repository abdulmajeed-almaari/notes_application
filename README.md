 # 📝 Notes App

A Flutter notes application with local database storage using SQLite (sqflite). Save your ideas, memories, and tasks in one place with search, add, edit, and delete features.

## 📱 Screenshots

| Home Screen | Add Note |
| :---: | :---: |
| ![Home](screenshots/home.png) | ![Add Note](screenshots/add_note.png) |

## ✨ Features

- Add new notes.
- Edit existing notes.
- Delete notes.
- Search for notes.
- Local storage with SQLite database using sqflite.
- Works offline.
- Clean and organized code structure.
- Arabic user interface with RTL support.
- Custom theme with reusable widgets.

## 🛠️ Technologies Used

- Flutter
- Dart
- sqflite
- SQLite Local Database
- path

## 📂 Project Structure

```text
notes_application/
├── lib/
│   ├── Screens/
│   │   ├── database/
│   │   │   └── database.dart
│   │   ├── add_note_screen.dart
│   │   ├── home_screen.dart
│   │   └── note_details_screen.dart
│   ├── theame/
│   │   └── app_theame.dart
│   ├── widgets/
│   │   ├── empty_notes.dart
│   │   ├── home_header.dart
│   │   ├── note_card.dart
│   │   ├── note_text_field.dart
│   │   └── search_field.dart
│   └── main.dart
├── screenshots/
│   ├── home.png
│   └── add_note.png
├── test/
├── pubspec.yaml
├── pubspec.lock
├── analysis_options.yaml
└── README.md
```

## 🚀 Getting Started

Clone the repository:

```bash
git clone https://github.com/abdulmajeed-almaari/notes_application.git
```

Navigate to the project directory:

```bash
cd notes_application
```

Install dependencies:

```bash
flutter pub get
```

Run the application:

```bash
flutter run
```

## 📌 Application Details

This project was developed to practice Flutter application development, local database management with sqflite, CRUD operations, and clean code organization using separated screens, widgets, themes, and database services.

## 👨‍💻 Developer

**Abdulmajeed Al-Maari**

- GitHub: https://github.com/abdulmajeed-almaari
- LinkedIn: https://www.linkedin.com/in/abdulmajeed-al-maari-7135573b9/

---

⭐ If you find this project useful, feel free to star the repository!
