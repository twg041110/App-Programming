# 완료·취소 기능 작업 컨텍스트

## 목표와 현재 상태

- 목표: 두 할 일의 완료·취소가 카드와 남은 수에 함께 반영된다.
- 현재 상태: `lib/main.dart`에 원본 상태 `_done`, 계산 getter `_remaining`, `setState`로 값을 뒤집는 `_toggleDone`, 완료 여부에 따른 아이콘·버튼 문구 분기가 구현되어 있다.
- 상태 소유자와 이유: `_TaskPageState`. 이 상태를 읽는 화면이 `TaskPage` 하나뿐이고, 값을 바꾸는 버튼 이벤트도 같은 클래스 안에 있어 가장 가까운 곳에 두었다.

## 이번 작업에 필요한 자료

| 자료 | 이번 작업에 필요한 이유 | 확인한 사실 |
|---|---|---|
| `lib/main.dart` | 실제 화면·상태·TODO를 확인 | 할 일 제목 `_titles` 두 개와 `TODO(AC1)`~`TODO(AC3)` 세 곳이 있었고, 구현 후 `_done`·`_remaining`·`_toggleDone`이 연결되었다. |
| `STATE_CONTEXT_MAP.md` | 원본 상태와 영향 범위를 확인 | 완료 여부는 원본, 남은 수는 계산값이며 별도로 저장하지 않는다. |
| [Flutter `State.setState` 문서](https://api.flutter.dev/flutter/widgets/State/setState.html) | 갱신 알림의 API 계약을 확인 | 내부 상태가 바뀌었음을 프레임워크에 알려 다시 그리게 하며, 상태 변경은 전달한 콜백 안에서 동기적으로 해야 한다. |

관련 없는 파일을 제외한 이유: 기능이 `lib/main.dart` 한 파일 안에서 끝나고, `pubspec.yaml`과 플랫폼 폴더(`android` 등)는 바꾸지 않기 때문이다.  
새 오류가 다른 파일을 가리킬 때 범위를 넓히는 기준: `flutter analyze`나 실행 오류가 `test/`나 `pubspec.yaml` 같은 다른 파일을 가리킬 때만 그 파일을 추가로 읽는다.

## 변경 계약과 인수 조건

- 수정 범위: `TODO(AC1)` ~ `TODO(AC3)`과 직접 관련된 표시 코드
- 금지 범위: 새 패키지, 서버, 로그인, 영구 저장, 새 화면
- AC1: 시작 화면에 할 일 두 개와 남은 수 2
- AC2: 첫 항목 완료·취소 시 카드 표시가 왕복
- AC3: 같은 동작에서 남은 수가 2→1→2
- 검사 명령: `flutter analyze`, `flutter test`
- 증거: `evidence/ac1-initial.png`, `ac2-done.png`, `ac2-undone.png`, `analyze-test.png`

## 실패와 갱신

| 관찰 시점 | 실제 값·화면 | 기대값 | 첫 오류·관련 코드 | 다음 행동 |
|---|---|---|---|---|
| 구현 후 `flutter analyze` | 오류 0건, info 2건 (`material.dart` 사용 중단 안내) | 오류 0건 | 오류 없음. info는 `lib/main.dart`, `test/widget_test.dart` 1행의 import | `material_ui`로 바꾸는 것은 새 패키지라 이번 범위에서 제외 |
| 에뮬레이터 실행 | 남은 수 2→1→2, 아이콘·버튼 문구 왕복 | 같음 | 없음 | 증거 캡처 저장 |
| 요청 비교 실험 | 요청 B를 처음에 A와 다른 도구(ChatGPT)에 보냄 | A와 같은 도구 | 도구 불일치 | Gemini 새 대화에서 B를 다시 요청 |

## 다음 작업을 위한 인계

- 완료한 AC: AC1, AC2, AC3 (화면 캡처와 위젯 테스트로 확인)
- 아직 미확인 또는 실패한 AC: 없음. 앱을 완전히 다시 시작했을 때 초기값으로 돌아가는지는 직접 실행하지 않았다.
- 선택한 상태 소유자와 근거: `_TaskPageState`, 상태를 쓰는 화면과 이벤트가 한 클래스 안에 있음
- 증거 파일과 분석 결과 위치: `evidence/`, `README.md`
- 다음 한 행동: 할 일을 추가하는 기능을 만든다면 `_titles`와 `_done`의 개수가 어긋나지 않도록 제목과 완료 여부를 한 객체로 묶는 방법을 검토한다.
