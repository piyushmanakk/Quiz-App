import 'package:flutter/material.dart';
import 'package:quiz/models/user_history.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({
    super.key,
    required this.history,
    required this.onBack,
    required this.isDark,
  });

  final List<QuizAttempt> history;
  final void Function() onBack;
  final bool isDark;

  // ── Color helpers ─────────────────────────────────────────────────
  Color get _card => isDark ? const Color(0xFF1F2937) : Colors.white;
  Color get _border => isDark ? const Color(0xFF374151) : const Color(0xFFE5E7EB);
  Color get _title => isDark ? const Color(0xFFF9FAFB) : const Color(0xFF111827);
  Color get _sub => isDark ? const Color(0xFF9CA3AF) : const Color(0xFF6B7280);
  Color get _barBg => isDark ? const Color(0xFF374151) : const Color(0xFFE5E7EB);
  Color get _ringBg => isDark ? const Color(0xFF374151) : const Color(0xFFE5E7EB);

  // ── Stat helpers ──────────────────────────────────────────────────
  int get _totalAttempts => history.length;
  int get _totalQuestions => history.fold<int>(0, (s, a) => s + a.totalQuestions);
  int get _totalCorrect => history.fold<int>(0, (s, a) => s + a.score);
  double get _overallAccuracy =>
      _totalQuestions == 0 ? 0.0 : _totalCorrect / _totalQuestions;

  String get _bestSubject {
    const subjects = ['Quant', 'English', 'Reasoning', 'GK/GS', 'Computer', 'Hindi'];

    double bestAcc = -1;
    String best = '—';
    for (final s in subjects) {
      final acc = _subjectAccuracy(s);
      if (acc > bestAcc) { bestAcc = acc; best = s; }
    }
    return best;
  }

  double _subjectAccuracy(String subject) {
    if (history.isEmpty) return 0.0;
    final attempts = history.where((a) => a.subject == subject).toList();
    if (attempts.isEmpty) return 0.0;
    final int tq = attempts.fold<int>(0, (s, a) => s + a.totalQuestions);
    final int tc = attempts.fold<int>(0, (s, a) => s + a.score);
    return tq == 0 ? 0.0 : tc / tq;
  }

  int _subjectAttempts(String subject) =>
      history.where((a) => a.subject == subject).length;

  // ── Mini bar chart ──────────────────────────────────────────────
  Widget _buildSubjectBar(String subject, Color color) {
    final acc = _subjectAccuracy(subject);
    final count = _subjectAttempts(subject);
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text('${(acc * 100).toInt()}%',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: color)),
          const SizedBox(height: 6),
          Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Container(
                  width: 28, height: 80,
                  decoration: BoxDecoration(color: _barBg, borderRadius: BorderRadius.circular(6))),
              AnimatedContainer(
                duration: const Duration(milliseconds: 600),
                width: 28,
                height: acc == 0 ? 4 : (acc * 80).clamp(4, 80),
                decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(6)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(subject, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: _sub)),
          Text('$count tests', style: TextStyle(fontSize: 9, color: _sub)),
        ],
      ),
    );
  }

  Widget _buildAccuracyRing(double pct) {
    return SizedBox(
      width: 96, height: 96,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CircularProgressIndicator(
            value: pct == 0 ? 0.02 : pct,
            strokeWidth: 8,
            backgroundColor: _ringBg,
            valueColor: AlwaysStoppedAnimation<Color>(
              pct >= 0.75 ? const Color(0xFF059669) : pct >= 0.5 ? const Color(0xFFD97706) : const Color(0xFFDC2626),
            ),
            strokeCap: StrokeCap.round,
          ),
          Center(
            child: pct == 0
                ? Text('—', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: _sub))
                : Text('${(pct * 100).toInt()}%',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: _title)),
          ),
        ],
      ),
    );
  }

  Widget _statCard(String label, String value, IconData icon, Color color, bool isExpanded) {
    Widget card = Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _border),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(isDark ? 30 : 4), blurRadius: 8, offset: const Offset(0, 3))],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: color.withAlpha(isDark ? 40 : 20), borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, 
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color),
                  maxLines: 1, overflow: TextOverflow.ellipsis),
                Text(label, style: TextStyle(fontSize: 10, color: _sub, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
    return isExpanded ? Expanded(child: card) : card;
  }

  Widget _buildAttemptCard(QuizAttempt a) {
    final pct = a.totalQuestions > 0 ? a.score / a.totalQuestions : 0.0;
    final isMock = a.mode == 'mock';

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _border),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(isDark ? 30 : 4), blurRadius: 8, offset: const Offset(0, 3))],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(a.subject, style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: _title)),
                      const SizedBox(height: 2),
                      Text('${a.difficulty} level  •  ${a.date}', style: TextStyle(fontSize: 11, color: _sub)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                  decoration: BoxDecoration(
                      color: isMock
                          ? (isDark ? const Color(0xFF2E1065) : const Color(0xFFEDE9FE))
                          : (isDark ? const Color(0xFF1E3A5F) : const Color(0xFFEFF6FF)),
                      borderRadius: BorderRadius.circular(12)),
                  child: Text(
                    isMock ? '📋 Mock' : '📚 Practice',
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600,
                        color: isMock ? const Color(0xFF7C3AED) : const Color(0xFF1D4ED8)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Text('Score: ${a.score}/${a.totalQuestions}',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: _title)),
                const Spacer(),
                Text('${(pct * 100).toInt()}%',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w900, color: const Color(0xFF1D4ED8))),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: pct,
                minHeight: 6,
                backgroundColor: _border,
                valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF1D4ED8)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasHistory = history.isNotEmpty;
    const subjects = ['Quant', 'English', 'Reasoning', 'GK/GS', 'Computer', 'Hindi'];
    const subjectColors = [
      Color(0xFF1D4ED8),
      Color(0xFF7C3AED),
      Color(0xFF0891B2),
      Color(0xFF059669),
      Color(0xFFEA580C),
      Color(0xFFDB2777),
    ];


    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 800;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: EdgeInsets.all(isMobile ? 20 : 36),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Analytics',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: _title, letterSpacing: -0.5)),
            const SizedBox(height: 6),
            Text('Your complete performance breakdown.',
                style: TextStyle(fontSize: 14, color: _sub)),
            const SizedBox(height: 28),

            if (!hasHistory)
              Center(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(48),
                  decoration: BoxDecoration(
                      color: _card,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: _border)),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.bar_chart, size: 56, color: _sub),
                      const SizedBox(height: 16),
                      Text('No data yet', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: _title)),
                      const SizedBox(height: 6),
                      Text('Complete a practice or mock test to see analytics.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 14, color: _sub)),
                    ],
                  ),
                ),
              )
            else ...[
              // Stats
              if (isMobile)
                GridView.count(
                  crossAxisCount: screenWidth < 500 ? 1 : 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 2.8,
                  children: [
                    _statCard('Attempts', '$_totalAttempts', Icons.quiz_outlined, const Color(0xFF1D4ED8), false),
                    _statCard('Questions', '$_totalQuestions', Icons.help_outline, const Color(0xFF7C3AED), false),
                    _statCard('Correct', '$_totalCorrect', Icons.check_circle_outline, const Color(0xFF059669), false),
                    _statCard('Best Sub', _bestSubject, Icons.emoji_events_outlined, const Color(0xFFD97706), false),
                  ],
                )
              else
                Row(
                  children: [
                    _statCard('Total Attempts', '$_totalAttempts', Icons.quiz_outlined, const Color(0xFF1D4ED8), true),
                    const SizedBox(width: 14),
                    _statCard('Questions Answered', '$_totalQuestions', Icons.help_outline, const Color(0xFF7C3AED), true),
                    const SizedBox(width: 14),
                    _statCard('Correct Answers', '$_totalCorrect', Icons.check_circle_outline, const Color(0xFF059669), true),
                    const SizedBox(width: 14),
                    _statCard('Best Subject', _bestSubject, Icons.emoji_events_outlined, const Color(0xFFD97706), true),
                  ],
                ),
              const SizedBox(height: 24),

              // Charts
              if (isMobile)
                Column(
                  children: [
                    _buildChartContainer(
                      child: Column(
                        children: [
                          Text('Overall Accuracy', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: _title)),
                          const SizedBox(height: 20),
                          _buildAccuracyRing(_overallAccuracy),
                          const SizedBox(height: 16),
                          _accuracyText(_overallAccuracy),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildChartContainer(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Subject-wise Accuracy', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: _title)),
                          const SizedBox(height: 20),
                          SizedBox(
                            height: 160,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: List.generate(subjects.length,
                                  (i) => _buildSubjectBar(subjects[i], subjectColors[i])),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              else
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 220,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: _card, borderRadius: BorderRadius.circular(16), border: Border.all(color: _border),
                        boxShadow: [BoxShadow(color: Colors.black.withAlpha(isDark ? 30 : 4), blurRadius: 8, offset: const Offset(0, 3))],
                      ),
                      child: Column(
                        children: [
                          Text('Overall Accuracy', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: _title)),
                          const SizedBox(height: 20),
                          _buildAccuracyRing(_overallAccuracy),
                          const SizedBox(height: 16),
                          _accuracyText(_overallAccuracy),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildChartContainer(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Subject-wise Accuracy', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: _title)),
                            const SizedBox(height: 20),
                            SizedBox(
                              height: 160,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: List.generate(subjects.length,
                                    (i) => _buildSubjectBar(subjects[i], subjectColors[i])),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: 28),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Attempt History', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: _title)),
                  Text('${history.length} records', style: TextStyle(fontSize: 12, color: _sub, fontWeight: FontWeight.w500)),
                ],
              ),
              const SizedBox(height: 14),
              ...history.map(_buildAttemptCard),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildChartContainer({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: _card, borderRadius: BorderRadius.circular(16), border: Border.all(color: _border),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(isDark ? 30 : 4), blurRadius: 8, offset: const Offset(0, 3))],
      ),
      child: child,
    );
  }

  Widget _accuracyText(double acc) {
    return Text(
      acc >= 0.75 ? '🎉 Excellent' : acc >= 0.5 ? '📈 Getting Better' : '💪 Keep Practicing',
      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: _sub),
    );
  }
}
