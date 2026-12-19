part of 'main.dart';

class FlowScrollBehavior extends ScrollBehavior {
  const FlowScrollBehavior();

  @override
  Widget buildOverscrollIndicator(BuildContext context, Widget child, ScrollableDetails details) {
    return child;
  }

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics());
  }
}

class FlowApp extends StatefulWidget {
  const FlowApp({super.key});

  @override
  State<FlowApp> createState() => _FlowAppState();
}

class _FlowAppState extends State<FlowApp> {
  final AppState _appState = AppState();

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: _appState.darkModeNotifier,
      builder: (context, isDark, _) {
        return MaterialApp(
          title: 'Flow',
          debugShowCheckedModeBanner: false,
          scrollBehavior: const FlowScrollBehavior(),
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
          builder: (context, child) {
            return Container(
              color: isDark ? AppTheme.darkBgBase : const Color(0xFFE9F0FA),
              alignment: Alignment.center,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 500),
                child: child ?? const SizedBox(),
              ),
            );
          },
          home: FlowMainScaffold(state: _appState),
        );
      },
    );
  }
}
