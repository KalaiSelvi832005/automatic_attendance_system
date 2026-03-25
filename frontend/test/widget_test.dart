import 'package:flutter_test/flutter_test.dart';

import 'package:frontend/main.dart';

void main() {

  testWidgets('App loads login page', (WidgetTester tester) async {

    // Build the Attendance App
    await tester.pumpWidget(const MyApp());

    // Verify Login page elements exist
    expect(find.text('Teacher Login'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);

  });

}