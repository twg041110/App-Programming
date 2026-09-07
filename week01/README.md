# 1주차: Flutter 개발환경 구성

## 환경
- Windows 11 25H2
- Git 2.55.0 / Flutter 3.50.1 / Dart 3.14.0
- Android SDK 36.0.0
- IDE: VS Code, Android Studio

## 설치 순서
1. VS Code
2. Git
3. Android Studio
4. Flutter SDK

## 오류
- cmdline-tools component is missing
- Android license status unknown
- Android sdkmanager not found

## 해결
1. Android Studio SDK Tools에서 Android SDK Command-line Tools (latest) 설치
2. `flutter doctor --android-licenses` 실행

## 결과
- `flutter doctor -v`: No issues found!

### 수정 전
![수정 전 flutter doctor](doctor-before.png)

### 수정 후
![수정 후 flutter doctor](doctor-after.png)
