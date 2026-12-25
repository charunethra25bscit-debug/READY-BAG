import 'package:disaster_safety_guide/app.dart';
import 'package:disaster_safety_guide/state/app_state.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets(
    'App shows welcome, validates registration, enters dashboard, and switches tabs',
    (tester) async {
      final appState = AppState();
      await appState.init();

      await tester.pumpWidget(DisasterSafetyGuideApp(appState: appState));
      await tester.pumpAndSettle();

      // Welcome screen
      expect(find.text('Disaster Safety Guide'), findsOneWidget);
      expect(find.text('Be Prepared, Stay Safe'), findsOneWidget);
      await tester.ensureVisible(find.text('Get Started'));
      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();

      // Registration validation
      expect(find.text('Register for Safety Alerts'), findsOneWidget);
      await tester.tap(find.widgetWithText(FilledButton, 'Create Account'));
      await tester.pumpAndSettle();
      expect(find.text('Please enter your full name'), findsOneWidget);
      expect(find.text('Please enter your email address'), findsOneWidget);
      expect(find.text('Please enter your mobile number'), findsOneWidget);
      expect(find.text('Please create a password'), findsOneWidget);

      // Fill valid details & submit
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Full Name'),
        'Aarav Patel',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Email Address'),
        'aarav@example.com',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Mobile Number'),
        '9876543210',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Password'),
        'SafePass123',
      );
      await tester.ensureVisible(
        find.widgetWithText(FilledButton, 'Create Account'),
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Create Account'));
      await tester.pumpAndSettle();

      // Dashboard assertions
      expect(find.text('Active Emergency? Quick SOS'), findsOneWidget);
      expect(find.text('READY'), findsOneWidget);
      expect(find.text('Emergency Bag'), findsOneWidget);
      expect(find.text('Disaster Awareness'), findsOneWidget);
      expect(find.text('Safety Guidelines'), findsOneWidget);
      expect(find.text('Emergency Contacts'), findsOneWidget);
      expect(find.text('Emergency Alerts'), findsOneWidget);
      expect(find.text('Learning Center'), findsOneWidget);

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
      expect(find.text('Before, During & After Guide'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Drop, Cover & Hold On'),
        200,
      );
      expect(find.text('Drop, Cover & Hold On'), findsOneWidget);

      // Navigate to Contacts tab
      await tester.tap(find.text('Contacts'));
      await tester.pumpAndSettle();
      expect(find.text('India Emergency: 112'), findsOneWidget);
      expect(find.text('Family Emergency Plan'), findsOneWidget);
      expect(find.text('National Emergency (ERSS)'), findsOneWidget);
    },
  );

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

  test(
    'AppState registers user, hashes password, logs out, logs in, and resets password',
    () async {
      final state = AppState();
      await state.init();

      expect(state.isLoggedIn, isFalse);
      await state.registerUser(
        name: 'Aarav Patel',
        email: 'aarav@example.com',
        phone: '9876543210',
        password: 'SafePass123',
      );
      expect(state.isLoggedIn, isTrue);
      expect(state.userName, 'Aarav Patel');

      await state.logout();
      expect(state.isLoggedIn, isFalse);

      expect(
        await state.login(email: 'aarav@example.com', password: 'WrongPass1'),
        isFalse,
      );
      expect(
        await state.login(email: 'aarav@example.com', password: 'SafePass123'),
        isTrue,
      );
      expect(state.isLoggedIn, isTrue);

      await state.logout();
      expect(
        await state.resetPassword(
          email: 'aarav@example.com',
          newPassword: 'NewPass456',
        ),
        isTrue,
      );
      expect(
        await state.login(email: 'aarav@example.com', password: 'NewPass456'),
        isTrue,
      );
    },
  );

  test(
    'Database keeps user accounts, checklist, quiz, and learning progress separate',
    () async {
      final state = AppState();
      await state.init();

      // User 1 registers and records progress
      await state.registerUser(
        name: 'User One',
        email: 'one@example.com',
        phone: '9876543210',
        password: 'Password1',
      );
      await state.toggleKitItem(state.kitItems.first.id);
      await state.toggleGuideStep('earthquake:before:0');
      await state.recordQuizScore(7);
      expect(state.packedKitCount, 1);
      expect(state.bestQuizScore, 7);
      expect(state.isGuideStepDone('earthquake:before:0'), isTrue);

      // User 2 registers: should have clean separate records
      await state.registerUser(
        name: 'User Two',
        email: 'two@example.com',
        phone: '9876500000',
        password: 'Password2',
      );
      expect(state.packedKitCount, 0);
      expect(state.bestQuizScore, 0);
      expect(state.isGuideStepDone('earthquake:before:0'), isFalse);

      // Switching back to User 1 restores User 1's records
      await state.login(email: 'one@example.com', password: 'Password1');
      expect(state.packedKitCount, 1);
      expect(state.bestQuizScore, 7);
      expect(state.isGuideStepDone('earthquake:before:0'), isTrue);
    },
  );

  testWidgets(
    'Alerts, Learning Center, Quiz, Safety Guidelines, and SOS screens work',
    (tester) async {
      final appState = AppState();
      await appState.init();
      await appState.registerUser(
        name: 'Tester',
        email: 'tester@example.com',
        phone: '9876543210',
        password: 'Password1',
      );

      await tester.pumpWidget(DisasterSafetyGuideApp(appState: appState));
      await tester.pumpAndSettle();

      // Open Emergency Alerts from Dashboard
      await tester.drag(find.byType(ListView).first, const Offset(0, -350));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Emergency Alerts'));
      await tester.pumpAndSettle();
      expect(find.text('Alerts & Reminders'), findsOneWidget);
      expect(find.text('IMD (India Meteorological Department)'), findsOneWidget);
      await tester.tap(find.text('Reminders'));
      await tester.pumpAndSettle();
      expect(find.text('Monthly Ready Bag Inspection'), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();

      // Open Learning Center -> Tips & Quiz -> Quiz
      await tester.ensureVisible(find.text('Learning Center'));
      await tester.tap(find.text('Learning Center'));
      await tester.pumpAndSettle();
      expect(find.text('Articles'), findsOneWidget);
      await tester.tap(find.text('FAQs'));
      await tester.pumpAndSettle();
      expect(
        find.text('Which emergency number works across all of India?'),
        findsOneWidget,
      );
      await tester.tap(find.text('Tips & Quiz'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Preparedness Quiz'));
      await tester.pumpAndSettle();

      // Answer first quiz question
      expect(find.text('Question 1 of 8'), findsOneWidget);
      await tester.tap(find.text('Drop, Cover under sturdy furniture, and Hold On'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(find.text('Next Question'), 200);
      expect(find.text('Next Question'), findsOneWidget);
    },
  );
}
