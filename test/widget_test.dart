import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:techinfo_hub_app/data/video_tutorial_data.dart';
import 'package:techinfo_hub_app/screens/video_tutorials_screen.dart';

void main() {
  testWidgets('video tutorials screen renders tutorial cards', (
    WidgetTester tester,
  ) async {
    final tutorials = buildVideoTutorialCatalog().take(2).toList();

    await tester.pumpWidget(
      MaterialApp(home: VideoTutorialsScreen(tutorials: tutorials)),
    );

    expect(find.text('YouTube Tutorials'), findsOneWidget);
    expect(find.text('Flutter UI and Navigation'), findsOneWidget);
    expect(find.text('Dart Crash Course'), findsOneWidget);
    expect(find.text('Open YouTube'), findsNWidgets(2));
  });
}
