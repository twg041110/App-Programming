# 결정 근거표

| 만들 기능 | 선택한 위젯 | 공식 문서 위치 | 공식 문서에서 확인한 내용 | 현재 화면에 적용한 이유 | 직접 확인한 결과 |
|---|---|---|---|---|---|
| 머리말과 카드 세 개를 세로로 이어 보기 | `ListView` | [ListView class](https://api.flutter.dev/flutter/widgets/ListView-class.html) | 위젯을 한 방향으로 늘어놓는 스크롤 목록이며, 기본 생성자는 자식 수가 적을 때 알맞다. | 항목이 머리말·카드 3개·버튼 정도로 적고, 화면이 작으면 스크롤이 필요하다. | AC2: 카드 세 개가 순서대로 보임 |
| 관심 분야·목표·연락 방법을 묶어 보여 주기 | `Card` | [Card class](https://api.flutter.dev/flutter/material/Card-class.html) | 모서리가 둥글고 그림자가 있는 패널로, 연락처처럼 관련된 정보를 한 묶음으로 보여 줄 때 쓴다. | 각 정보를 따로 구분해 한눈에 읽게 하려고 카드 하나에 정보 하나를 넣었다. | AC2: 카드마다 아이콘·제목·내용 표시 |
| 버튼을 누른 결과를 짧게 알리기 | `SnackBar` | [SnackBar class](https://api.flutter.dev/flutter/material/SnackBar-class.html) | 화면 아래에 잠깐 나타나는 가벼운 메시지이고, `ScaffoldMessenger.of(context).showSnackBar()`로 띄운다. | 확인 결과는 짧은 한 문장이라 화면을 막는 대화상자보다 알맞다. | AC3: `프로필을 확인했습니다` 표시 |

- 공식 문서 내용은 Flutter API 문서를 바탕으로 요약했다.
- "직접 확인한 결과"는 에뮬레이터 실행 화면(`evidence/`)에서 확인한 내용이다.
