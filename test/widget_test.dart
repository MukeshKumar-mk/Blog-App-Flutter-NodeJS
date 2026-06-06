import 'package:blog_app/main.dart';
import 'package:blog_app/injection_container.dart' as sl;
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renders login screen', (WidgetTester tester) async {
    await sl.init();
    await tester.pumpWidget(const BlogApp());

    expect(find.text('Blog App'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });
}