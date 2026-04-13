import 'package:flutter/material.dart';
import 'package:quiz/models/user_history.dart';

class PracticeScreen extends StatefulWidget {
  const PracticeScreen({
    required this.startPractice,
    required this.history,
    required this.isDark,
    super.key,
  });

  final void Function(String subject, String difficulty, int count) startPractice;
  final List<QuizAttempt> history;
  final bool isDark;


  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  String _selectedDifficulty = 'Mixed';
  int _selectedCount = 10;

  Color get _card => widget.isDark ? const Color(0xFF1E293B) : Colors.white;
  Color get _border => widget.isDark ? const Color(0xFF334155) : const Color(0xFFE5E7EB);
  Color get _title => widget.isDark ? const Color(0xFFF1F5F9) : const Color(0xFF111827);
  Color get _sub => widget.isDark ? const Color(0xFF94A3B8) : const Color(0xFF4B5563);
  Color get _label => widget.isDark ? const Color(0xFF64748B) : const Color(0xFF374151);

  static const List<Map<String, Object>> _subjects = [
    {
      'name': 'Reasoning',
      'icon': Icons.psychology,
      'color': Color(0xFF0891B2),
      'bg': Color(0xFFECFEFF),
      'desc': 'Analogies, Series, Coding, Blood Relations, Direction',
    },
    {
      'name': 'Quant',
      'icon': Icons.calculate,
      'color': Color(0xFF1D4ED8),
      'bg': Color(0xFFEFF6FF),
      'desc': 'Arithmetic, Algebra, Geometry, Data Interpretation, Number System',
    },
    {
      'name': 'English',
      'icon': Icons.menu_book,
      'color': Color(0xFF7C3AED),
      'bg': Color(0xFFF5F3FF),
      'desc': 'Synonyms, Antonyms, Comprehension, Grammar, Vocabulary',
    },
    {
      'name': 'GK/GS',
      'icon': Icons.public,
      'color': Color(0xFF059669),
      'bg': Color(0xFFF0FDF4),
      'desc': 'History, Geography, Polity, Science & Technology, Current Affairs',
    },
    {
      'name': 'Computer',
      'icon': Icons.laptop_mac_rounded,
      'color': Color(0xFFEA580C),
      'bg': Color(0xFFFFF7ED),
      'desc': 'Networking, Hardware, MS Office, SQL, Operating Systems',
    },
    {
      'name': 'Hindi',
      'icon': Icons.translate_rounded,
      'color': Color(0xFFDB2777),
      'bg': Color(0xFFFDF2F8),
      'desc': 'व्याकरण, संज्ञा, संधि, समास, अलंकार, साहित्य दर्शन',
    },
  ];


  int _timingPerQuestion(String difficulty) {
    switch (difficulty) {
      case 'Easy': return 60;
      case 'Moderate': return 45;
      case 'Hard': return 30;
      default: return 50; // Mixed
    }
  }


  int _attemptCount(String subject) =>
      widget.history.where((a) => a.subject == subject).length;

  double _accuracy(String subject) {
    if (widget.history.isEmpty) return -1.0;
    final attempts = widget.history.where((a) => a.subject == subject).toList();
    if (attempts.isEmpty) return -1.0;
    final int totalQ = attempts.fold<int>(0, (s, a) => s + a.totalQuestions);
    final int totalC = attempts.fold<int>(0, (s, a) => s + a.score);
    return totalQ == 0 ? 0.0 : totalC / totalQ;
  }

