<h1 align="center">Atti Dinesh Kumar · Portfolio</h1>

<p align="center">
  Personal portfolio built with <b>Flutter Web</b>, deployed to GitHub Pages on every push.
</p>

<p align="center">
  <a href="https://dineshkumaratti.github.io/dinesh_portfolio_flutter/"><img src="https://img.shields.io/badge/Live%20site-open-38BDF8?style=for-the-badge" alt="Live site"></a>
  <a href="https://github.com/dineshkumaratti/dinesh_portfolio_flutter/actions/workflows/deploy.yml"><img src="https://img.shields.io/github/actions/workflow/status/dineshkumaratti/dinesh_portfolio_flutter/deploy.yml?style=for-the-badge&label=deploy" alt="Deploy status"></a>
  <img src="https://img.shields.io/badge/Flutter-3.38-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter 3.38">
</p>

<p align="center">
  <img src="doc/desktop.png" width="72%" alt="Portfolio on desktop">
  &nbsp;
  <img src="doc/mobile.png" width="22%" alt="Portfolio on mobile">
</p>

## What's inside

- Hero with photo, resume link and socials
- Impact stats, experience timeline, project cards, skills and AI-tooling sections
- Responsive layout from phone to desktop, dark theme, Poppins type
- All content lives in one file: `lib/data/profile.dart`

## Structure

```
lib/
├── main.dart          # App shell, navigation, section order
├── data/profile.dart  # All content: profile, experience, projects, skills, AI tools
├── sections.dart      # Hero, stats, experience, projects, skills, AI, contact
├── widgets.dart       # Section wrapper, tags, hover cards, responsive grid
└── theme.dart         # Colours, breakpoints, typography
```

## Run and deploy

```bash
flutter pub get
flutter run -d chrome
```

Every push to `main` builds and deploys the site through
[`.github/workflows/deploy.yml`](.github/workflows/deploy.yml).
