# 구현 현황

확인 시점: 13주차 (12주차 기록에 이어서 갱신)
환경·장치: Windows, Flutter 3.50.1, 안드로이드 에뮬레이터 emulator-5554 (Android 17)
PRD 버전 또는 관련 커밋: `docs/PRD.md` 7. 변경 기록(12주차), 커밋 212fca1

| 요구 ID | 상태 | 관련 코드 | 확인 근거 | 남은 일 |
| --- | --- | --- | --- | --- |
| R1 첫 실행 기준일 | 확인 완료 | `lib/screens/onboarding_screen.dart` | 10주차 AC1 화면 | 없음 |
| R2 첫 실행 한도 | 확인 완료 | `lib/screens/onboarding_screen.dart` | 10주차 AC2 화면 | 없음 |
| R3 재실행 시 첫 실행 생략 | 확인 완료 | `lib/main.dart`, `lib/storage.dart` | 10주차 AC3 화면 | 없음 |
| R4 금액 검증 | 확인 완료 | `lib/budget_calc.dart` `parseAmount` | 10주차 AC4 화면, 위젯 테스트 | 없음 |
| R5 남은 돈·합계 | 확인 완료 | `lib/screens/home_screen.dart`, `lib/budget_calc.dart` | 수입 1,200,000 · 지출 692,000 → 남은 돈 508,000원 ([홈](docs/evidence/week12/home.png)) | 없음 |
| R6 후회 요약 | 확인 완료 | `lib/screens/home_screen.dart`, `lib/screens/history_screen.dart` | 식비 150,000원 후회 → 내역과 홈에 150,000원 · 변동비의 78% ([내역](docs/evidence/week13/2-regret-on.png), [홈](docs/evidence/week13/3-home-after.png)) | 없음 |
| R7 예산 막대 | 확인 완료 | `lib/screens/home_screen.dart`, `lib/screens/common.dart` | 식비 150,000 / 300,000 파랑 절반, 월세 회색과 "고정" ([홈](docs/evidence/week12/home.png)) | 초과(빨강) 화면은 아직 확인하지 않음 |
| R8 기간 이동 | 확인 완료 | `lib/screens/home_screen.dart`, `lib/budget_calc.dart` | 11월에서 `›` 꺼짐, `‹`로 10월 이동과 빈 상태 안내 ([10월](docs/evidence/week12/home-october.png)), 기간 목록 12개 ([목록](docs/evidence/week12/period-list.png)) | 없음 |
| R9 후회 버튼 | 확인 완료 | `lib/screens/history_screen.dart`, `lib/budget_calc.dart` | action-check 스킬로 검사: 켜기 → 합계 150,000원, 끄기 → 원래대로 ([검사 기록](../과제/13주차/README.md)) | 켜짐을 색뿐 아니라 글자로도 구분할지 검토 |
| R10 삭제·수정 | 구현·미검증 | `lib/screens/history_screen.dart`, `lib/screens/entry_form_screen.dart` | 화면으로는 아직 확인하지 않음. 위젯 테스트 "체크리스트 8", "체크리스트 14"가 있음 | 에뮬레이터에서 삭제·수정 확인 |

상태는 미구현, 구현·미검증, 확인 완료, 실패, 미실행으로 구분한다. 확인 완료는 실제로 확인한 조건에만 사용한다.

## 검사 기록

| 명령·행동 | 실제 결과 | 로그·화면 위치 |
| --- | --- | --- |
| `dart format --output=none --set-exit-if-changed .` | **실패**: 15개 파일 중 14개에 형식 차이 | [format-check.png](docs/evidence/week12/format-check.png) |
| `flutter analyze` | No issues found! | [analyze.png](docs/evidence/week12/analyze.png) |
| `flutter test` | 53개 모두 통과 | [test.png](docs/evidence/week12/test.png) |
| `flutter devices` | emulator-5554 (Android 17) 확인 | [devices.png](docs/evidence/week12/devices.png) |
| 에뮬레이터에서 홈·기간 이동 직접 확인 | 위 R5, R7, R8 | `docs/evidence/week12/` |

## 남은 문제와 다음 작업

- 형식 검사 실패: `dart format .`으로 정리한 뒤 다시 검사한다.
- R10 삭제·수정을 에뮬레이터에서 확인한다.
- 앱을 껐다 켜도 후회 표시가 남는지 확인한다.
- 예산 초과(빨강) 화면을 한 번 확인한다.
