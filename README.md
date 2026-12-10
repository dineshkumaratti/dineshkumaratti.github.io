# Atti Dinesh Kumar · Portfolio

Personal portfolio built with **Flutter Web**. Live at **[dineshkumaratti.github.io/dinesh_portfolio_flutter](https://dineshkumaratti.github.io/dinesh_portfolio_flutter/)**.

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
```

Every push to `main` builds and deploys the site to GitHub Pages through
`.github/workflows/deploy.yml`.
