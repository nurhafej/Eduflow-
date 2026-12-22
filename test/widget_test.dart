import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:eduflow/main.dart';

void main() {
  testWidgets('EduFlow homepage renders in Bengali and toggles to English',
      (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const EduFlowApp());
    await tester.pumpAndSettle();

    // Brand and default Bengali greeting are visible
    expect(find.text('EduFlow'), findsWidgets);
    expect(find.text('শুভ সকাল, প্রধান শিক্ষক'), findsOneWidget);
    expect(find.text('মোট শিক্ষার্থী'), findsOneWidget);

    // Toggle language to English
    await tester.tap(find.byKey(const Key('language_toggle')));
    await tester.pumpAndSettle();

    expect(find.text('Good Morning, Principal'), findsOneWidget);
    expect(find.text('Total Students'), findsOneWidget);

    // Toggle back to Bengali
    await tester.tap(find.byKey(const Key('language_toggle')));
    await tester.pumpAndSettle();
    expect(find.text('শুভ সকাল, প্রধান শিক্ষক'), findsOneWidget);
  });

  testWidgets('EduFlow homepage renders cleanly on narrow mobile screen',
      (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const EduFlowApp());
    await tester.pumpAndSettle();

    expect(find.text('EduFlow'), findsOneWidget);
    expect(find.text('নতুন ভর্তি'), findsWidgets);
    expect(tester.takeException(), isNull);
  });
}
