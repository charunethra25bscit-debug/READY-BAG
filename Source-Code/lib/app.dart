import 'package:material_ui/material_ui.dart';
import 'screens/home_shell.dart';
import 'screens/welcome_screen.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';

class DisasterSafetyGuideApp extends StatelessWidget {
  const DisasterSafetyGuideApp({super.key, required this.appState});

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    return AppStateScope(
      notifier: appState,
      child: ListenableBuilder(
        listenable: appState,
        builder: (context, _) => MaterialApp(
          title: 'Disaster Safety Guide',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: appState.themeMode,
          home: appState.isLoggedIn
              ? const HomeShell()
              : const WelcomeScreen(),
        ),
      ),
    );
  }
}
