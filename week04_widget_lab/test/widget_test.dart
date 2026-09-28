import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:week04_widget_lab/main.dart';

void main() {
  testWidgets('프로필 머리말, 카드 세 개, 확인 알림을 보여 준다', (tester) async {
    await tester.pumpWidget(const ProfileApp());

    expect(find.text('홍길동'), findsOneWidget);
    expect(find.text('컴퓨터공학'), findsOneWidget);
    expect(find.byType(Card), findsNWidgets(3));

    await tester.ensureVisible(find.text('프로필 확인'));
    await tester.tap(find.text('프로필 확인'));
    await tester.pump();
    expect(find.text('프로필을 확인했습니다'), findsOneWidget);
  });
}
