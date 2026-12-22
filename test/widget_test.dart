import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:eduflow/main.dart';

void main() {
  testWidgets('EduFlow homepage renders in Bengali and toggles to English',
      (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const EduFlowApp());
    await tester.pumpAndSettle();

    expect(find.text('আদর্শ বিদ্যাপীঠ (অ্যাডমিন)'), findsOneWidget);
    expect(find.text('বর্তমান তহবিল'), findsOneWidget);
    expect(find.text('ফি আদায়'), findsOneWidget);
    expect(find.text('সাম্প্রতিক লেনদেন'), findsOneWidget);

    // Toggle language to English
    await tester.tap(find.byKey(const Key('language_toggle')));
    await tester.pumpAndSettle();

    expect(find.text('Adarsha Vidyapith (Admin)'), findsOneWidget);
    expect(find.text('Current Fund'), findsOneWidget);
    expect(find.text('Collect Fee'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('EduFlow homepage renders cleanly on desktop viewport',
      (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const EduFlowApp());
    await tester.pumpAndSettle();

    expect(find.text('আদর্শ বিদ্যাপীঠ (অ্যাডমিন)'), findsOneWidget);
    expect(find.text('জরুরি নোটিশ বোর্ড'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
