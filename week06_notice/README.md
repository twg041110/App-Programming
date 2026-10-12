# 6주차: 비동기 공지와 프롬프트 비교

- 저장소: https://github.com/twg041110/App-Programming/tree/main/week06_notice
- 제출 커밋: [9a22991](https://github.com/twg041110/App-Programming/commit/9a22991) (`Complete week6 async notice and record evidence`)
- 구현: [lib/main.dart](lib/main.dart)의 `loadNotice()` TODO 세 곳
- 요청 A/B 비교: [PROMPT_COMPARISON.md](PROMPT_COMPARISON.md)
- 도구 계약과 analyze 기록: [TOOL_CONTRACT.md](TOOL_CONTRACT.md)

## 실행 방법

```bat
cd week06_notice
flutter pub get
flutter run -d chrome
```

테스트: `flutter test` (수업 제공 테스트, [test/widget_test.dart](test/widget_test.dart))

## AC 검증표
| AC | 재현 순서 | 실제 관측 | 판정 | 증거 |
|---|---|---|---|---|
| AC1 | 실패 OFF에서 `공지 불러오기` | 바로 `상태: loading`, 진행 표시, 버튼·스위치 비활성, 요청 횟수 0→1 | 통과 | ![AC1](evidence/ac1-loading.png) |
| AC2 | 1초 대기 | `상태: success`, `6주차 실습 자료가 열렸습니다.`, 로딩 사라짐, 버튼 활성 | 통과 | ![AC2](evidence/ac2-success.png) |
| AC3 | 실패 ON으로 요청 | `상태: failure`, `공지를 불러오지 못했습니다.`, `다시 시도`, 로딩 사라짐, 요청 횟수 2 | 통과 | ![AC3](evidence/ac3-failure.png) |
| AC4 | 실패 OFF로 바꾸고 `다시 시도` | `상태: success`, 공지 본문, 이전 오류 문구 사라짐, 요청 횟수 3 | 통과 | ![AC4](evidence/ac4-retry.png) |
| AC5 | 새로 시작(`R`) 후 로딩 중 버튼을 여러 번 클릭 | 로딩 중 버튼 잠김, 요청 횟수 0→1 (한 번만 증가) | 통과 | ![AC5](evidence/ac5-single.png) |

- AC5 캡처는 클릭 후 결과만 보여 준다. 여러 번 누른 것은 직접 한 관측이며, 같은 내용을 수업 제공 테스트(로딩 중 다시 눌러도 요청 횟수 1)로도 확인했다.
- AC1의 이전 결과 제거는 AC2 뒤 다시 요청한 AC3에서, 이전 오류 제거는 AC4에서 확인했다.

## 분석과 테스트
| 명령 | 결과 | 종료 코드 | 로그 |
|---|---|---|---|
| `flutter analyze` | 오류 0건, 경고 0건, info 2건 (`material.dart` 사용 중단 안내) | 1 | [analyze.txt](evidence/analyze.txt), [analyze-exit.txt](evidence/analyze-exit.txt) |
| `flutter test` | 3개 모두 통과 | 0 | [test.txt](evidence/test.txt), [test-exit.txt](evidence/test-exit.txt) |

analyze 종료 코드가 1인 이유는 [TOOL_CONTRACT.md](TOOL_CONTRACT.md)에 적었다. 코드 오류가 아니라 info가 기본 설정에서 실패로 처리되기 때문이다.

![analyze 기록](evidence/analyze-log.png)

## 나의 설명

**await 전후 상태**  
`await fetchNotice()` 전에 요청 횟수를 1 올리고 `setState`로 loading, 이전 공지·오류 비우기를 한다. 1초를 기다리는 동안 화면은 로딩 표시를 그리고 버튼은 잠긴다. await 뒤에는 화면이 아직 있는지(`mounted`) 확인하고, 성공이면 공지를 저장해 success, 실패면 안내 문구를 저장해 failure로 바꾼다.

**오류 처리**  
`catch`에서 예외 원문(`NOTICE_UNAVAILABLE`)은 `debugPrint` 로그로만 남기고, 사용자에게는 `공지를 불러오지 못했습니다.`와 `다시 시도` 버튼을 보여 준다.

**결과 검증의 한계**  
analyze는 코드의 문제만 보고 화면 동작은 확인하지 않는다. 테스트는 정해진 순서만 확인한다. 그래서 Chrome에서 AC별로 직접 눌러 보고 캡처를 남겼다. 실제 네트워크 요청은 없고 1초 지연을 흉내 낸 모의 서비스라서, 느린 네트워크나 실제 서버 오류는 확인하지 못했다.

**Future와 Stream**  
Future는 나중에 값이 한 번 오는 것이고, Stream은 값이 여러 번 이어서 오는 흐름이다. 공지는 요청 한 번에 결과 한 번이므로 Future가 맞다. 공지 여러 개를 목록으로 한 번에 받는 것도 결과가 한 번이라 Future가 될 수 있다.

**동시성과 병렬성**  
동시성은 하나의 흐름이 기다리는 동안 다른 일을 번갈아 처리하는 것이고, 병렬성은 여러 작업이 실제로 동시에 실행되는 것이다. 1초 응답을 기다리는 동안 화면이 반응하는 것은 이벤트 루프의 동시성 덕분이다. 반면 큰 JSON 계산처럼 CPU를 오래 쓰는 일은 기다림이 아니라 계산이라 화면을 멈추게 할 수 있다.

**async와 isolate**  
함수에 `async`를 붙여도 계산이 다른 isolate로 옮겨 가지 않는다. 같은 isolate에서 await 지점마다 나뉘어 실행될 뿐이다. 무거운 계산을 따로 돌리려면 `Isolate.run` 같은 방법을 써야 한다.

## 마무리 질문
1. await 전후 달라진 상태: 전에는 loading과 빈 결과, 후에는 success(공지) 또는 failure(안내).
2. 오류를 잡은 뒤 보여 주는 것: `공지를 불러오지 못했습니다.`와 `다시 시도` 버튼.
3. 고른 답변과 근거: A의 코드. TODO 안만 바꿨다. 실패 문구는 수업 기준으로 직접 고쳤다 ([PROMPT_COMPARISON.md](PROMPT_COMPARISON.md)).
4. 도구가 확인한 것과 못한 것: analyze는 오류 없음(info 2건), 테스트는 3개 통과를 확인했다. 실제 네트워크 환경과 Android 실행은 확인하지 못했다.

## 실패 기록
실패 없음. 적용한 코드는 첫 실행부터 AC1~AC5와 테스트를 통과했다.

## 미검증 항목
- 요청 A·B 응답 코드를 각각 별도 사본에 적용해 실행하지 않았다.
- 교재 9.5·9.6 선택 실험(`stream_controller.dart`, `isolate_native.dart`)은 실행하지 않았다.
