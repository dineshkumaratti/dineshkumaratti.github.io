# Atti Dinesh Kumar · Portfolio

Personal portfolio built with **Flutter Web**. Live at **[dineshkumaratti.github.io](https://dineshkumaratti.github.io)**.

Associate Lead Research Engineer. Flutter engineer with 6+ years building IoT, smart devices and connected-home apps for Android and iOS.

## Structure

```
lib/
├── main.dart          # App shell, navigation, section order
├── data/profile.dart  # All content: profile, experience, projects, skills, AI tools
├── sections.dart      # Hero, stats, experience, projects, skills, AI, contact
├── widgets.dart       # Section wrapper, tags, hover cards, responsive grid
└── theme.dart         # Colours, breakpoints, typography
```

To update the content, edit `lib/data/profile.dart` only.

## Run and deploy

```bash
flutter pub get
flutter run -d chrome
flutter build web --release --pwa-strategy=none
```

Deploy by copying `build/web/` into the `dineshkumaratti.github.io` repository, then copying
`web/flutter_service_worker.js` over the empty one Flutter generates, and pushing. That file
clears the cache left by the old site's service worker for returning visitors.
