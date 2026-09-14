# 2주차: 첫 Flutter 실행

- 저장소: https://github.com/twg041110/App-Programming

## 개발환경 체크리스트
- [x] `git --version` 실행: 2.55.0
- [x] `flutter --version` 실행: Flutter 3.50.1, Dart 3.14.0
- [x] `flutter doctor -v`: 처음에는 cmdline-tools 누락과 라이선스 상태 경고, 설치 후 문제 없음
- [x] `flutter devices`: emulator-5554 (Android 17) 확인

명령 결과: [버전·기기 확인과 첫 진단](../week01/doctor-before.png), [수정 후 진단](../week01/doctor-after.png)

## 첫 앱 실행
- 프로젝트 이름: `week02_first_app`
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

## 제출 전 검증
- [x] 캡처에 명령과 결과가 함께 보인다. (doctor 캡처, 실행 화면 캡처)
- [x] 오류 원문을 중간에서 자르지 않았다. (수정 전 doctor 캡처)
- [x] 앱 화면과 commit이 같은 코드에서 나온 결과다. (제목 "안녕하세요")
- [x] 저장소 링크에 교수자가 접근할 수 있다. (공개 저장소)
- [x] 비밀번호, 토큰이 포함되지 않았다. 캡처에는 Windows 사용자 폴더 경로만 보인다.
