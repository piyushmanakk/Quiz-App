import 'package:flutter/material.dart';
import 'package:quiz/models/user_history.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({
    super.key,
    required this.abandonedAttempts,
    required this.onDelete,
    required this.isDark,
  });

  final List<AbandonedAttempt> abandonedAttempts;
  final void Function(int index) onDelete;
  final bool isDark;

  // ── Color helpers ─────────────────────────────────────────────────
  Color get _card => isDark ? const Color(0xFF1F2937) : Colors.white;
  Color get _border => isDark ? const Color(0xFF374151) : const Color(0xFFE5E7EB);
  Color get _title => isDark ? const Color(0xFFF9FAFB) : const Color(0xFF111827);
  Color get _sub => isDark ? const Color(0xFF9CA3AF) : const Color(0xFF6B7280);
  Color get _barBg => isDark ? const Color(0xFF374151) : const Color(0xFFE5E7EB);
  Color get _infoBg => isDark ? const Color(0xFF1E3A5F) : const Color(0xFFEFF6FF);
  Color get _infoBorder => isDark ? const Color(0xFF1D4ED8) : const Color(0xFFBFDBFE);
  Color get _infoText => isDark ? const Color(0xFF93C5FD) : const Color(0xFF1E40AF);
  Color get _warnBg => isDark ? const Color(0xFF422006) : const Color(0xFFFEF9C3);
  Color get _warnText => const Color(0xFF92400E);

  static const Map<String, Color> _subjectColors = {
    'Quant': Color(0xFF1D4ED8),
    'English': Color(0xFF7C3AED),
    'Reasoning': Color(0xFF0891B2),
    'GK/GS': Color(0xFF059669),
  };

  static const Map<String, IconData> _subjectIcons = {
    'Quant': Icons.calculate,
    'English': Icons.menu_book,
    'Reasoning': Icons.psychology,
    'GK/GS': Icons.public,
  };

  Color _colorFor(String subject) => _subjectColors[subject] ?? const Color(0xFF1D4ED8);
  IconData _iconFor(String subject) => _subjectIcons[subject] ?? Icons.quiz_outlined;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 700;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: EdgeInsets.all(isMobile ? 20 : 36),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Bookmarks',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: _title, letterSpacing: -0.5)),
            const SizedBox(height: 6),
            Text('Quizzes you quit midway are saved here automatically.',
                style: TextStyle(fontSize: 14, color: _sub)),
            const SizedBox(height: 12),

            // Info banner
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: _infoBg,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: _infoBorder),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, size: 16, color: _infoText),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'When you quit a quiz before finishing, it is saved here so you can track your incomplete sessions.',
                      style: TextStyle(fontSize: 12, color: _infoText, fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            if (abandonedAttempts.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 60),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(28),
                        decoration: BoxDecoration(
                            color: isDark ? const Color(0xFF1E3A5F) : const Color(0xFFEFF6FF),
                            shape: BoxShape.circle),
                        child: const Icon(Icons.bookmark_border, size: 48, color: Color(0xFF1D4ED8)),
                      ),
                      const SizedBox(height: 20),
                      Text('No Abandoned Tests',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: _title)),
                      const SizedBox(height: 8),
                      Text(
                        'Complete your quizzes, or use the Quit button\nin a test to save it here.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 14, color: _sub, height: 1.6),
                      ),
                    ],
                  ),
                ),
              )
            else ...[
              Row(
                children: [
                  Text('${abandonedAttempts.length} Incomplete Session${abandonedAttempts.length == 1 ? '' : 's'}',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: _title)),
                ],
              ),
              const SizedBox(height: 14),
              ...List.generate(abandonedAttempts.length, (i) {
                final a = abandonedAttempts[i];
                final color = _colorFor(a.subject);
                final icon = _iconFor(a.subject);
                final progress = a.totalQuestions > 0 ? a.answeredQuestions / a.totalQuestions : 0.0;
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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(color: color.withAlpha(isDark ? 40 : 20), borderRadius: BorderRadius.circular(10)),
                              child: Icon(icon, color: color, size: 20),
                            ),
                            const SizedBox(width: 14),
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
                            const SizedBox(width: 6),
                            IconButton(
                              tooltip: 'Remove',
                              onPressed: () => onDelete(i),
                              icon: const Icon(Icons.delete_outline, color: Color(0xFFDC2626), size: 18),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),

                        Row(
                          children: [
                            Icon(Icons.quiz_outlined, size: 13, color: _sub),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text('${a.answeredQuestions} / ${a.totalQuestions} questions answered',
                                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: _title)),
                            ),
                            Text('${(progress * 100).toInt()}%',
                                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: color)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: progress,
                            backgroundColor: _barBg,
                            valueColor: AlwaysStoppedAnimation<Color>(color.withAlpha(180)),
                            minHeight: 6,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(color: _warnBg, borderRadius: BorderRadius.circular(8)),
                          child: Row(
                            children: [
                              Icon(Icons.warning_amber_rounded, size: 14, color: _warnText),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'This session was not completed.',
                                  style: TextStyle(fontSize: 11, color: _warnText, fontWeight: FontWeight.w500),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ],
        ),
      ),
    );
  }
}
