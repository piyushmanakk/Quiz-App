import 'package:flutter/material.dart';
import 'package:quiz/data/questions.dart';
import 'package:quiz/models/quiz_questions.dart';
import 'package:quiz/models/user_history.dart';
import 'package:quiz/models/user_profile.dart';
import 'package:quiz/questions_screen.dart';
import 'package:quiz/start_screen.dart';
import 'package:quiz/result_screen.dart';
import 'package:quiz/history_screen.dart';
import 'package:quiz/profile_screen.dart';
import 'package:quiz/settings_screen.dart';
import 'package:quiz/bookmarks_screen.dart';
import 'package:quiz/support_screen.dart';
import 'package:quiz/practice_screen.dart';
import 'package:quiz/mock_test_screen.dart';
import 'package:quiz/resources_screen.dart';
import 'package:quiz/auth_screen.dart';
import 'package:quiz/services/mongodb_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dart:convert';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  List<QuizQuestions> activeQuestions = [];
  List<String?> selectedAnswers = [];

  List<QuizAttempt> globalHistory = [];
  List<AbandonedAttempt> abandonedAttempts = [];
  List<UserProfile> registeredUsers = [];

  String? currentUsername;
  String? activeSubject;
  String? activeDifficulty;

  int allocatedTimeSeconds = 0;
  String activeScreen = 'auth-screen'; // Start directly on Auth screen
  String sidebarSelection = 'Dashboard';

  // Dark mode
  ThemeMode _themeMode = ThemeMode.light;
  bool get _isDark => _themeMode == ThemeMode.dark;

  final TextEditingController _searchController = TextEditingController();
  bool _showSearchResultOverlay = false;
  List<String> _searchResults = [];

  // -------------------------------------------------------
  // Lifecycle
  // -------------------------------------------------------
  @override
  void initState() {
    super.initState();
    _loadStorage();
    _searchController.addListener(_onSearchChanged);
  }


  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final query = _searchController.text.toLowerCase();
    if (query.isEmpty) {
      if (mounted) setState(() => _showSearchResultOverlay = false);
      return;
    }

    final matches = [
      'SSC CGL Mock',
      'Banking Clerk',
      'Railway NTPC',
      'Quant Practice',
      'Reasoning Section',
      'GK/GS Capsule',
    ].where((item) => item.toLowerCase().contains(query)).toList();

    if (mounted) {
      setState(() {
        _searchResults = matches;
        _showSearchResultOverlay = matches.isNotEmpty;
      });
    }
  }

  void _showNotifications(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withAlpha(100),
      builder: (ctx) => Container(
        decoration: BoxDecoration(
          color: _isDark ? const Color(0xFF1E293B) : Colors.white,
          borderRadius: const BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
          boxShadow: [BoxShadow(color: Colors.black.withAlpha(50), blurRadius: 40)],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Notifications',
                    style: TextStyle(
                        color: _isDark ? Colors.white : const Color(0xFF0F172A),
                        fontSize: 20,
                        fontWeight: FontWeight.w700)),
                IconButton(
                  onPressed: () => Navigator.pop(ctx),
                  icon: Icon(Icons.close_rounded,
                      color: _isDark ? Colors.white70 : Colors.black54),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Center(
              child: Column(
                children: [
                  Icon(Icons.notifications_none_rounded, size: 48,
                      color: _isDark ? const Color(0xFF475569) : const Color(0xFFCBD5E1)),
                  const SizedBox(height: 12),
                  Text('No new notifications',
                      style: TextStyle(
                          color: _isDark ? const Color(0xFF64748B) : const Color(0xFF94A3B8),
                          fontSize: 14,
                          fontWeight: FontWeight.w500)),
                ],
              ),
            ),
            const SizedBox(height: 28),
          ],
        ),
      ),
    );
  }

  Future<void> _loadStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final historyJson = prefs.getStringList('quiz_history') ?? [];
    final usersJson = prefs.getStringList('registered_users') ?? [];
    final abandonedJson = prefs.getStringList('abandoned_attempts') ?? [];
    setState(() {
      currentUsername = prefs.getString('current_session_user') ?? 'Guest User';
      if (currentUsername != 'Guest User') {
        activeScreen = 'start-screen';
      }
      globalHistory = historyJson
          .map((e) => QuizAttempt.fromJson(json.decode(e) as Map<String, dynamic>))
          .toList();
      registeredUsers = usersJson
          .map((e) => UserProfile.fromJson(json.decode(e) as Map<String, dynamic>))
          .toList();
      abandonedAttempts = abandonedJson
          .map((e) => AbandonedAttempt.fromJson(json.decode(e) as Map<String, dynamic>))
          .toList();
    });
  }

  Future<void> _saveSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('current_session_user', currentUsername ?? 'Guest User');
  }


  Future<void> _saveHistoryToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('quiz_history', globalHistory.map((e) => json.encode(e.toJson())).toList());
  }

  Future<void> _saveAbandonedToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('abandoned_attempts', abandonedAttempts.map((e) => json.encode(e.toJson())).toList());
  }

  Future<void> _saveUsersToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('registered_users', registeredUsers.map((e) => json.encode(e.toJson())).toList());
  }

  void resetSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('current_session_user'); 
    // We don't clear ALL prefs like prefs.clear() because that deletes other users and global history
    // Only reset the current user state
    
    setState(() {
      currentUsername = 'Guest User';
      globalHistory = []; // Or keep global? Usually history is per user, but here it's globalHistory
      abandonedAttempts = [];
      activeScreen = 'auth-screen';
    });
    _saveSession();
  }

  Future<bool> loginUser(String username, String password) async {
    final user = await MongoService.loginUser(username, password);
    if (user != null) {
      // Build a UserProfile from the server response
      final profile = UserProfile(
        username: user['username'] as String? ?? username,
        email: user['email'] as String? ?? '',
        phone: user['phone'] as String? ?? '',
        password: '', // Never store plain password locally
      );
      setState(() {
        currentUsername = profile.username;
        // Replace or add this profile in the local list
        registeredUsers.removeWhere((u) => u.username == profile.username);
        registeredUsers.add(profile);
        activeScreen = 'start-screen';
      });
      _saveUsersToPrefs();
      _saveSession();
      return true;
    }
    return false;
  }

  // Returns null on success or the error message string on failure.
  Future<String?> signupUser(UserProfile profile) async {
    final error = await MongoService.signupUser(profile.toJson());
    if (error == null) {
      // Success — store profile locally
      setState(() {
        registeredUsers.removeWhere((u) => u.username == profile.username);
        registeredUsers.add(profile);
      });
      _saveUsersToPrefs();
      return null;
    }
    return error; // propagate real error to UI
  }


  // -------------------------------------------------------
  // Navigation
  // -------------------------------------------------------
  void _navigate(String screen, String sidebar) {
    setState(() {
      activeScreen = screen;
      sidebarSelection = sidebar;
    });
  }

  void backToStart() => _navigate('start-screen', 'Dashboard');
  void viewHistory() => _navigate('history-screen', 'Analytics');
  void restartQuiz() {
    selectedAnswers.clear();
    activeQuestions.clear();
    _navigate('practice-screen', 'Practice');
  }

  // -------------------------------------------------------
  // Quiz Flow
  // -------------------------------------------------------
  void switchScreen(String subject, String difficulty, int count) {
    final secs = count * _secsPerQuestion(difficulty);
    setState(() {
      activeSubject = subject;
      activeDifficulty = difficulty;
      activeQuestions = getRandomQuestions(subject, difficulty, count: count);
      allocatedTimeSeconds = secs;
      selectedAnswers = List.filled(activeQuestions.length, null, growable: false);
      activeScreen = 'question-screen';
      sidebarSelection = 'Practice';
    });
  }

  void startMockTest(String examName, int totalQuestions, int totalSeconds) {
    final perSection = totalQuestions ~/ 4;
    final qs = getMockTestQuestions(['Reasoning', 'Quant', 'English', 'GK/GS'], perSection);
    setState(() {
      activeSubject = examName;
      activeDifficulty = 'Mixed';
      activeQuestions = qs;
      allocatedTimeSeconds = totalSeconds;
      selectedAnswers = List.filled(qs.length, null, growable: false);
      activeScreen = 'question-screen';
      sidebarSelection = 'Mock Tests';
    });
  }

  int _secsPerQuestion(String difficulty) {
    switch (difficulty) {
      case 'Easy': return 60;
      case 'Moderate': return 45;
      case 'Hard': return 30;
      default: return 50;
    }
  }

  void chooseAnswers(int index, String answer) {
    setState(() {
      selectedAnswers[index] = answer;
    });
  }

  void finishQuizEarly() {
    int correctCount = 0;
    for (int i = 0; i < selectedAnswers.length; i++) {
      if (i < activeQuestions.length && selectedAnswers[i] != null && selectedAnswers[i] == activeQuestions[i].answers[0]) {
        correctCount++;
      }
    }
    final isMock = sidebarSelection == 'Mock Tests';
    final attempt = QuizAttempt(
      date: DateTime.now().toLocal().toString().split('.')[0],
      subject: activeSubject ?? 'Mixed',
      difficulty: activeDifficulty ?? 'Mixed',
      score: correctCount,
      totalQuestions: activeQuestions.length,
      mode: isMock ? 'mock' : 'practice',
    );
    
    setState(() => globalHistory.add(attempt));
    _saveHistoryToPrefs();
    
    _navigate('result-screen', 'Analytics');
  }

  /// Called when user clicks "Quit & Save" in the questions screen
  void quitQuiz(int answeredSoFar) {
    final isMock = sidebarSelection == 'Mock Tests';
    final attempt = AbandonedAttempt(
      date: DateTime.now().toLocal().toString().split('.')[0],
      subject: activeSubject ?? 'Mixed',
      difficulty: activeDifficulty ?? 'Mixed',
      answeredQuestions: answeredSoFar,
      totalQuestions: activeQuestions.length,
      mode: isMock ? 'mock' : 'practice',
    );

    setState(() => abandonedAttempts.add(attempt));
    _saveAbandonedToPrefs();

    _navigate('bookmarks-screen', 'Bookmarks');
  }

  void deleteAbandoned(int index) {
    setState(() => abandonedAttempts.removeAt(index));
    _saveAbandonedToPrefs();
  }

  void clearHistory() {
    setState(() => globalHistory.clear());
    _saveHistoryToPrefs();
  }

  void _toggleTheme() {
    setState(() {
      _themeMode = _isDark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  UserProfile? get _currentProfile =>
      registeredUsers.where((u) => u.username == currentUsername).firstOrNull;

  Widget _buildSidebarItem(String title, IconData icon, VoidCallback onTap, {int badge = 0}) {
    final isSelected = sidebarSelection == title;
    final selectedColor = const Color(0xFF6366F1); // Modern Indigo
    final unselectedColor = _isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);
    final textColor = _isDark ? const Color(0xFFE2E8F0) : const Color(0xFF1E293B);
    final bgSelected = selectedColor.withAlpha(20);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
      child: InkWell(
        onTap: () {
          onTap();
          if (mounted) setState(() => sidebarSelection = title);
        },
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? bgSelected : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(icon, color: isSelected ? selectedColor : unselectedColor, size: 20),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    color: isSelected ? selectedColor : textColor,
                    fontSize: 14,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
              ),
              if (badge > 0)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEF4444),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text('$badge',
                      style: const TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold)),
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget screenWidget;
    switch (activeScreen) {
      case 'history-screen':
        screenWidget = HistoryScreen(history: globalHistory.reversed.toList(), onBack: backToStart, isDark: _isDark);
        break;
      case 'practice-screen':
        screenWidget = PracticeScreen(startPractice: switchScreen, history: globalHistory, isDark: _isDark);
        break;

      case 'mock-test-screen':
        screenWidget = MockTestScreen(startMockTest: startMockTest, isDark: _isDark);
        break;
      case 'question-screen':
        screenWidget = QuestionsScreen(
          onSelectAnswer: chooseAnswers,
          quizQuestions: activeQuestions,
          totalTimeSeconds: allocatedTimeSeconds,
          onTimeUp: finishQuizEarly,
          onQuit: quitQuiz,
          onSubmit: finishQuizEarly,
          selectedAnswers: selectedAnswers,
        );
        break;
      case 'result-screen':
        screenWidget = ResultScreen(
          chosenAnswers: selectedAnswers,
          quizQuestions: activeQuestions,
          onRestart: restartQuiz,
          onShowHistory: viewHistory,
        );
        break;
      case 'profile-screen':
        screenWidget = ProfileScreen(
          profile: _currentProfile ?? UserProfile(username: currentUsername ?? 'Guest User', email: '', phone: '', password: ''),
          onLogout: currentUsername == 'Guest User' ? () => _navigate('auth-screen', 'Profile') : resetSession,
          isGuest: currentUsername == 'Guest User',
          isDark: _isDark,
        );
        break;
      case 'auth-screen':
        screenWidget = AuthScreen(
          onLogin: loginUser,
          onSignup: signupUser,
          onContinueAsGuest: backToStart,
          isDark: _isDark,
          registeredUsers: registeredUsers,
        );
        break;

      case 'settings-screen':
        screenWidget = SettingsScreen(
          onClearHistory: clearHistory,
          onLogout: currentUsername == 'Guest User' ? () => _navigate('auth-screen', 'Settings') : resetSession,
          isGuest: currentUsername == 'Guest User',
          isDark: _isDark,
        );
        break;

      case 'bookmarks-screen':
        screenWidget = BookmarksScreen(
          abandonedAttempts: abandonedAttempts,
          onDelete: deleteAbandoned,
          isDark: _isDark,
        );
        break;
      case 'support-screen':
        screenWidget = const SupportScreen();
        break;
      case 'resources-screen':
        screenWidget = ResourcesScreen(isDark: _isDark);
        break;
      default:
        screenWidget = StartScreen(
          startQuiz: switchScreen,
          onShowHistory: viewHistory,
          username: currentUsername,
          history: globalHistory,
          isDark: _isDark,
        );
    }

    final sidebarBg = _isDark ? const Color(0xFF1E293B) : Colors.white;
    final appBarBg = _isDark ? const Color(0xFF0F172A).withAlpha(200) : Colors.white.withAlpha(240);
    final appBarBorder = _isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9);
    final titleColor = _isDark ? const Color(0xFFF8FAFC) : const Color(0xFF0F172A);
    final subtitleColor = _isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);
    final scaffoldBg = _isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC);
    final accent = const Color(0xFF6366F1);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: scaffoldBg,
        hoverColor: accent.withAlpha(10),
      ),
      darkTheme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: scaffoldBg,
        hoverColor: accent.withAlpha(10),
      ),
      home: LayoutBuilder(
        builder: (context, constraints) {
          if (activeScreen == 'auth-screen') {
            return Scaffold(
              body: Stack(
                children: [
                  screenWidget,
                  Positioned(
                    top: 24,
                    right: 24,
                    child: IconButton(
                      icon: Icon(_isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded, color: titleColor),
                      onPressed: _toggleTheme,
                    ),
                  ),
                ],
              ),
            );
          }
          final isMobile = constraints.maxWidth < 1100;
          
          return Scaffold(
            drawer: isMobile ? Drawer(
              width: 280,
              backgroundColor: sidebarBg,
              child: _buildSidebarContent(),
            ) : null,
            body: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (!isMobile)
                  Container(
                    width: 260,
                    decoration: BoxDecoration(
                      color: sidebarBg,
                      border: Border(right: BorderSide(color: appBarBorder, width: 1.5)),
                    ),
                    child: _buildSidebarContent(),
                  ),
                Expanded(
                  child: Column(
                    children: [
                      // APP BAR
                      Container(
                        height: 72,
                        decoration: BoxDecoration(
                          color: appBarBg,
                          border: Border(bottom: BorderSide(color: appBarBorder, width: 1.5)),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 32),
                        child: Row(
                          children: [
                            if (isMobile)
                              Builder(
                                builder: (ctx) => IconButton(
                                  onPressed: () => Scaffold.of(ctx).openDrawer(),
                                  icon: Icon(Icons.menu_rounded, color: titleColor),
                                ),
                              ),
                            if (isMobile) const SizedBox(width: 8),
                            
                            Expanded(
                              flex: isMobile ? 2 : 1,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(sidebarSelection,
                                      style: TextStyle(color: titleColor, fontSize: isMobile ? 14 : 16, fontWeight: FontWeight.w700)),
                                  if (sidebarSelection == 'Dashboard')
                                    Text('Welcome, ${currentUsername ?? 'Student'}',
                                        style: TextStyle(color: subtitleColor, fontSize: 10, fontWeight: FontWeight.w500)),
                                ],
                              ),
                            ),
                            
                            if (!isMobile) const Spacer(),
                            
                            if (!isMobile)
                              ConstrainedBox(
                                constraints: const BoxConstraints(maxWidth: 320),
                                child: _buildSearchField(titleColor, subtitleColor),
                              ),
                            
                            const SizedBox(width: 16),
                            _appBarIcon(_isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded, _toggleTheme),
                            const SizedBox(width: 8),
                            _appBarIcon(Icons.notifications_none_rounded, () => _showNotifications(context), hasBadge: true),
                            const SizedBox(width: 16),
                            
                            if (!isMobile)
                              _buildUserAvatar(titleColor, accent)
                            else 
                              GestureDetector(
                                onTap: () => _navigate('profile-screen', 'Profile'),
                                child: CircleAvatar(
                                  radius: 16,
                                  backgroundColor: accent,
                                  child: Text((currentUsername ?? 'U')[0].toUpperCase(),
                                      style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                                ),
                              ),
                          ],
                        ),
                      ),
                      
                      // MAIN CONTENT
                      Expanded(
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 400),
                          switchInCurve: Curves.easeOutCubic,
                          switchOutCurve: Curves.easeInCubic,
                          transitionBuilder: (child, animation) {
                            return FadeTransition(
                              opacity: animation,
                              child: SlideTransition(
                                position: Tween<Offset>(
                                  begin: const Offset(0.01, 0),
                                  end: Offset.zero,
                                ).animate(animation),
                                child: child,
                              ),
                            );
                          },
                          child: SizedBox.expand(
                            key: ValueKey<String>(activeScreen),
                            child: screenWidget,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSidebarContent() {
    final titleColor = _isDark ? const Color(0xFFF8FAFC) : const Color(0xFF0F172A);
    final subtitleColor = _isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);
    final accent = const Color(0xFF6366F1);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(28, 40, 28, 24),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFF6366F1), Color(0xFF818CF8)]),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.bolt_rounded, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('THE SANCTUARY',
                      style: TextStyle(color: titleColor, fontSize: 13, fontWeight: FontWeight.w800, letterSpacing: 1.2)),
                  Text('Exam Prep Pro',
                      style: TextStyle(color: subtitleColor, fontSize: 10, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSidebarItem('Dashboard', Icons.grid_view_rounded, backToStart),
                _buildSidebarItem('Practice', Icons.auto_awesome_mosaic_rounded, () => _navigate('practice-screen', 'Practice')),
                _buildSidebarItem('Mock Tests', Icons.assignment_turned_in_rounded, () => _navigate('mock-test-screen', 'Mock Tests')),
                _buildSidebarItem('Resources', Icons.auto_stories_rounded, () => _navigate('resources-screen', 'Resources')),
                _buildSidebarItem('Analytics', Icons.analytics_rounded, viewHistory),
                _buildSidebarItem('Bookmarks', Icons.bookmarks_rounded,
                    () => _navigate('bookmarks-screen', 'Bookmarks'),
                    badge: abandonedAttempts.length),
                _buildSidebarItem('Profile', Icons.account_circle_rounded, () => _navigate('profile-screen', 'Profile')),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: _isDark 
                          ? [const Color(0xFF312E81), const Color(0xFF1E1B4B)]
                          : [const Color(0xFFEEF2FF), const Color(0xFFE0E7FF)],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: accent.withAlpha(40)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Ready to test?', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        const Text('New daily quiz is live!', style: TextStyle(fontSize: 10, color: Colors.grey)),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: () => _navigate('practice-screen', 'Practice'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: accent,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            elevation: 0,
                            minimumSize: const Size.fromHeight(36),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: const Text('Start Now', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ),
                ),
                _buildSidebarItem('Settings', Icons.settings_rounded, () => _navigate('settings-screen', 'Settings')),
                _buildSidebarItem('Support', Icons.help_center_rounded, () => _navigate('support-screen', 'Support')),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchField(Color titleColor, Color subtitleColor) {
    return Container(
      height: 42,
      decoration: BoxDecoration(
        color: _isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          TextField(
            controller: _searchController,
            style: TextStyle(color: titleColor, fontSize: 13),
            textAlignVertical: TextAlignVertical.center,
            decoration: InputDecoration(
              hintText: 'Quick search exams...',
              hintStyle: TextStyle(color: subtitleColor, fontSize: 12),
              prefixIcon: Icon(Icons.search_rounded, size: 16, color: subtitleColor),
              border: InputBorder.none,
              isDense: true,
            ),
          ),
          if (_showSearchResultOverlay)
            Positioned(
              top: 48,
              left: 0,
              right: 0,
              child: Material(
                elevation: 20,
                borderRadius: BorderRadius.circular(12),
                shadowColor: Colors.black.withAlpha(50),
                color: _isDark ? const Color(0xFF1E293B) : Colors.white,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: _searchResults.map((result) => InkWell(
                      onTap: () {
                        setState(() => _showSearchResultOverlay = false);
                        _searchController.clear();
                        if (result.contains('SSC') || result.contains('Banking')) {
                          _navigate('mock-test-screen', 'Mock Tests');
                        } else {
                          _navigate('practice-screen', 'Practice');
                        }
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        child: Text(result, style: TextStyle(color: titleColor, fontSize: 13, fontWeight: FontWeight.w500)),
                      ),
                    )).toList(),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildUserAvatar(Color titleColor, Color accent) {
    return InkWell(
      onTap: () => _navigate('profile-screen', 'Profile'),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: accent.withAlpha(15),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: accent.withAlpha(30)),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: accent,
              child: Text((currentUsername ?? 'U')[0].toUpperCase(),
                  style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(width: 12),
            Text(currentUsername ?? 'User',
                style: TextStyle(color: titleColor, fontSize: 13, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }

  Widget _appBarIcon(IconData icon, VoidCallback onTap, {bool hasBadge = false}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        height: 38,
        width: 38,
        decoration: BoxDecoration(
          color: _isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(icon, size: 18, color: _isDark ? const Color(0xFF94A3B8) : const Color(0xFF475569)),
            if (hasBadge)
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(color: Color(0xFFEF4444), shape: BoxShape.circle),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