  Widget _buildDifficultyChip(String label, Color activeColor) {
    final isActive = _selectedDifficulty == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedDifficulty = label),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: isActive ? activeColor : (widget.isDark ? const Color(0xFF334155) : const Color(0xFFF3F4F6)),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isActive ? activeColor : _border),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: isActive ? Colors.white : _sub,
          ),
        ),

      ),
    );
  }

  Widget _buildCountChip(int count) {
    final isActive = _selectedCount == count;
    return GestureDetector(
      onTap: () => setState(() => _selectedCount = count),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: 44,
        height: 36,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF1D4ED8) : (widget.isDark ? const Color(0xFF334155) : const Color(0xFFF3F4F6)),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: isActive ? const Color(0xFF1D4ED8) : _border),
        ),
        child: Text(
          '$count',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isActive ? Colors.white : _sub,
          ),
        ),

      ),
    );
  }

  Widget _buildSubjectCard(Map<String, Object> subject, bool isMobile) {
    final name = subject['name'] as String;
    final icon = subject['icon'] as IconData;
    final color = subject['color'] as Color;
    final bg = subject['bg'] as Color;
    final desc = subject['desc'] as String;
    final acc = _accuracy(name);
    final attempts = _attemptCount(name);
    final timing = _timingPerQuestion(_selectedDifficulty);
    final totalSecs = _selectedCount * timing;
    final mins = totalSecs ~/ 60;
    final secs = totalSecs % 60;
    final timeLabel = mins > 0 ? '${mins}m ${secs > 0 ? '${secs}s' : ''}' : '${secs}s';

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _border),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(widget.isDark ? 20 : 5), blurRadius: 10, offset: const Offset(0, 4))],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Container(
            padding: EdgeInsets.all(isMobile ? 16 : 24),
            decoration: BoxDecoration(
              color: widget.isDark ? color.withAlpha(20) : bg,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(color: color.withAlpha(25), borderRadius: BorderRadius.circular(10)),
                      child: Icon(icon, color: color, size: 24),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(name, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: widget.isDark ? color.withAlpha(220) : color)),
                          const SizedBox(height: 1),
                          if (!isMobile)
                            Text(desc, style: TextStyle(fontSize: 12, color: _sub), maxLines: 2, overflow: TextOverflow.ellipsis),

                        ],
                      ),
                    ),
                    if (acc >= 0)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: acc >= 0.75 ? const Color(0xFFDCFCE7) : acc >= 0.5 ? const Color(0xFFFEF9C3) : const Color(0xFFFEE2E2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text('${(acc * 100).toInt()}%',
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700,
                            color: acc >= 0.75 ? const Color(0xFF166534) : acc >= 0.5 ? const Color(0xFF92400E) : const Color(0xFF991B1B)),
                        ),
                      ),
                  ],
                ),
                if (isMobile) ...[
                  const SizedBox(height: 10),
                  Text(desc, style: TextStyle(fontSize: 11, color: _sub), maxLines: 2, overflow: TextOverflow.ellipsis),
                ],

              ],
            ),
          ),

          // Stats + Start button
          Padding(
            padding: EdgeInsets.all(isMobile ? 16 : 24),
            child: isMobile 
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _infoChip(Icons.quiz_outlined, '$_selectedCount Qs', color),
                        _infoChip(Icons.timer_outlined, timeLabel, color),
                        _infoChip(Icons.history, '$attempts Done', color),
                      ],
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () => widget.startPractice(name, _selectedDifficulty, _selectedCount),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: color,
                        foregroundColor: Colors.white,
                        minimumSize: const Size.fromHeight(48),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: const Text('Start Practice', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                    ),
                  ],
                )
              : Row(
                  children: [
                    _infoChip(Icons.quiz_outlined, '$_selectedCount Questions', color),
                    const SizedBox(width: 10),
                    _infoChip(Icons.timer_outlined, timeLabel, color),
                    const SizedBox(width: 10),
                    _infoChip(Icons.history, '$attempts Done', color),
                    const Spacer(),
                    ElevatedButton.icon(
                      onPressed: () => widget.startPractice(name, _selectedDifficulty, _selectedCount),
                      icon: const Icon(Icons.play_arrow_rounded, size: 18),
                      label: const Text('Start Practice'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: color,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ],
                ),
          ),
        ],
      ),
    );
  }

  Widget _infoChip(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withAlpha(15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 5),
          Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: color)),
        ],
      ),
    );
  }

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
            // Header
            Text('Sectional Practice',
                style: TextStyle(fontSize: isMobile ? 22 : 26, fontWeight: FontWeight.bold, color: _title, letterSpacing: -0.5)),
            const SizedBox(height: 6),
            Text('Choose a section and customize your practice session.',
                style: TextStyle(fontSize: 13, color: _sub)),
            const SizedBox(height: 32),


            // Settings panel
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: _card,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: _border),
                boxShadow: [BoxShadow(color: Colors.black.withAlpha(widget.isDark ? 20 : 4), blurRadius: 8, offset: const Offset(0, 3))],
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Session Settings',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: _title)),
                  const SizedBox(height: 16),

                  Wrap(
                    spacing: 32,
                    runSpacing: 24,
                    crossAxisAlignment: WrapCrossAlignment.start,
                    children: [
                      // Difficulty
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Difficulty', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: _label)),

                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              _buildDifficultyChip('Easy', const Color(0xFF059669)),
                              _buildDifficultyChip('Moderate', const Color(0xFFD97706)),
                              _buildDifficultyChip('Hard', const Color(0xFFDC2626)),
                              _buildDifficultyChip('Mixed', const Color(0xFF1D4ED8)),
                            ],
                          ),
                        ],
                      ),

                      // Question count
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('No. of Questions', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: _label)),

                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [10, 15, 20, 25].map((c) => _buildCountChip(c)).toList(),
                          ),
                        ],
                      ),

                      // Timing info
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Time / Question', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: _label)),

                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1D4ED8).withAlpha(20),
                              borderRadius: BorderRadius.circular(8),
                            ),

                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.timer, size: 16, color: Color(0xFF1D4ED8)),
                                const SizedBox(width: 8),
                                Text(
                                  '${_timingPerQuestion(_selectedDifficulty)}s  •  $_selectedDifficulty',
                                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF1D4ED8)),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            Text('Choose a Section',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: _title)),

            const SizedBox(height: 16),

            // Subject cards
            ..._subjects.map((s) => _buildSubjectCard(s, isMobile)),
          ],
        ),
      ),
    );
  }
}
