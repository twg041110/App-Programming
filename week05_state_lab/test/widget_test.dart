import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:week05_state_lab/main.dart';

void main() {
  testWidgets('첫 항목 완료 후 취소하면 남은 수가 2→1→2로 바뀐다', (tester) async {
    await tester.pumpWidget(const Week05App());
    expect(find.text('남은 할 일: 2'), findsOneWidget);
    expect(find.text('완료'), findsNWidgets(2));

    await tester.tap(find.text('완료').first);
    await tester.pump();
    expect(find.text('남은 할 일: 1'), findsOneWidget);
    expect(find.text('취소'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);

    await tester.tap(find.text('취소'));
    await tester.pump();
    expect(find.text('남은 할 일: 2'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsNothing);
  });
}
