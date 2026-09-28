# 4주차: 위젯을 조합한 모바일 화면

- 저장소: https://github.com/twg041110/App-Programming/tree/main/week04_widget_lab
- 화면 코드: [lib/main.dart](lib/main.dart)
- 결정 근거표: [EVIDENCE_TABLE.md](EVIDENCE_TABLE.md)
- 코드 커밋: 895068e (`feat: compose profile screen with basic widgets`)

## 화면 구조
```
Scaffold
├─ AppBar: Week 04 · Profile
└─ body: ListView
   ├─ Row: CircleAvatar + Column(이름, Row(Icon + 전공))
   ├─ Card × 3: 관심 분야, 이번 주 목표, 연락 방법
   └─ ElevatedButton → SnackBar
```

## 위젯 선택표
| 만들 기능 | 위젯 범주 | 선택한 위젯 | 선택 이유 | 코드 위치 |
|---|---|---|---|---|
| 화면의 큰 틀과 제목 | 기본 구조 | `Scaffold`, `AppBar` | 제목 영역과 본문을 나누는 기본 틀 | `ProfilePage.build` |
| 프로필 사진·이름·전공 | 보여 주기 | `CircleAvatar`, `Text`, `Icon` | 글과 의미 기호를 함께 보여 줌 | AC1 주석 아래 `Row` |
| 사진 옆에 이름과 전공 배치 | 배치 | `Row`, `Column`, `Expanded`, `SizedBox` | 사진과 글은 가로로, 이름과 전공은 세로로 | AC1 주석 아래 `Row` |
| 정보 카드 세 개 | 배치·스크롤 | `ListView`, `Card`, `ListTile` | 세로로 이어 보고, 화면이 작으면 스크롤 | `body: ListView`, `InfoCard` |
| 확인 버튼과 결과 알림 | 동작·피드백 | `ElevatedButton`, `SnackBar` | 명확한 버튼과 짧은 결과 알림 | AC3 주석 아래 `ElevatedButton` |

## 실행 결과
| ID | 실행 | 기대 결과 | 결과 | 증거 |
|---|---|---|---|---|
| AC1 | 앱 실행 | 아바타·이름·전공 표시 | 통과 | ![AC1](evidence/ac1-header.png) |
| AC2 | 첫 화면 확인 | 정보 카드 세 개가 순서대로 표시 | 통과 | ![AC2](evidence/ac2-cards.png) |
| AC3 | `프로필 확인` 누르기 | `프로필을 확인했습니다` SnackBar 표시 | 통과 | ![AC3](evidence/ac3-feedback.png) |

- AC1과 AC2는 같은 첫 화면이다. 에뮬레이터 화면에서는 스크롤하지 않아도 카드 세 개가 모두 보였다.

## 분석과 테스트
- `flutter analyze`: 오류 0건, 경고 0건, info 2건 (`material.dart` 사용 중단 안내)
- `flutter test`: 1개 통과

![analyze와 test 결과](evidence/analyze-test.png)

## 제출 전 검증
- [x] `Scaffold`와 `AppBar`로 화면의 큰 틀을 만들었다.
- [x] `Text`, `Icon` 두 가지를 사용했다.
- [x] `Row`, `Column`, `ListView` 세 가지로 내용을 배치했다.
- [x] 버튼을 누르면 화면에서 결과를 확인할 수 있다. (AC3)
- [x] 위젯 선택표의 각 행이 실제 코드와 연결된다. (코드 위치 열)
- [x] 공식 문서 위치와 직접 확인한 내용을 구분했다. (근거표의 열을 나눔)
- [x] `flutter analyze` 경고와 오류가 없다. (info 2건만 있음)
- [x] 비밀번호, 토큰, 개인 식별 정보가 없다. 이름과 연락처는 예시 값이다.
