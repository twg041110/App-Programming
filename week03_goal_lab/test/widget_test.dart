import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:week03_goal_lab/main.dart';

void main() {
  testWidgets('목표를 추가하고 완료로 전환한다', (tester) async {
    await tester.pumpWidget(const StudyGoalApp());

    await tester.enterText(find.byType(TextField), 'Dart');
    await tester.tap(find.text('추가'));
    await tester.pump();
    expect(find.text('미완료'), findsOneWidget);

    await tester.tap(find.byType(Checkbox));
    await tester.pump();
    expect(find.text('완료'), findsOneWidget);
  });
}
