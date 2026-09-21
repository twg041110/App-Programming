# 3주차: StudyGoal 추가·완료 전환

- 요구사항과 수용조건: [FEATURE_CONTEXT.md](FEATURE_CONTEXT.md)
- 코드 커밋: 20786ec

## 사용자 목표와 스토리
- 기능 이름: StudyGoal 추가·완료 전환
- 대상 사용자: 앱프로그래밍을 배우는 학생
- 해결하려는 문제: 오늘 공부할 목표와 끝낸 항목을 한눈에 확인하기 어렵다.
- 사용자 스토리: 학생으로서 나는 오늘의 학습 목표를 등록하고 완료 표시하기를 원한다. 그래서 남은 학습 항목을 바로 확인할 수 있다.

## 기능 범위와 제약
| 항목 | 내용 |
|---|---|
| 포함 범위 | 목표 추가, 공백 입력 차단, 완료·미완료 전환 |
| 제외 범위 | 로그인, 서버 저장, 알림, 재시작 후 복원 |
| 입력 | 1~20자의 목표 문구, 추가 버튼, 체크박스 |
| 출력 | 목표 목록, 완료·미완료 상태 (메모리에만 보관) |
| 예외 | 빈 값·공백은 추가하지 않음, 20자까지 입력 |
| UI 제약 | 입력창 아래 오류 문구, 체크박스와 글자로 상태 구분, 접근성: 완료 여부를 색만이 아니라 `완료`·`미완료` 글자로도 표시 |

## 구현과 Git 기록
- 구현: `lib/main.dart` (`_addGoal` 공백 차단, `_toggleGoal` 완료 전환, 20자 입력 제한), `test/widget_test.dart`
- 저장소: https://github.com/twg041110/App-Programming/tree/main/week03_goal_lab
- 기능 커밋: 20786ec
- 커밋 메시지: `feat: implement StudyGoal acceptance criteria`

## 확인 결과
- flutter analyze: 오류 0건, info 2건
- flutter test: 1개 통과

| AC1 정상 입력 | AC2 공백 입력 | AC3 완료 전환 |
|---|---|---|
| ![AC1](evidence/ac1-valid.png) | ![AC2](evidence/ac2-empty.png) | ![AC3](evidence/ac3-complete.png) |

### 수정 전 시작 코드
체크박스를 눌러도 `미완료` 그대로인 상태 (`_toggleGoal` 미구현)

![수정 전](evidence/baseline.png)

## 제출 전 검증
- [x] 명세와 실행 화면이 같은 기능을 가리킨다.
- [x] 제외 범위의 기능을 과도하게 구현하지 않았다.
- [x] 수용조건 세 개에 각각 증거가 연결되어 있다.
- [x] 빈 값 또는 오류 조건이 실제 화면에서 확인된다. (AC2)
- [x] commit에서 변경 파일과 변경 이유를 확인할 수 있다.
- [x] 비밀번호, 토큰, 개인 식별 정보가 포함되지 않았다.
