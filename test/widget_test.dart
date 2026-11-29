import 'package:flutter_test/flutter_test.dart';
import 'package:fns_roboconnect/main.dart';

void main() {
  testWidgets('RoboConnect dashboard loads', (tester) async {
    await tester.pumpWidget(const RoboConnectApp());
    expect(find.text('FNS RoboConnect'), findsOneWidget);
    expect(find.text('Communication tools'), findsOneWidget);
  });
}
