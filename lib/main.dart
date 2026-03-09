import 'package:flutter/material.dart';
import 'package:talent_excel/design_system.dart';
import 'package:talent_excel/screens/splash_screen.dart';
import 'package:talent_excel/screens/onboarding_screen.dart';
import 'package:talent_excel/screens/auth_screen.dart';
import 'package:talent_excel/screens/whatsapp_screen.dart';
import 'package:talent_excel/screens/dashboard_screen.dart';
import 'package:talent_excel/screens/assignments_screen.dart';
import 'package:talent_excel/screens/timesheet_screen.dart';
import 'package:talent_excel/screens/progress_screen.dart';
import 'package:talent_excel/screens/chatbot_screen.dart';
import 'package:talent_excel/screens/profile_screen.dart';
import 'package:talent_excel/screens/onboarding_form_screen.dart';

void main() {
  runApp(const TalentExcelApp());
}

class TalentExcelApp extends StatelessWidget {
  const TalentExcelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TalentExcel',
      debugShowCheckedModeBanner: false,
      theme: AppDesign.theme,
      home: const MainAppShell(),
    );
  }
}

class MainAppShell extends StatefulWidget {
  const MainAppShell({super.key});

  @override
  State<MainAppShell> createState() => _MainAppShellState();
}

class _MainAppShellState extends State<MainAppShell> {
  String _currentScreen = 'splash';
  String _currentTab = 'dashboard';
  bool _isMentor = false;

  void _navigateTo(String screen) {
    setState(() {
      _currentScreen = screen;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: _buildBody(),
        ),
      ),
      bottomNavigationBar: _currentScreen == 'app' ? _buildBottomNav() : null,
    );
  }

  Widget _buildBody() {
    if (_currentScreen == 'app') {
      switch (_currentTab) {
        case 'dashboard':
          return DashboardScreen(
            isMentor: _isMentor,
            onNav: (tab) => setState(() => _currentTab = tab),
            onProfileOpen: () => _navigateTo('profile'),
          );
        case 'assignments':
          return AssignmentsScreen(isMentor: _isMentor);
        case 'timesheet':
          return const TimesheetScreen();
        case 'progress':
          return const ProgressScreen();
        case 'chatbot':
          return const ChatbotScreen();
        default:
          return DashboardScreen(
            isMentor: _isMentor,
            onNav: (tab) => setState(() => _currentTab = tab),
            onProfileOpen: () => _navigateTo('profile'),
          );
      }
    }

    switch (_currentScreen) {
      case 'splash':
        return SplashScreen(onGetStarted: () => _navigateTo('onboarding'));
      case 'onboarding':
        return OnboardingScreen(onComplete: () => _navigateTo('auth'));
      case 'auth':
        return AuthScreen(
          onSuccess: (isMentor, isSignup) {
            setState(() {
              _isMentor = isMentor;
            });
            if (isMentor) {
              _navigateTo('app');
            } else if (isSignup) {
              _navigateTo('onboarding_form');
            } else {
              _navigateTo('app');
            }
          },
        );
      case 'onboarding_form':
        return OnboardingFormScreen(onComplete: () => _navigateTo('whatsapp'));
      case 'whatsapp':
        return WhatsAppScreen(onJoin: () => _navigateTo('app'));
      case 'profile':
        return ProfileScreen(onBack: () => _navigateTo('app'));
      default:
        return SplashScreen(onGetStarted: () => _navigateTo('onboarding'));
    }
  }

  Widget _buildBottomNav() {
    final tabs = _isMentor
        ? [
            {'id': 'dashboard', 'icon': '🏠', 'l': 'Home'},
            {'id': 'assignments', 'icon': '📋', 'l': 'Reviews'},
            {'id': 'chatbot', 'icon': '🤖', 'l': 'Bot'},
          ]
        : [
            {'id': 'dashboard', 'icon': '🏠', 'l': 'Home'},
            {'id': 'assignments', 'icon': '📋', 'l': 'Tasks'},
            {'id': 'timesheet', 'icon': '⏱️', 'l': 'Time'},
            {'id': 'progress', 'icon': '📊', 'l': 'Progress'},
            {'id': 'chatbot', 'icon': '🤖', 'l': 'Bot'},
          ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: const Border(
          top: BorderSide(color: AppColors.border, width: 1.5),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.text.withOpacity(0.05),
            blurRadius: 14,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: SafeArea(
        child: Row(
          children: tabs.map((t) {
            final bool isActive = _currentTab == t['id'];
            return Expanded(
              child: GestureDetector(
                onTap: () => setState(() => _currentTab = t['id']!),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 44,
                      height: 33,
                      decoration: BoxDecoration(
                        color: isActive
                            ? AppColors.primarySoft
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: Center(
                        child: Text(
                          t['icon']!,
                          style: const TextStyle(fontSize: 18),
                        ),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      t['l']!,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: isActive ? AppColors.primary : AppColors.soft,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
