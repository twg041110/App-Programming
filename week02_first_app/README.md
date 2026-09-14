# 2주차: 첫 Flutter 실행

- 실행 명령: `flutter run -d emulator-5554`
- 실행 대상: sdk gphone64 x86 64 (emulator-5554, Android 17)
- 코드 커밋: 5a95aaa
- 환경 진단: [flutter doctor 결과](../week01/doctor-after.png)

![실행 화면](screenshots/run.png)

## 학습기록
| 항목 | 내용 |
|---|---|
| 목표 | Android 에뮬레이터에서 문구를 바꾼 Flutter 앱 실행 |
| 관찰 | doctor에서 cmdline-tools 누락 경고 확인 |
| 원인 | Android SDK Command-line Tools 미설치 |
| 행동 | 도구 설치 후 flutter doctor -v 재실행 |
| 결과 | No issues found, 앱 제목 "안녕하세요" 표시 |
| 다음 | StatelessWidget과 StatefulWidget의 차이 확인 |
