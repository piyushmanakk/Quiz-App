import 'package:flutter/material.dart';

class MockTestScreen extends StatelessWidget {
  const MockTestScreen({required this.startMockTest, required this.isDark, super.key});

  final void Function(String examName, int questions, int totalSeconds) startMockTest;
  final bool isDark;

  Color get _card => isDark ? const Color(0xFF1F2937) : Colors.white;
  Color get _border => isDark ? const Color(0xFF374151) : const Color(0xFFE5E7EB);
  Color get _title => isDark ? const Color(0xFFF9FAFB) : const Color(0xFF111827);
  Color get _sub => isDark ? const Color(0xFF9CA3AF) : const Color(0xFF6B7280);
  Color get _warnBg => isDark ? const Color(0xFF422006) : const Color(0xFFFEF9C3);
  Color get _warnBorder => isDark ? const Color(0xFF854D0E) : const Color(0xFFFDE68A);
  Color get _warnText => const Color(0xFF92400E);

  static const _examCategories = [
    {
      'category': 'SSC Exams',
      'icon': Icons.account_balance,
      'color': Color(0xFF1D4ED8),
      'bg': Color(0xFFEFF6FF),
      'exams': [
        {
          'name': 'SSC CGL Pre',
          'fullName': 'Staff Selection Commission – Combined Graduate Level (Tier-I)',
          'questions': 100,
          'minutes': 60,
          'negative': '-0.5',
          'sections': [
            {'name': 'Reasoning', 'q': 25, 'color': Color(0xFF0891B2)},
            {'name': 'Quant', 'q': 25, 'color': Color(0xFF1D4ED8)},
            {'name': 'English', 'q': 25, 'color': Color(0xFF7C3AED)},
            {'name': 'GK/GS', 'q': 25, 'color': Color(0xFF059669)},
          ],
        },
        {
          'name': 'SSC CHSL',
          'fullName': 'SSC – Combined Higher Secondary Level (Tier-I)',
          'questions': 100,
          'minutes': 60,
          'negative': '-0.5',
          'sections': [
            {'name': 'Reasoning', 'q': 25, 'color': Color(0xFF0891B2)},
            {'name': 'Quant', 'q': 25, 'color': Color(0xFF1D4ED8)},
            {'name': 'English', 'q': 25, 'color': Color(0xFF7C3AED)},
            {'name': 'GK/GS', 'q': 25, 'color': Color(0xFF059669)},
          ],
        },
        {
          'name': 'SSC CPO SI',
          'fullName': 'SSC – Central Police Organization (Sub-Inspector)',
          'questions': 200,
          'minutes': 120,
          'negative': '-0.25',
          'sections': [
            {'name': 'Reasoning', 'q': 50, 'color': Color(0xFF0891B2)},
            {'name': 'GK/GS', 'q': 50, 'color': Color(0xFF059669)},
            {'name': 'Quant', 'q': 50, 'color': Color(0xFF1D4ED8)},
            {'name': 'English', 'q': 50, 'color': Color(0xFF7C3AED)},
          ],
        },
        {
          'name': 'SSC MTS',
          'fullName': 'SSC – Multi Tasking Staff (Paper-I)',
          'questions': 90,
          'minutes': 90,
          'negative': '-1',
          'sections': [
            {'name': 'Reasoning', 'q': 30, 'color': Color(0xFF0891B2)},
            {'name': 'Quant', 'q': 30, 'color': Color(0xFF1D4ED8)},
            {'name': 'English', 'q': 15, 'color': Color(0xFF7C3AED)},
            {'name': 'GK/GS', 'q': 15, 'color': Color(0xFF059669)},
          ],
        },
        {
          'name': 'SSC GD Constable',
          'fullName': 'SSC – General Duty Constable Examination',
          'questions': 80,
          'minutes': 60,
          'negative': '-0.5',
          'sections': [
            {'name': 'Reasoning', 'q': 20, 'color': Color(0xFF0891B2)},
            {'name': 'GK/GS', 'q': 20, 'color': Color(0xFF059669)},
            {'name': 'Quant', 'q': 20, 'color': Color(0xFF1D4ED8)},
            {'name': 'English', 'q': 20, 'color': Color(0xFF7C3AED)},
          ],
        },
        {
          'name': 'SSC Stenographer',
          'fullName': 'SSC – Stenographer Grade C & D Examination',
          'questions': 200,
          'minutes': 120,
          'negative': '-0.25',
          'sections': [
            {'name': 'GK/GS', 'q': 50, 'color': Color(0xFF059669)},
            {'name': 'Reasoning', 'q': 50, 'color': Color(0xFF0891B2)},
            {'name': 'English', 'q': 100, 'color': Color(0xFF7C3AED)},
          ],
        },
      ],
    },
    {
      'category': 'Banking Exams',
      'icon': Icons.savings,
      'color': Color(0xFF7C3AED),
      'bg': Color(0xFFF5F3FF),
      'exams': [
        {
          'name': 'SBI PO Pre',
          'fullName': 'State Bank of India – PO Preliminary Examination',
          'questions': 100,
          'minutes': 60,
          'negative': '-0.25',
          'sections': [
            {'name': 'English', 'q': 30, 'color': Color(0xFF7C3AED)},
            {'name': 'Quant', 'q': 35, 'color': Color(0xFF1D4ED8)},
            {'name': 'Reasoning', 'q': 35, 'color': Color(0xFF0891B2)},
          ],
        },
        {
          'name': 'SBI Clerk Pre',
          'fullName': 'State Bank of India – Junior Associate (Clerk) Pre',
          'questions': 100,
          'minutes': 60,
          'negative': '-0.25',
          'sections': [
            {'name': 'English', 'q': 30, 'color': Color(0xFF7C3AED)},
            {'name': 'Quant', 'q': 35, 'color': Color(0xFF1D4ED8)},
            {'name': 'Reasoning', 'q': 35, 'color': Color(0xFF0891B2)},
          ],
        },
        {
          'name': 'IBPS PO Pre',
          'fullName': 'Institute of Banking Personnel Selection – PO Preliminary',
          'questions': 100,
          'minutes': 60,
          'negative': '-0.25',
          'sections': [
            {'name': 'Reasoning', 'q': 35, 'color': Color(0xFF0891B2)},
            {'name': 'English', 'q': 30, 'color': Color(0xFF7C3AED)},
            {'name': 'Quant', 'q': 35, 'color': Color(0xFF1D4ED8)},
          ],
        },
        {
          'name': 'IBPS Clerk Pre',
          'fullName': 'Institute of Banking Personnel Selection – Clerk Preliminary',
          'questions': 100,
          'minutes': 60,
          'negative': '-0.25',
          'sections': [
            {'name': 'English', 'q': 30, 'color': Color(0xFF7C3AED)},
            {'name': 'Quant', 'q': 35, 'color': Color(0xFF1D4ED8)},
            {'name': 'Reasoning', 'q': 35, 'color': Color(0xFF0891B2)},
          ],
        },
        {
          'name': 'IBPS RRB PO',
          'fullName': 'IBPS – Regional Rural Bank (Officer Scale-I)',
          'questions': 80,
          'minutes': 45,
          'negative': '-0.25',
          'sections': [
            {'name': 'Reasoning', 'q': 40, 'color': Color(0xFF0891B2)},
            {'name': 'Quant', 'q': 40, 'color': Color(0xFF1D4ED8)},
          ],
        },
        {
          'name': 'IBPS RRB Clerk',
          'fullName': 'IBPS – Regional Rural Bank (Office Assistant)',
          'questions': 80,
          'minutes': 45,
          'negative': '-0.25',
          'sections': [
            {'name': 'Reasoning', 'q': 40, 'color': Color(0xFF0891B2)},
            {'name': 'Quant', 'q': 40, 'color': Color(0xFF1D4ED8)},
          ],
        },
        {
          'name': 'RBI Assistant',
          'fullName': 'Reserve Bank of India – Assistant Preliminary',
          'questions': 100,
          'minutes': 60,
          'negative': '-0.25',
          'sections': [
            {'name': 'English', 'q': 30, 'color': Color(0xFF7C3AED)},
            {'name': 'Quant', 'q': 35, 'color': Color(0xFF1D4ED8)},
            {'name': 'Reasoning', 'q': 35, 'color': Color(0xFF0891B2)},
          ],
        },
      ],
    },
    {
      'category': 'Railway Exams',
      'icon': Icons.train,
      'color': Color(0xFF059669),
      'bg': Color(0xFFF0FDF4),
      'exams': [
        {
          'name': 'RRB NTPC CBT-I',
          'fullName': 'Railway Recruitment Board – NTPC Stage I',
          'questions': 100,
          'minutes': 90,
          'negative': '-1/3',
          'sections': [
            {'name': 'GK/GS', 'q': 40, 'color': Color(0xFF059669)},
            {'name': 'Quant', 'q': 30, 'color': Color(0xFF1D4ED8)},
            {'name': 'Reasoning', 'q': 30, 'color': Color(0xFF0891B2)},
          ],
        },
        {
          'name': 'RRB Group-D',
          'fullName': 'Railway Recruitment Board – Level 1 Exam',
          'questions': 100,
          'minutes': 90,
          'negative': '-1/3',
          'sections': [
            {'name': 'GK/GS', 'q': 25, 'color': Color(0xFF059669)},
            {'name': 'Quant', 'q': 25, 'color': Color(0xFF1D4ED8)},
            {'name': 'Reasoning', 'q': 30, 'color': Color(0xFF0891B2)},
            {'name': 'English', 'q': 20, 'color': Color(0xFF7C3AED)},
          ],
        },
        {
          'name': 'RRB ALP CBT-I',
          'fullName': 'Railway Recruitment Board – Assistant Loco Pilot',
          'questions': 75,
          'minutes': 60,
          'negative': '-1/3',
          'sections': [
            {'name': 'Quant', 'q': 20, 'color': Color(0xFF1D4ED8)},
            {'name': 'Reasoning', 'q': 25, 'color': Color(0xFF0891B2)},
            {'name': 'GK/GS', 'q': 30, 'color': Color(0xFF059669)},
          ],
        },
        {
          'name': 'RPF SI',
          'fullName': 'Railway Protection Force – Sub Inspector Exam',
          'questions': 120,
          'minutes': 90,
          'negative': '-1/3',
          'sections': [
            {'name': 'GK/GS', 'q': 50, 'color': Color(0xFF059669)},
            {'name': 'Quant', 'q': 35, 'color': Color(0xFF1D4ED8)},
            {'name': 'Reasoning', 'q': 35, 'color': Color(0xFF0891B2)},
          ],
        },
        {
          'name': 'RPF Constable',
          'fullName': 'Railway Protection Force – Constable Exam',
          'questions': 120,
          'minutes': 90,
          'negative': '-1/3',
          'sections': [
            {'name': 'GK/GS', 'q': 50, 'color': Color(0xFF059669)},
            {'name': 'Quant', 'q': 35, 'color': Color(0xFF1D4ED8)},
            {'name': 'Reasoning', 'q': 35, 'color': Color(0xFF0891B2)},
          ],
        },
        {
          'name': 'RRB JE Stage-I',
          'fullName': 'Railway Recruitment Board – Junior Engineer CBT-I',
          'questions': 100,
          'minutes': 90,
          'negative': '-1/3',
          'sections': [
            {'name': 'Quant', 'q': 30, 'color': Color(0xFF1D4ED8)},
            {'name': 'Reasoning', 'q': 25, 'color': Color(0xFF0891B2)},
            {'name': 'GK/GS', 'q': 30, 'color': Color(0xFF059669)},
            {'name': 'English', 'q': 15, 'color': Color(0xFF7C3AED)},
          ],
        },
      ],
    },
  ];

