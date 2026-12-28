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

### Jobs
- Implemented a LinkedIn-style Jobs screen.
- Created a `JobModel` to represent job data.
- Used mock data to display job listings.
- Created reusable widgets:
  - `JobCard`
  - `JobList`
  - `JobOptions`
  - `JobSectionHeader`
- Displayed job details including title, company, location, salary, and applicant information when available.
- Added company logos using local assets.
- Implemented job dismissal using the dismiss button.
- Used `ListView` to display a scrollable list of jobs.
- Added an Easy Apply indicator when applicable.

## 📸 Screenshots

### Home
![Home Screen](screenshots/home.png)

### Jobs
![Jobs Screen](screenshots/jobs.png)

## 🛠️ Technologies & Packages

- Flutter
- Dart
- Material 3
- StatefulWidget
- PageView & PageController
- NotificationListener
- ListView & ListView.separated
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
│   │   │   └── model/
│   │   └── presentation/
│   │       ├── screens/
│   │       └── widgets/
│   │
│   ├── jobs/
│   │   ├── data/
│   │   │   ├── mock/
│   │   │   └── model/
│   │   └── presentation/
│   │       ├── screens/
│   │       └── widgets/
│   │
│   ├── network/
│   ├── notification/
│   └── more/
│
└── main.dart
```

## 🚀 Getting Started

1. Clone the repository:

```bash
git clone https://github.com/hamdimohammed0/linkedin_ui_clone.git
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

- Main navigation structure: Completed.
- Scroll-based navigation visibility: Completed.
- Home Feed UI: Completed.
- Jobs UI: Completed.
- Network, Notifications, and More: Pending implementation.

---

Developed using Flutter & Dart.
