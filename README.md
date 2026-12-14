# English Academy — Android starter

This is an initial Flutter UI prototype for the English Academy project.

## Build an APK using GitHub Actions (phone only is OK)

1. Create a GitHub repository named `English-Academy`.
2. Upload the **contents** of this project folder to the repository root, keeping the folders exactly as shown:
   - `.github/workflows/build-apk.yml`
   - `flutter_app/pubspec.yaml`
   - `flutter_app/lib/main.dart`
3. Commit the uploaded files to the `main` branch.
4. Open the repository's **Actions** tab and choose **Build Android APK**. If it did not start automatically after the commit, press **Run workflow**.
5. When the run finishes successfully, open it and download the `english-academy-apk` artifact. Extract the downloaded artifact ZIP to get `app-release.apk`.

## Current limitations

This is only a starter UI prototype. It does not yet contain the full 98-day lesson content, persistent progress, working unit-test lock logic, AI chat, speech recognition, or live voice. Those features require further implementation. Live AI also requires a separately deployed backend. Never put an OpenAI API key in the Android app or a public GitHub repository.
