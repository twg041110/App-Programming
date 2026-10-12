변경 함수 전체
Dart

```
  Future<void> loadNotice() async {
    if (_status == LoadStatus.loading) return;
    final fail = _failNext;
    setState(() {
      _requestCount += 1;
      _status = LoadStatus.loading;
      _notice = null;
      _error = null;
    });
    try {
      final text = await fetchNotice(fail: fail);
      if (!mounted) return;
      debugPrint('NOTICE_RESULT: $text');
      setState(() {
        _notice = text;
        _status = LoadStatus.success;
      });
    } catch (error) {
      if (!mounted) return;
      debugPrint('NOTICE_LOAD_FAILED: $error');
      setState(() {
        _error = '공지를 불러오지 못했습니다. 잠시 후 다시 시도해 주세요.';
        _status = LoadStatus.failure;
      });
    }
  }

```

변경 이유

* 시작 상태 전환 및 초기화 (`TODO_START`): `_status`를 `LoadStatus.loading`으로 즉시 변경하고 `_notice`와 `_error`를 `null`로 비워, 비동기 요청 직후 화면에 로딩 UI(`CircularProgressIndicator`)가 나타나고 버튼과 스위치가 비활성화되도록 했습니다. `_requestCount` 증가도 상태 갱신과 함께 반영했습니다.
* 성공 상태 반영 (`TODO_SUCCESS`): `await fetchNotice(fail: fail)` 완료 후 `mounted`를 확인한 다음 `setState`를 호출하여 받아온 `text`를 `_notice`에 저장하고 `_status`를 `LoadStatus.success`로 전환했습니다.
* 실패 상태 반영 (`TODO_FAILURE`): 예외 발생 시 `mounted`를 확인한 뒤 `setState`에서 내부 예외 원문 대신 사용자 안내 문구를 `_error`에 저장하고 `_status`를 `LoadStatus.failure`로 전환하여 버튼 문구가 `'다시 시도'`로 바뀌도록 했습니다.

AC별 확인 순서

1. AC1 (요청 직후 상태 및 초기화): 앱 실행 후 `'공지 불러오기'` 버튼을 탭하면 즉시 `상태: loading`, `요청 횟수: 1`로 바뀌고 로딩 인디케이터와 안내 문구가 표시되며, 버튼과 스위치가 비활성화되고 이전 결과·오류가 화면에서 지워지는지 확인합니다.
2. AC2 (성공 흐름): `'실패 상황 만들기'` 스위치가 OFF인 상태에서 요청하면 1초 후 `상태: success`로 바뀌고 `'6주차 실습 자료가 열렸습니다.'` 본문이 표시되며, 로딩 UI가 사라지고 버튼이 다시 활성화되는지 확인합니다.
3. AC3 (실패 흐름): 스위치를 ON으로 켜고 버튼을 탭하면 1초 후 `상태: failure`로 바뀌고 오류 안내 문구와 `'다시 시도'` 버튼이 표시되며, 로딩이 종료되는지 확인합니다.
4. AC4 (실패 후 재시도 성공): 실패 상태에서 스위치를 OFF로 끈 뒤 `'다시 시도'` 버튼을 탭하면 1초 후 이전 오류 문구가 사라지고 공지 본문이 정상 표시되는지 확인합니다.
5. AC5 (로딩 중 중복 실행 방지): 로딩 중인 1초 동안 버튼을 연타하거나 코드상 `loadNotice()`를 중복 호출해도 상단의 `요청 횟수`가 추가로 증가하지 않는지 확인합니다.

실제 실행 기록

* 검증 상태: 미실행 (로컬 Flutter SDK 및 디바이스/에뮬레이터 실행 도구를 호출하지 않은 코드 검토 기반 작성입니다.)
