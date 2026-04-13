import 'package:flutter/material.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  Widget _buildFaq(String q, String a) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: ExpansionTile(
        title: Text(q, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF111827))),
        iconColor: const Color(0xFF1D4ED8),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(a, style: const TextStyle(fontSize: 13, color: Color(0xFF4B5563), height: 1.6)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 650),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Help & Support', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF111827))),
                const SizedBox(height: 6),
                const Text('Frequently asked questions and guidance.', style: TextStyle(fontSize: 14, color: Color(0xFF4B5563))),
                const SizedBox(height: 40),

                const Text('FREQUENTLY ASKED QUESTIONS', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF9CA3AF), letterSpacing: 1.2)),
                const SizedBox(height: 16),

                _buildFaq(
                  'How is my quiz data saved?',
                  'Your registration and quiz history are saved directly in your browser\'s local storage. This means your data persists across sessions on the same browser (Chrome), but is not shared across devices.',
                ),
                _buildFaq(
                  'Why was my login rejected?',
                  'Ensure you are entering the exact username and password used during registration. Both are case-sensitive. If you forgot your credentials, you may need to register a new account.',
                ),
                _buildFaq(
                  'What is the difference between difficulty levels?',
                  'Easy questions are foundational concept-based. Moderate tests application of concepts. Hard questions are complex, multi-step problems typically seen in competitive exams like SSC, Banking, and UPSC.',
                ),
                _buildFaq(
                  'How is the timer calculated?',
                  'The timer allocates 20 seconds per question. For 10 questions, you get 3 minutes 20 seconds. If time runs out, your quiz is automatically submitted with answers recorded up to that point.',
                ),
                _buildFaq(
                  'Can I attempt the same subject multiple times?',
                  'Yes! Every time you press "Practice Now" or "Start Daily Quiz", a fresh randomized set of questions is generated from the question bank, ensuring no two sessions are the same.',
                ),

                const SizedBox(height: 40),
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(16)),
                  child: const Row(
                    children: [
                      Icon(Icons.mail_outline, color: Color(0xFF1D4ED8), size: 28),
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Contact Support', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF1D4ED8))),
                            SizedBox(height: 4),
                            Text('support@thesanctuary.app', style: TextStyle(fontSize: 13, color: Color(0xFF374151))),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
