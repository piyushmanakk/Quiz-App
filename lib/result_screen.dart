import 'package:flutter/material.dart';
import 'package:quiz/models/quiz_questions.dart';
import 'package:quiz/question_summary.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.chosenAnswers,
    required this.quizQuestions,
    required this.onRestart,
    required this.onShowHistory,
  });

  final List<String?> chosenAnswers;
  final List<QuizQuestions> quizQuestions;
  final void Function() onRestart;
  final void Function() onShowHistory;

  List<Map<String, Object>> getSummaryData() {
    List<Map<String, Object>> summary = [];
    for (var i = 0; i < chosenAnswers.length; i++) {
        if(i >= quizQuestions.length) break;
      summary.add(
        {
          'question_index': i,
          'question': quizQuestions[i].text,
          'correct_answer': quizQuestions[i].answers[0],
          'user_answer': chosenAnswers[i] ?? 'Not Attempted',
        },
      );
    }
    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final summaryData = getSummaryData();
    final numTotalQuestions = quizQuestions.length;
    final numCorrectQuestion = summaryData.where((data) => data['user_answer'] == data['correct_answer']).length;
    final double percentage = numTotalQuestions == 0 ? 0 : numCorrectQuestion / numTotalQuestions;
    final isGood = percentage >= 0.7;
    final accent = const Color(0xFF6366F1);

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Result Celebration Header
                if (isGood)
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.0, end: 1.0),
                    duration: const Duration(seconds: 1),
                    curve: Curves.elasticOut,
                    builder: (context, val, child) => Transform.scale(
                      scale: val,
                      child: Center(
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 32),
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF59E0B).withAlpha(30),
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: const Color(0xFFF59E0B).withAlpha(100)),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.emoji_events_rounded, color: Color(0xFFF59E0B), size: 24),
                              SizedBox(width: 12),
                              Text('EXCELLENT PERFORMANCE!', 
                                  style: TextStyle(color: Color(0xFFD97706), fontWeight: FontWeight.w900, fontSize: 13, letterSpacing: 1.2)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // COMPOSITE SCORE CARD
                    Expanded(
                      flex: 1,
                      child: _FadeIn(
                        delay: 200,
                        child: Container(
                          padding: const EdgeInsets.all(32),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [BoxShadow(color: Colors.black.withAlpha(5), blurRadius: 20, offset: const Offset(0, 10))],
                            border: Border.all(color: const Color(0xFFF1F5F9)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('COMPOSITE SCORE', style: TextStyle(color: Color(0xFF94A3B8), fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.5)),
                              const SizedBox(height: 24),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.baseline,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Text('$numCorrectQuestion', style: TextStyle(color: accent, fontSize: 64, fontWeight: FontWeight.w900, letterSpacing: -2)),
                                  const SizedBox(width: 8),
                                  Text('/ $numTotalQuestions', style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 24, fontWeight: FontWeight.w600)),
                                ],
                              ),
                              const SizedBox(height: 24),
                              Row(
                                children: [
                                  Icon(isGood ? Icons.auto_awesome : Icons.info_outline, size: 16, color: isGood ? const Color(0xFF10B981) : const Color(0xFFF43F5E)),
                                  const SizedBox(width: 8),
                                  Text(isGood ? 'High Readiness Score' : 'Module Review Suggested', 
                                      style: TextStyle(color: isGood ? const Color(0xFF059669) : const Color(0xFFE11D48), fontSize: 13, fontWeight: FontWeight.w700)),
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 24),
                    
                    // REVIEW MODULE
                    Expanded(
                      flex: 2,
                      child: _FadeIn(
                        delay: 400,
                        child: Container(
                          padding: const EdgeInsets.all(32),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(colors: [accent, const Color(0xFF4F46E5)]),
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [BoxShadow(color: accent.withAlpha(60), blurRadius: 20, offset: const Offset(0, 10))],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(percentage == 1.0 ? 'Perfect Resolution' : 'Candidate Analysis Summary', 
                                  style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900, height: 1.2)),
                              const SizedBox(height: 12),
                              const Text('Performance verified by selection engine', style: TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500)),
                              const SizedBox(height: 32),
                              const Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('Precision Requirement', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
                                  Text('Benchmark: 70%', style: TextStyle(color: Colors.white70, fontSize: 11)),
                                ],
                              ),
                              const SizedBox(height: 12),
                              TweenAnimationBuilder<double>(
                                tween: Tween(begin: 0, end: percentage),
                                duration: const Duration(seconds: 2),
                                curve: Curves.easeOutCubic,
                                builder: (context, val, child) => LinearProgressIndicator(
                                  value: val,
                                  backgroundColor: Colors.white.withAlpha(50),
                                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                                  minHeight: 6,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  ],
                ),
                
                const SizedBox(height: 40),
                const Row(
                  children: [
                    Icon(Icons.analytics_rounded, size: 20, color: Color(0xFF0F172A)),
                    SizedBox(width: 12),
                    Text('Detailed Item Analysis', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Color(0xFF0F172A))),
                  ],
                ),
                const SizedBox(height: 16),

                // Question summary inline (no inner scroll — outer SingleChildScrollView handles it)
                QuestionSummary(summaryData: summaryData),

                const SizedBox(height: 24),
                Row(
                  children: [
                    OutlinedButton.icon(
                      onPressed: onRestart,
                      icon: const Icon(Icons.refresh_rounded, size: 18),
                      label: const Text('RE-ATTEMPT MODULE'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF64748B),
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                        side: const BorderSide(color: Color(0xFFE2E8F0)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        textStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13, letterSpacing: 0.5),
                      ),
                    ),
                    const SizedBox(width: 16),
                    ElevatedButton.icon(
                      onPressed: onShowHistory,
                      icon: const Icon(Icons.dashboard_rounded, size: 18),
                      label: const Text('BACK TO DASHBOARD'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: accent,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        textStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13, letterSpacing: 0.5),
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FadeIn extends StatelessWidget {
  const _FadeIn({required this.child, this.delay = 0});
  final Widget child;
  final int delay;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 600),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 30 * (1 - value)),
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
