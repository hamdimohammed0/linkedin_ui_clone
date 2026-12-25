# LinkedIn UI Clone

A Flutter application that recreates the user interface and navigation experience of LinkedIn.

## 📱 Project Overview

This project aims to replicate the main UI components of the LinkedIn mobile application using Flutter, with a focus on reusable widgets, responsive layouts, and clean code organization.

## ✨ Implemented Features

### Navigation
- Implemented five main navigation tabs: Home, Jobs, Network, Notifications, and More.
- Used `PageView` and `PageController` for programmatic page navigation.
- Disabled horizontal swiping between pages.
- Implemented a dynamic AppBar based on the selected tab.
- Used Material 3 `NavigationBar`.

### Scroll-Based Navigation Visibility
- Automatically hides the AppBar and NavigationBar when scrolling down.
- Shows them when scrolling up.
- Keeps them hidden when scrolling stops after downward scrolling.
- Restores their visibility when switching between tabs.
- Implemented using `NotificationListener<UserScrollNotification>`.

### Home Feed
- Implemented a LinkedIn-style posts feed.
- Created reusable widgets:
  - `PostCard`
  - `PostHeader`
  - `PostContent`
  - `PostActions`
- Created a `PostModel` to represent post data.
- Used mock data to display posts.
- Added local assets for profile pictures and post images.
- Displayed post engagement counts (Likes, Comments, and Reposts).
- Used `ListView.separated` to display posts.
- Added a light gray background with white post cards.

## 🛠️ Technologies & Packages

- Flutter
- Dart
- Material 3
- StatefulWidget
- PageView & PageController
- NotificationListener
- Local Assets

## 📂 Project Structure

The project follows a Feature-First folder structure.

```text
lib/
├── core/
│   ├── constants/
│   ├── theme/
│   ├── utils/
│   └── widgets/
│       └── scroll_visibility_listener.dart
│
├── features/
│   ├── main/
│   │   └── presentation/
│   │       ├── screens/
│   │       └── widgets/
│   │
│   ├── home/
│   │   ├── data/
│   │   │   ├── mock/
│   │   │   └── models/
│   │   └── presentation/
│   │       ├── screens/
│   │       └── widgets/
│   │
│   ├── jobs/
│   ├── network/
│   ├── notification/
│   └── more/
│
└── main.dart
```

## 🚀 Getting Started

1. Clone the repository:

```bash
git clone <repository-url>
```

2. Navigate to the project directory:

```bash
cd linkedin_ui_clone
```

3. Install dependencies:

```bash
flutter pub get
```

4. Run the application:

```bash
flutter run
```

## 📝 Project Status

The main navigation structure and Home Feed UI have been implemented.

Other sections are currently being developed.

---

Developed using Flutter & Dart.