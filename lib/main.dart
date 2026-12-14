name: Build Loqman English Academy APK

on:
  workflow_dispatch:
  push:
    branches: [ main ]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-java@v4
        with:
          distribution: 'temurin'
          java-version: '17'
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.24.0'
          channel: 'stable'
      - name: Setup Project & Fix Dependencies
        run: |
          flutter create . --org com.loqman.academy --project-name loqman_english_academy
          flutter pub get
      - name: Build Release APK
        run: flutter build apk --release --no-tree-shake-icons --split-per-abi
      - name: Upload APK
        uses: actions/upload-artifact@v4
        with:
          name: Loqman-English-Academy-APK
          path: build/app/outputs/flutter-apk/app-arm64-v8a-release.apk
