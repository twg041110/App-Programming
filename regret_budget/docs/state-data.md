# 상태·데이터 정리 (11주차)

## 누가 데이터를 가지는가

- 앱의 모든 데이터는 `AppData` 하나에 모여 있고, 맨 위 위젯 `_RegretBudgetAppState`(`lib/main.dart`)가 가진다.
- 첫 실행·설정·기록 추가 화면은 이 데이터를 받아 보여 주고, 바꿀 때는 받은 함수(`onChanged`, `onDone`)로 새 `AppData`를 돌려준다.
- 여러 화면(홈·내역·설정)이 같은 기록과 카테고리를 써야 해서, 가장 가까운 공통 부모인 앱 맨 위에 두었다. 5주차에 배운 "상태 소유자" 기준이다.

## 흐름

```text
사용자 입력 → 화면의 함수 → 새 AppData → _update(data) → setState(화면 다시 그림) + saveAppData(기기에 저장)
앱 시작 → loadAppData() → AppData → baseDay가 없으면 첫 실행 화면, 있으면 탭 화면
```

## 데이터와 항상 지켜야 할 규칙

| 데이터 | 자료형 | 규칙 | 어디서 확인 |
| --- | --- | --- | --- |
| `baseDay` 기준일 | `int?` | 1~28일. `null`이면 첫 실행 전 | 첫 실행 화면, 설정 |
| `Category` 카테고리 | id, 이름, 고정비 여부, 월별 한도 | 기본 9개는 이름 수정·삭제 불가. 직접 추가한 것은 id가 `custom_`으로 시작 | `budget_calc.dart` `canRename` |
| 카테고리 이름 | `String` | 앞뒤 공백 제거 후 1~10자, 이미 있는 이름과 같으면 안 됨 | `validateCategoryName` |
| `Entry` 기록 | 종류, 금액, 날짜, 카테고리, 내용, 후회 | 금액 1원~1억 원 정수. 지출은 카테고리 필수, 수입은 카테고리 없음 | `parseAmount`, 기록 추가 화면 |
| 남은 돈·합계 | 계산값 | 저장하지 않고 기록에서 계산한다 | `budget_calc.dart` |

- 저장: `AppData` 전체를 JSON 문자열 하나로 바꿔 `shared_preferences`의 키 `app_data`에 넣는다 (`lib/storage.dart`).
- 계산값(남은 돈, 카테고리별 합계, 후회 합계)은 따로 저장하지 않는다. 원본 기록만 저장해야 두 값이 어긋나지 않는다.
