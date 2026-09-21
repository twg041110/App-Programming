# 3주차: StudyGoal 추가·완료 전환

- 요구사항과 수용조건: [FEATURE_CONTEXT.md](FEATURE_CONTEXT.md)
- 코드 커밋: 20786ec

## 기능 범위와 제약
| 항목 | 내용 |
|---|---|
| 포함 범위 | 목표 추가, 공백 입력 차단, 완료·미완료 전환 |
| 제외 범위 | 로그인, 서버 저장, 알림, 재시작 후 복원 |
| 입력 | 1~20자의 목표 문구, 추가 버튼, 체크박스 |
| 출력 | 목표 목록, 완료·미완료 상태 (메모리에만 보관) |
| 예외 | 빈 값·공백은 추가하지 않음, 20자까지 입력 |
| UI 제약 | 입력창 아래 오류 문구, 체크박스와 글자로 상태 구분 |

## 확인 결과
- flutter analyze: 오류 0건, info 2건
- flutter test: 1개 통과

| AC1 정상 입력 | AC2 공백 입력 | AC3 완료 전환 |
|---|---|---|
| ![AC1](evidence/ac1-valid.png) | ![AC2](evidence/ac2-empty.png) | ![AC3](evidence/ac3-complete.png) |

### 수정 전 시작 코드
체크박스를 눌러도 `미완료` 그대로인 상태 (`_toggleGoal` 미구현)

![수정 전](evidence/baseline.png)
