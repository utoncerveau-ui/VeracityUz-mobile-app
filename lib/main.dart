import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'constants/colors.dart';
import 'cubits/verify/verify_cubit.dart';
import 'services/api_service.dart';
import 'services/history_service.dart';
import 'views/home_view.dart';
import 'views/result_view.dart';
import 'views/settings_view.dart';
import 'cubits/verify/verify_state.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const VeracityApp());
}

class VeracityApp extends StatelessWidget {
  const VeracityApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Generate clean Google Fonts text themes
    final textThemeLight = GoogleFonts.interTextTheme(
      ThemeData.light().textTheme,
    );
    final textThemeDark = GoogleFonts.interTextTheme(
      ThemeData.dark().textTheme,
    );

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<ApiService>(create: (_) => ApiService()),
        RepositoryProvider<HistoryService>(create: (_) => HistoryService()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<VerifyCubit>(
            create: (context) => VerifyCubit(
              apiService: context.read<ApiService>(),
              historyService: context.read<HistoryService>(),
            )..loadHistory(),
          ),
        ],
        child: MaterialApp(
          title: 'Veracity UZ',
          debugShowCheckedModeBanner: false,

          // Light Theme Design Config
          theme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.light,
            scaffoldBackgroundColor: AppColors.backgroundLight,
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.primary,
              brightness: Brightness.light,
              background: AppColors.backgroundLight,
              surface: AppColors.surfaceLight,
            ),
            textTheme: textThemeLight,
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.transparent,
              elevation: 0,
              centerTitle: false,
            ),
          ),

          // Dark Theme Design Config (Default / Preferred for Mature Theme)
          darkTheme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.dark,
            scaffoldBackgroundColor: AppColors.backgroundDark,
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.primary,
              brightness: Brightness.dark,
              background: AppColors.backgroundDark,
              surface: AppColors.surfaceDark,
            ),
            textTheme: textThemeDark,
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.transparent,
              elevation: 0,
              centerTitle: false,
            ),
          ),

          themeMode: ThemeMode.system, // Dynamically follows OS setting
          home: const AppShell(),
        ),
      ),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Text(
            'Veracity UZ',
            style: GoogleFonts.outfit(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight,
              letterSpacing: -0.5,
            ),
          ),
        ),
        actions: [
          // Sleek navigation tabs in header (adult web/mobile navigation hybrid)
          _NavBarItem(
            label: 'Verify',
            isActive: _currentIndex == 0,
            onTap: () => setState(() => _currentIndex = 0),
          ),
          _NavBarItem(
            label: 'System Info',
            isActive: _currentIndex == 1,
            onTap: () => setState(() => _currentIndex = 1),
          ),
          const SizedBox(width: 16),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(
            color: isDark
                ? AppColors.borderDark.withOpacity(0.3)
                : AppColors.borderLight,
            height: 1.0,
          ),
        ),
      ),
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: _currentIndex == 0
              ? BlocBuilder<VerifyCubit, VerifyState>(
                  builder: (context, state) {
                    if (state is VerifyLoaded ||
                        state is VerifyLoading ||
                        state is VerifyError) {
                      return const ResultView();
                    }
                    return const HomeView();
                  },
                )
              : const SettingsView(),
        ),
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavBarItem({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final Color activeColor = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
    final Color inactiveColor = isDark
        ? AppColors.textSecondaryDark
        : AppColors.textSecondaryLight;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: isActive
              ? (isDark ? AppColors.surfaceDark : AppColors.surfaceLight)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isActive
                ? (isDark ? AppColors.borderDark : AppColors.borderLight)
                : Colors.transparent,
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
            color: isActive ? activeColor : inactiveColor,
          ),
        ),
      ),
    );
  }
}
