// ============================================
// main.dart - Health Tracker Pro v2.0
// Entry point with BLoC, Hive, Theme & Language
// ============================================

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

// Core
import 'package:health_tracker/core/theme/app_theme.dart';
import 'package:health_tracker/core/theme/theme_provider.dart';
import 'package:health_tracker/core/network/notification_service.dart';
import 'package:health_tracker/core/localization/app_localizations.dart';
import 'package:health_tracker/core/localization/language_provider.dart';

// BLoCs
import 'package:health_tracker/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:health_tracker/features/medication/presentation/bloc/medication_bloc.dart';
import 'package:health_tracker/features/injection/presentation/bloc/injection_bloc.dart';
import 'package:health_tracker/features/weight/presentation/bloc/weight_bloc.dart';
import 'package:health_tracker/features/symptoms/presentation/bloc/symptom_bloc.dart';

// Pages
import 'package:health_tracker/features/auth/presentation/pages/login_page.dart';
import 'package:health_tracker/features/auth/presentation/pages/register_page.dart';
import 'package:health_tracker/features/auth/presentation/pages/onboarding_page.dart';
import 'package:health_tracker/features/auth/presentation/pages/profile_page.dart';
import 'package:health_tracker/features/auth/presentation/pages/settings_page.dart';
import 'package:health_tracker/features/auth/presentation/pages/backup_page.dart';
import 'package:health_tracker/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:health_tracker/features/dashboard/presentation/pages/doctor_report_page.dart';
import 'package:health_tracker/features/dashboard/presentation/pages/main_screen.dart';
import 'package:health_tracker/features/dashboard/presentation/pages/weekly_report.dart';
import 'package:health_tracker/features/dashboard/presentation/pages/calendar_page.dart';
import 'package:health_tracker/features/dashboard/presentation/pages/quick_actions_page.dart';
import 'package:health_tracker/features/medication/presentation/pages/medication_page.dart';
import 'package:health_tracker/features/injection/presentation/pages/injection_page.dart';
import 'package:health_tracker/features/weight/presentation/pages/weight_page.dart';
import 'package:health_tracker/features/weight/presentation/pages/weight_goal.dart';
import 'package:health_tracker/features/symptoms/presentation/pages/symptom_page.dart';

// DI
import 'package:health_tracker/injection_container.dart' as di;

// ============================================
// App Entry Point
// ============================================
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('auth');
  await NotificationService.init();
  // Firebase disabled (web incompatibility)
  await di.init();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
      ],
      child: const HealthTrackerApp(),
    ),
  );
}

// ============================================
// Root App Widget
// ============================================
class HealthTrackerApp extends StatelessWidget {
  const HealthTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final languageProvider = Provider.of<LanguageProvider>(context);

    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
            create: (_) =>
                AuthBloc(loginUseCase: di.sl(), registerUseCase: di.sl())),
        BlocProvider<MedicationBloc>(create: (_) => MedicationBloc()),
        BlocProvider<InjectionBloc>(create: (_) => InjectionBloc()),
        BlocProvider<WeightBloc>(create: (_) => WeightBloc()),
        BlocProvider<SymptomBloc>(create: (_) => SymptomBloc()),
      ],
      child: MaterialApp(
        title: 'Health Tracker Pro',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: themeProvider.mode,
        locale: languageProvider.locale,
        supportedLocales: const [Locale('en'), Locale('fa')],
        localizationsDelegates: const [
          AppLocalizationsDelegate(),
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        initialRoute: '/onboarding',
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case '/onboarding':
              return MaterialPageRoute(builder: (_) => const OnboardingPage());
            case '/login':
              return MaterialPageRoute(builder: (_) => const LoginPage());
            case '/register':
              return MaterialPageRoute(builder: (_) => const RegisterPage());
            case '/home':
              return MaterialPageRoute(builder: (_) => MainScreen());
            case '/dashboard':
              return MaterialPageRoute(builder: (_) => DashboardPage());
            case '/doctor-report':
              return MaterialPageRoute(
                  builder: (_) => const DoctorReportPage());
            case '/profile':
              return MaterialPageRoute(builder: (_) => ProfilePage());
            case '/settings':
              return MaterialPageRoute(builder: (_) => const SettingsPage());
            case '/backup':
              return MaterialPageRoute(builder: (_) => const BackupPage());
            case '/weekly-report':
              return MaterialPageRoute(
                  builder: (_) => const WeeklyReportPage());
            case '/calendar':
              return MaterialPageRoute(builder: (_) => const CalendarPage());
            case '/quick-actions':
              return MaterialPageRoute(
                  builder: (_) => const QuickActionsPage());
            case '/medications':
              return MaterialPageRoute(builder: (_) => const MedicationPage());
            case '/injections':
              return MaterialPageRoute(builder: (_) => const InjectionPage());
            case '/weight':
              return MaterialPageRoute(builder: (_) => const WeightPage());
            case '/weight-goal':
              return MaterialPageRoute(builder: (_) => const WeightGoalPage());
            case '/symptoms':
              return MaterialPageRoute(builder: (_) => const SymptomPage());
            default:
              return MaterialPageRoute(builder: (_) => const LoginPage());
          }
        },
      ),
    );
  }
}
