# 5주차: 상태 기능과 작업 컨텍스트

- 저장소: https://github.com/twg041110/App-Programming/tree/main/week05_state_lab
- 코드와 문서 커밋: 933fc80 (`feat: document state and task context`)

## 제출물
| 과제 항목 | 위치 |
|---|---|
| 1. 완료·취소 상태 기능 | [lib/main.dart](lib/main.dart) |
| 2. 상태 계약, 상태 흐름도 | [STATE_CONTEXT_MAP.md](STATE_CONTEXT_MAP.md) |
| 3. 프로젝트 컨텍스트 지도 | [STATE_CONTEXT_MAP.md](STATE_CONTEXT_MAP.md)의 파일·화면·상태·데이터 지도 |
| 4. 작업 컨텍스트 | [CONTEXT_PACKET.md](CONTEXT_PACKET.md) |
| 5. 요청 A/B 비교 | [PROMPT_COMPARISON.md](PROMPT_COMPARISON.md) |
| 6. 화면, analyze, 커밋 | 아래 실행 결과, 커밋 933fc80 |

## 실행 결과
| 초기 | 첫 항목 완료 | 첫 항목 취소 |
|---|---|---|
| ![초기](evidence/ac1-initial.png) | ![완료](evidence/ac2-done.png) | ![취소](evidence/ac2-undone.png) |
| 남은 할 일 2 | 남은 할 일 1, 체크 아이콘, 버튼 `취소` | 남은 할 일 2, 처음 화면으로 돌아옴 |

- `flutter analyze`: 오류 0건, info 2건 (`material.dart` 사용 중단 안내)
- `flutter test`: 1개 통과 (남은 수 2→1→2와 아이콘·버튼 문구 확인)

![analyze와 test 결과](evidence/analyze-test.png)

## 인수 조건
| AC | 내용 | 결과 | 근거 |
|---|---|---|---|
| AC1 | 초기값과 첫 화면이 일치 | 통과 | `ac1-initial.png` |
| AC2 | 입력 한 번에 상태와 화면이 함께 바뀜 | 통과 | `ac2-done.png` |
| AC3 | 역동작으로 값과 화면이 함께 원복 | 통과 | `ac2-undone.png` |
| AC4 | 계산 가능한 표시값을 따로 저장하지 않음 | 통과 | `_remaining`은 `_done`에서 계산하는 getter |
| AC5 | 작업 맥락의 파일·제약·AC가 실제 프로젝트와 일치 | 통과 | `CONTEXT_PACKET.md`, `STATE_CONTEXT_MAP.md` |
| AC6 | 두 요청을 실제 관찰로 비교하고 미확인 항목 구분 | 통과 | `PROMPT_COMPARISON.md` (Gemini 새 대화 2개) |
| AC7 | 기능, 문서, 화면, 분석 결과가 같은 기능을 가리킴 | 통과 | 모두 완료·취소 기능 기준 |

## 제출 설명
- **누가 상태를 소유하는가:** `_TaskPageState`가 완료 여부 `_done`을 가진다. 상태를 쓰는 화면과 버튼 이벤트가 이 클래스 안에 있기 때문이다.
- **AI에게 어떤 자료를 왜 제공했는가:** 요청 B에 시작 코드, 상태 지도, 목표·제약·AC를 붙여 넣었다. 실제 변수명과 금지 범위를 알아야 프로젝트에 맞는 계획이 나오는지 보려고 했다.
- **실행 증거가 어느 AC를 확인하는가:** 초기 화면은 AC1, 완료 화면은 AC2, 취소 화면은 AC3를 확인한다. AC4는 코드의 getter로 확인한다.
- **다음 수정에 무엇을 다시 읽어야 하는가:** `lib/main.dart`의 `_done`·`_remaining`·`_toggleDone`과 `STATE_CONTEXT_MAP.md`의 상태 계약을 먼저 읽는다.