  Widget _buildSectionPill(Map<String, Object> sec) {
    return Container(
      margin: const EdgeInsets.only(right: 6, bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: (sec['color'] as Color).withAlpha(18),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: (sec['color'] as Color).withAlpha(50)),
      ),
      child: Text(
        '${sec['name']}  ${sec['q']}Q',
        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: sec['color'] as Color),
      ),
    );
  }

  Widget _buildExamCard(Map<String, Object> exam, Color categoryColor, void Function(String, int, int) onStart) {
    final name = exam['name'] as String;
    final fullName = exam['fullName'] as String;
    final questions = exam['questions'] as int;
    final minutes = exam['minutes'] as int;
    final negative = exam['negative'] as String;
    final sections = exam['sections'] as List<Map<String, Object>>;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _border),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(isDark ? 30 : 4), blurRadius: 8, offset: const Offset(0, 3))],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left: exam info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name,
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: _title)),
                  const SizedBox(height: 3),
                  Text(fullName,
                      style: TextStyle(fontSize: 11, color: _sub),
                      maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 12),

                  // Stats row
                  Row(
                    children: [
                      _statBadge(Icons.quiz_outlined, '$questions Questions', isDark ? const Color(0xFFD1D5DB) : const Color(0xFF111827)),
                      const SizedBox(width: 8),
                      _statBadge(Icons.timer_outlined, '$minutes Minutes', categoryColor),
                      const SizedBox(width: 8),
                      _statBadge(Icons.remove_circle_outline, 'Neg: $negative', const Color(0xFFDC2626)),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Section pills
                  Wrap(
                    children: sections.map((s) => _buildSectionPill(s)).toList(),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 20),

            // Right: Start button
            Column(
              children: [
                const SizedBox(height: 4),
                ElevatedButton.icon(
                  onPressed: () => onStart(name, questions, minutes * 60),
                  icon: const Icon(Icons.play_arrow_rounded, size: 18),
                  label: const Text('Attempt Now'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: categoryColor,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    textStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(height: 6),
                Text('$minutes min  •  $questions Q',
                    style: const TextStyle(fontSize: 10, color: Color(0xFF9CA3AF), fontWeight: FontWeight.w500)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _statBadge(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: color.withAlpha(12),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(label, style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(36),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Text('Full-Length Mock Tests',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: _title, letterSpacing: -0.5)),
            const SizedBox(height: 6),
            Text('Simulate real exam conditions. Timed, full-length tests with negative marking.',
                style: TextStyle(fontSize: 14, color: _sub)),
            const SizedBox(height: 8),

            // Info banner
            Container(
              margin: const EdgeInsets.only(top: 12, bottom: 28),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: _warnBg,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: _warnBorder),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, size: 16, color: _warnText),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Each mock test follows the real exam pattern. The timer starts immediately after you click "Attempt Now".',
                      style: TextStyle(fontSize: 12, color: _warnText, fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ),

            // Exam categories
            ..._examCategories.map((cat) {
              final category = cat['category'] as String;
              final icon = cat['icon'] as IconData;
              final color = cat['color'] as Color;
              final bg = cat['bg'] as Color;
              final exams = cat['exams'] as List<Map<String, Object>>;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category header
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                    decoration: BoxDecoration(
                      color: bg,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Icon(icon, color: color, size: 20),
                        const SizedBox(width: 10),
                        Text(category,
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color)),
                        const SizedBox(width: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: color.withAlpha(25),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text('${exams.length} Tests',
                              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: color)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  ...exams.map((e) => _buildExamCard(e, color, startMockTest)),
                  const SizedBox(height: 20),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}
