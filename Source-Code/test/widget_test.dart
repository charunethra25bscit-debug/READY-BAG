import 'package:disaster_safety_guide/app.dart';
import 'package:disaster_safety_guide/state/app_state.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('App shows welcome screen, enters dashboard, and switches tabs', (
    tester,
  ) async {
    final appState = AppState();
    await appState.init();

    await tester.pumpWidget(DisasterSafetyGuideApp(appState: appState));
    await tester.pumpAndSettle();

    // Welcome screen assertions
    expect(find.text('Disaster Safety Guide'), findsOneWidget);
    expect(find.text('Be Prepared, Stay Safe'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    await tester.ensureVisible(find.text('Get Started'));
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    // Dashboard assertions
    expect(find.text('Active Emergency? Quick SOS'), findsOneWidget);
    expect(find.text('READY'), findsOneWidget);

    // Navigate to Guides tab
    await tester.tap(find.text('Guides'));
    await tester.pumpAndSettle();
    expect(find.text('Disaster Guides'), findsOneWidget);
    expect(find.text('Earthquake'), findsOneWidget);

    // Navigate to Kit tab and check off first item
    await tester.tap(find.text('Kit'));
    await tester.pumpAndSettle();
    expect(find.text('Emergency Ready Bag'), findsOneWidget);

    final initialPacked = appState.packedKitCount;
    await tester.tap(find.byType(Checkbox).first);
    await tester.pumpAndSettle();
    expect(appState.packedKitCount, initialPacked + 1);

    // Navigate to Actions tab
    await tester.tap(find.text('Actions'));
    await tester.pumpAndSettle();
    expect(find.text('Safety Knowledge Quiz'), findsOneWidget);
    expect(find.text('Drop, Cover & Hold On'), findsOneWidget);

    // Navigate to Contacts tab
    await tester.tap(find.text('Contacts'));
    await tester.pumpAndSettle();
    expect(find.text('Family Emergency Plan'), findsOneWidget);
    expect(find.text('National Emergency'), findsOneWidget);
  });

  test('AppState readiness score increases with preparedness actions', () async {
    final state = AppState();
    await state.init();

    final baseScore = state.readinessScore;
    await state.toggleKitItem(state.kitItems.first.id);
    await state.addPersonalContact(
      name: 'Priya',
      role: 'Sister',
      phone: '+91 98765 00000',
    );
    await state.recordQuizScore(6);

    expect(state.readinessScore, greaterThan(baseScore));
  });
}
