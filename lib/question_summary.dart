import 'package:flutter/material.dart';

class QuestionSummary extends StatelessWidget {
  const QuestionSummary({required this.summaryData, super.key});

  final List<Map<String, Object>> summaryData;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: summaryData.length,
      itemBuilder: (ctx, index) {
        final data = summaryData[index];
        final isCorrect = data['user_answer'] == data['correct_answer'];
        
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE5E7EB)),
            boxShadow: [BoxShadow(color: Colors.black.withAlpha(2), blurRadius: 4, offset: const Offset(0, 2))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isCorrect ? const Color(0xFF10B981) : const Color(0xFFEF4444),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      ((data['question_index'] as int) + 1).toString(),
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      data['question'] as String,
                      style: const TextStyle(color: Color(0xFF111827), fontSize: 15, fontWeight: FontWeight.w500, height: 1.5),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: isCorrect ? const Color(0xFFD1FAE5) : const Color(0xFFFEE2E2),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: isCorrect ? const Color(0xFF10B981).withAlpha(100) : const Color(0xFFEF4444).withAlpha(100)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        data['user_answer'] as String,
                        style: TextStyle(color: isCorrect ? const Color(0xFF065F46) : const Color(0xFF991B1B), fontSize: 14, fontWeight: FontWeight.w600),
                      )
                    ),
                    Icon(isCorrect ? Icons.check_circle : Icons.cancel, color: isCorrect ? const Color(0xFF10B981) : const Color(0xFFEF4444), size: 18),
                  ],
                ),
              ),
              
              if (!isCorrect) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFE5E7EB)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          data['correct_answer'] as String,
                          style: const TextStyle(color: Color(0xFF4B5563), fontSize: 14),
                        )
                      ),
                      const Icon(Icons.check_circle_outline, color: Color(0xFF10B981), size: 18),
                    ],
                  ),
                ),
              ]
            ],
          ),
        );
      },
    );
  }
}
