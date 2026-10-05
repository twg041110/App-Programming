# 상태 계약과 컨텍스트 지도

## 상태 계약

| 값 | 원본/계산 | 초기값 | 변경 이벤트 | 읽는 화면 | 소유자 |
|---|---|---|---|---|---|
| 완료 여부 `_done` | 원본 | 각 항목 false (`[false, false]`) | 카드의 `완료`/`취소` 버튼 → `_toggleDone(index)` | 카드 아이콘, 버튼 문구, 상단 남은 수 | `_TaskPageState` |
| 남은 할 일 수 `_remaining` | 계산 | 2 | 원본 변경에 따라 재계산 | 상단 `남은 할 일: N` | 별도 저장 없음 (`_done`에서 계산하는 getter) |

## 상태 흐름도

```text
사용자 입력 → 이벤트 함수 → 원본 상태 변경 → 계산값 → 화면 표시
완료/취소 버튼 → _toggleDone(index) → setState 안에서 _done[index] 반전 → _remaining 재계산 → 카드 아이콘·버튼 문구, 상단 숫자
```

## 파일·화면·상태·데이터 지도

| 범주 | 이번 기능의 최소 관련 대상 | 변경 시 다시 확인할 것 |
|---|---|---|
| 파일 | `lib/main.dart` | `_done`, `_remaining`, `_toggleDone`, `build()`의 카드 표시가 같은 값을 읽는지 |
| 화면 | `TaskPage` | 상단 남은 수와 두 카드의 아이콘·버튼 문구 |
| 상태 | 완료 여부 | 초기값이 모두 false이고 개수가 `_titles`와 같은지 |
| 데이터 | 할 일 제목(`_titles`)과 완료 여부(`_done`) | 메모리에만 있어서 앱을 완전히 다시 시작하면 초기값으로 돌아간다 (코드 기준, 재시작 실행은 하지 않음) |
| 증거 | `evidence/` 화면 캡처 | `ac1-initial.png`, `ac2-done.png`, `ac2-undone.png`, `analyze-test.png` |

## 변경 영향

- 바꿀 코드: `_toggleDone`에서 값을 true로 고정하지 않고 `!_done[index]`로 뒤집고, 카드의 아이콘과 버튼 문구가 `_done[i]`를 읽게 한다.
- 재검증할 화면: 첫 항목을 완료한 뒤 취소해서 상단 숫자 2→1→2와 아이콘·버튼 문구 왕복을 확인한다 (`ac2-done.png`, `ac2-undone.png`).
