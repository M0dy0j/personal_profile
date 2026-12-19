import 'package:flutter_test/flutter_test.dart';
import 'package:personal_profile/main.dart';

void main() {
  testWidgets('app starts and shows its first screen', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();
    expect(tester.takeException(), isNull);
  });
}
