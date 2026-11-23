# 12주차: 규칙·자동화와 개인 앱 개발

- 앱 프로젝트: [regret_budget](../regret_budget)
- 구현 현황: [regret_budget/IMPLEMENTATION.md](../regret_budget/IMPLEMENTATION.md)
- PRD 변경 기록: [regret_budget/docs/PRD.md](../regret_budget/docs/PRD.md)의 7. 변경 기록
- 중간발표 장표와 대본: [regret_budget/docs/midterm](../regret_budget/docs/midterm)
- 제출 커밋: [212fca1](https://github.com/twg041110/App-Programming/commit/212fca1)

## 1. 중간발표 의견과 PRD 반영

- 발표: 장표 1쪽에 내역·홈·입력 화면 3개를 놓고 주제, 문제, 핵심 가치, 15주차 목표를 설명했다. 9주차 주제 발표에서 글씨가 작다는 피드백을 들었지만, 이번 장표에서도 글씨를 키우지는 못했다.
- 받은 의견: 교수님이 후회 기능이 참신하다, 잘 만들어 달라, 직접 써 보고 싶다고 하셨다.
- PRD 반영: 핵심 가치를 "한도를 넘기 전에 미리 알아챈다"에서 "아까웠던 지출을 직접 표시해서, 어디서 돈이 새는지 알아챈다"로 바꿨다. 월말 예측은 정확도가 낮을 수 있어 빼고, 중간발표에서 참신하다는 의견을 받은 후회 표시를 중심에 뒀다. 새 요구 R5~R10을 PRD에 더했다.

## 2. 구현한 사용자 행동

PRD R5~R8: 홈 화면에서 이번 기간 남은 돈, 수입·지출 합계, 후회 요약, 카테고리별 예산 막대를 보고, `‹ ›`와 기간 목록으로 지난 기간을 본다.

| 확인 | 화면 |
| --- | --- |
| 남은 돈 508,000원, 예산 막대 | ![홈](../regret_budget/docs/evidence/week12/home.png) |
| `‹`로 10월 이동, 빈 상태 안내 | ![10월](../regret_budget/docs/evidence/week12/home-october.png) |
| 기간 목록 | ![기간 목록](../regret_budget/docs/evidence/week12/period-list.png) |

## 3. 프로젝트 정책과 스킬

- 사용한 도구: 수업에서 Antigravity를 설치해 써 봤지만 무료 버전 사용 한도 때문에 Claude Code로 바꿨다. 정책 파일과 스킬의 역할은 같다.
- 정책 파일: [regret_budget/CLAUDE.md](../regret_budget/CLAUDE.md) (수업의 `GEMINI.md`·`AGENTS.md`에 해당). 작업 규칙(단계마다 계획과 확인 방법을 먼저 말하기, 요청한 것만 만들기, 계산은 테스트부터, 완료와 확인됨 구분), 앱 범위, 계산 규칙, 화면 설계, 완료 기준을 담았다.
- 스킬: [regret_budget/.claude/skills/finish-step/SKILL.md](../regret_budget/.claude/skills/finish-step/SKILL.md). 단계가 끝나면 확인(`flutter test`, `flutter analyze`) → 커밋 → 작업 기록 → 보고하고 멈추는 순서다.
- 적용 결과: 홈 화면(6단계)을 만들 때 정책 파일의 홈 설계(6-3)와 완료 기준(9장)을 기준으로 삼았고, 계산 함수는 테스트를 먼저 썼다. 마무리에 스킬 순서대로 테스트·분석 결과를 확인했다.
- 정책과 실제가 어긋난 점: 수업 안내의 형식 검사(`dart format`)는 정책 파일과 스킬에 없어서, 직접 실행해 보니 14개 파일이 실패했다. 다음 작업에서 정리한다.

## 4. 구현 현황 문서

[IMPLEMENTATION.md](../regret_budget/IMPLEMENTATION.md)에 요구사항 ID·상태·확인 근거·남은 일·다음 작업과 검사 기록을 적었다. 실행하지 못한 확인은 미검증·미구현으로 구분했다.

## 5. 15주차 시연을 위한 다음 작업

중간발표에서 정한 목표(지출 기록 → 홈 숫자 변화, 내역에서 후회 → 후회 합계 변화)와 비교하면, 홈까지 동작하고 후회 버튼은 아직 없다. 다음 작업은 내역 화면과 후회 버튼이다.
