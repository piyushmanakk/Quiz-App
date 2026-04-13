import 'package:flutter/material.dart';
import 'package:quiz/models/user_history.dart';

class StartScreen extends StatefulWidget {
  const StartScreen({
    required this.startQuiz,
    required this.onShowHistory,
    required this.username,
    required this.history,
    required this.isDark,
    super.key,
  });

  final void Function(String subject, String difficulty, int count) startQuiz;
  final void Function() onShowHistory;
  final String? username;
  final List<QuizAttempt> history;
  final bool isDark;

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this, 
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  // ── Color helpers ──────────────────────────────────────────────────
  Color get _card => widget.isDark ? const Color(0xFF1E293B) : Colors.white;
  Color get _border => widget.isDark ? const Color(0xFF334155) : const Color(0xFFF1F5F9);
  Color get _titleText => widget.isDark ? const Color(0xFFF8FAFC) : const Color(0xFF0F172A);
  Color get _subtitleText => widget.isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);
  Color get _accent => const Color(0xFF6366F1);

  // ── Analytics helpers ─────────────────────────────────────────────
  double _subjectAccuracy(String subject) {
    if (widget.history.isEmpty) return 0.0;
    final attempts = widget.history.where((a) => a.subject == subject).toList();
    if (attempts.isEmpty) return 0.0;
    final int totalQ = attempts.fold<int>(0, (s, a) => s + a.totalQuestions);
    final int totalC = attempts.fold<int>(0, (s, a) => s + a.score);
    return totalQ == 0 ? 0.0 : totalC / totalQ;
  }

  @override
  Widget build(BuildContext context) {
    final hasHistory = widget.history.isNotEmpty;
    final totalAttempts = widget.history.length;
    final int totalQ = widget.history.fold<int>(0, (s, a) => s + a.totalQuestions);
    final int totalC = widget.history.fold<int>(0, (s, a) => s + a.score);
    final double overallAccuracy = totalQ == 0 ? 0.0 : totalC / totalQ;
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 700;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── HERO BANNER ──────────────────────────────────────────────
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(isMobile ? 24 : 40, 48, isMobile ? 24 : 40, isMobile ? 32 : 48),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: widget.isDark 
                  ? [const Color(0xFF312E81), const Color(0xFF1E1B4B)]
                  : [const Color(0xFF6366F1), const Color(0xFF4338CA)],
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ScaleTransition(
                  scale: Tween(begin: 1.0, end: 1.05).animate(_pulseController),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(25),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white.withAlpha(50)),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.verified_rounded, size: 12, color: Colors.white),
                        SizedBox(width: 6),
                        Text('Official Exam Prep Partner', 
                            style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _FadeSlideIn(
                  duration: const Duration(milliseconds: 600),
                  child: Text(
                    'Welcome, ${widget.username ?? 'Student'} 👋',
                    style: TextStyle(fontSize: isMobile ? 26 : 32, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: -1),
                  ),
                ),
                const SizedBox(height: 8),
                _FadeSlideIn(
                  delay: 100,
                  duration: const Duration(milliseconds: 600),
                  child: Text(
                    hasHistory
                        ? 'You are among the top 15% students this week. Keep going!'
                        : 'Kickstart your journey to success. Your first test is waiting!',
                    style: TextStyle(fontSize: 14, color: Colors.white.withAlpha(180), fontWeight: FontWeight.w400),
                  ),
                ),
                const SizedBox(height: 32),
                Wrap(
                  spacing: 32,
                  runSpacing: 16,
                  children: [
                    _heroStat('Sessions', '$totalAttempts', 0),
                    _heroStat('Accuracy', '${(overallAccuracy * 100).toInt()}%', 1),
                    _heroStat('Streak', '3 Days', 2),
                  ],
                ),
              ],
            ),
          ),

          Padding(
            padding: EdgeInsets.all(isMobile ? 24 : 40),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 900;
                final gridCrossCount = constraints.maxWidth < 600 ? 1 : (constraints.maxWidth < 1200 ? 2 : 3);
                
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Core Analytics', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _titleText)),
                    const SizedBox(height: 24),
                    
                    if (isWide)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 3, child: _FadeSlideIn(delay: 400, child: _buildAccuracyCard(overallAccuracy, totalAttempts))),
                          const SizedBox(width: 24),
                          Expanded(flex: 7, child: _FadeSlideIn(delay: 500, child: _buildSubjectGrid(gridCrossCount))),
                        ],
                      )
                    else
                      Column(
                        children: [
                          _FadeSlideIn(delay: 400, child: _buildAccuracyCard(overallAccuracy, totalAttempts)),
                          const SizedBox(height: 24),
                          _FadeSlideIn(delay: 500, child: _buildSubjectGrid(gridCrossCount)),
                        ],
                      ),
                    
                    const SizedBox(height: 48),
                    Text('Selection Roadmap', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _titleText)),
                    const SizedBox(height: 24),
                    _FadeSlideIn(delay: 600, child: _buildSelectionRoadmap(isMobile)),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _heroStat(String label, String value, int index) {
    return _FadeSlideIn(
      delay: 200 + (index * 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          Text(label, style: TextStyle(color: Colors.white.withAlpha(140), fontSize: 11, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildAccuracyCard(double accuracy, int attempts) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _border, width: 1.5),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(widget.isDark ? 0 : 5), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0.0, end: accuracy == 0 ? 0.05 : accuracy),
                duration: const Duration(seconds: 2),
                curve: Curves.easeOutBack,
                builder: (context, value, child) => SizedBox(
                  width: 120,
                  height: 120,
                  child: CircularProgressIndicator(
                    value: value,
                    strokeWidth: 10,
                    backgroundColor: _accent.withAlpha(20),
                    valueColor: AlwaysStoppedAnimation<Color>(_accent),
                    strokeCap: StrokeCap.round,
                  ),
                ),
              ),
              Column(
                children: [
                  Text('${(accuracy * 100).toInt()}%', 
                      style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Color(0xFF6366F1))),
                  Text('Precision', style: TextStyle(fontSize: 10, color: _subtitleText, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 32),
          Text('Overall Accuracy', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: _titleText)),
          const SizedBox(height: 8),
          Text('Based on $attempts recent exam simulations.', 
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: _subtitleText)),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: widget.onShowHistory,
            style: ElevatedButton.styleFrom(
              backgroundColor: _accent.withAlpha(15),
              foregroundColor: _accent,
              elevation: 0,
              minimumSize: const Size.fromHeight(44),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('View Full Analysis', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildSubjectGrid(int crossAxisCount) {
    final subjects = [
      {'name': 'Quant', 'icon': Icons.calculate_rounded, 'color': const Color(0xFF6366F1)},
      {'name': 'English', 'icon': Icons.translate_rounded, 'color': const Color(0xFF8B5CF6)},
      {'name': 'Reasoning', 'icon': Icons.psychology_rounded, 'color': const Color(0xFF06B6D4)},
      {'name': 'GK/GS', 'icon': Icons.public_rounded, 'color': const Color(0xFF10B981)},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: crossAxisCount == 1 ? 3.2 : 2.2,
      ),
      itemCount: subjects.length,
      itemBuilder: (context, index) {
        final sub = subjects[index];
        final acc = _subjectAccuracy(sub['name'] as String);
        final color = sub['color'] as Color;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: _card,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _border),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withAlpha(20),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(sub['icon'] as IconData, color: color, size: 20),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(sub['name'] as String, 
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: _titleText),
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 4),
                    TweenAnimationBuilder<double>(
                      tween: Tween<double>(begin: 0.0, end: acc == 0 ? 0.05 : acc),
                      duration: const Duration(seconds: 1),
                      builder: (context, val, child) => LinearProgressIndicator(
                        value: val,
                        backgroundColor: color.withAlpha(30),
                        valueColor: AlwaysStoppedAnimation<Color>(color),
                        minHeight: 4,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Text('${(acc * 100).toInt()}%', 
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: color)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSelectionRoadmap(bool isMobile) {
    final steps = [
      {'title': 'Foundation', 'desc': 'Complete modules', 'done': true},
      {'title': 'Practice', 'desc': 'Score 80%+', 'done': false},
      {'title': 'Selection', 'desc': 'Clear cut-off', 'done': false},
    ];

    return isMobile 
      ? Column(
          children: steps.asMap().entries.map((entry) {
            final step = entry.value;
            final isLast = entry.key == steps.length - 1;
            return Row(
              children: [
                Column(
                  children: [
                    Container(
                      width: 40, height: 40,
                      decoration: BoxDecoration(
                        color: step['done'] as bool ? const Color(0xFF10B981) : _ringBg(),
                        shape: BoxShape.circle,
                        border: Border.all(color: step['done'] as bool ? Colors.transparent : _border, width: 2),
                      ),
                      child: Icon(
                        step['done'] as bool ? Icons.check : Icons.circle,
                        color: step['done'] as bool ? Colors.white : _subtitleText,
                        size: 16,
                      ),
                    ),
                    if (!isLast)
                      Container(width: 2, height: 30, color: step['done'] as bool ? const Color(0xFF10B981) : _border),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(step['title'] as String, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: _titleText)),
                      Text(step['desc'] as String, style: TextStyle(fontSize: 11, color: _subtitleText)),
                      if (!isLast) const SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            );
          }).toList(),
        )
      : Row(
      children: steps.asMap().entries.map((entry) {
        final step = entry.value;
        final isLast = entry.key == steps.length - 1;
        
        return Expanded(
          child: Row(
            children: [
              Column(
                children: [
                  _FadeSlideIn(
                    delay: 700 + (entry.key * 100),
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: step['done'] as bool ? const Color(0xFF10B981) : _ringBg(),
                        shape: BoxShape.circle,
                        border: Border.all(color: step['done'] as bool ? Colors.transparent : _border, width: 2),
                      ),
                      child: Icon(
                        step['done'] as bool ? Icons.check : Icons.circle,
                        color: step['done'] as bool ? Colors.white : _subtitleText,
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(step['title'] as String, style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: _titleText)),
                ],
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    height: 2,
                    margin: const EdgeInsets.only(bottom: 28),
                    color: step['done'] as bool ? const Color(0xFF10B981) : _border,
                  ),
                ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Color _ringBg() => widget.isDark ? const Color(0xFF334155) : const Color(0xFFF1F5F9);
}

class _FadeSlideIn extends StatelessWidget {
  const _FadeSlideIn({required this.child, this.delay = 0, this.duration = const Duration(milliseconds: 500)});
  final Widget child;
  final int delay;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: duration,
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - value)),
            child: child,
          ),
        );
      },
      child: FutureBuilder(
        future: Future.delayed(Duration(milliseconds: delay)),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) return child;
          return const Opacity(opacity: 0, child: SizedBox());
        },
      ),
    );
  }
}
