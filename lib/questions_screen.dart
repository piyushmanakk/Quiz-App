import 'package:flutter/material.dart';
import 'package:quiz/models/quiz_questions.dart';
import 'dart:async';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({
    super.key,
    required this.onSelectAnswer,
    required this.quizQuestions,
    required this.totalTimeSeconds,
    required this.onTimeUp,
    required this.onQuit,
    required this.onSubmit,
    required this.selectedAnswers,
  });

  final void Function(int index, String answer) onSelectAnswer;
  final List<QuizQuestions> quizQuestions;
  final int totalTimeSeconds;
  final void Function() onTimeUp;
  final void Function(int answeredSoFar) onQuit;
  final void Function() onSubmit;
  final List<String?> selectedAnswers;

  @override
  State<QuestionsScreen> createState() => _QuestionsScreenState();
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  var currentQuestionIndex = 0;
  Timer? _timer;
  int _secondsRemaining = 0;
  List<List<String>> _shuffledOptions = [];

  @override
  void initState() {
    super.initState();
    _secondsRemaining = widget.totalTimeSeconds;
    // Pre-shuffle answers for all questions so they don't jump around on re-renders
    _shuffledOptions = widget.quizQuestions.map((q) => q.getShuffledAnswers()).toList();
    startTimer();
  }

  void startTimer() {
    if (widget.totalTimeSeconds <= 0) return;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        if (_secondsRemaining > 0) {
          _secondsRemaining--;
        } else {
          timer.cancel();
          widget.onTimeUp();
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void answerQuestion(String answer) {
    widget.onSelectAnswer(currentQuestionIndex, answer);
    
    // Automatically go to next question if not at the end
    if (mounted && currentQuestionIndex < widget.quizQuestions.length - 1) {
      setState(() {
        currentQuestionIndex++;
      });
    }
  }

  String get formattedTime {
    final minutes = (_secondsRemaining / 60).floor().toString().padLeft(2, '0');
    final seconds = (_secondsRemaining % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    if (widget.quizQuestions.isEmpty || currentQuestionIndex >= widget.quizQuestions.length) {
      return Container();
    }

    final currentQuestion = widget.quizQuestions[currentQuestionIndex];
    final currentOptions = _shuffledOptions[currentQuestionIndex];
    final selectedOption = widget.selectedAnswers[currentQuestionIndex];
    
    const prefixes = ['A', 'B', 'C', 'D'];
    final timerColor = _secondsRemaining <= 15 ? Colors.redAccent : const Color(0xFF6B7280);
    
    // Calculate progress based on answered questions, not index
    final answeredCount = widget.selectedAnswers.where((a) => a != null).length;
    final double progress = widget.quizQuestions.isEmpty ? 0 : answeredCount / widget.quizQuestions.length;

    // Handle subjects for sectional tabs
    final uniqueSubjects = widget.quizQuestions.map((q) => q.subject).toSet().where((s) => s.isNotEmpty).toList();

    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 800),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 24.0, vertical: isMobile ? 20 : 40),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Top Bar
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Quit button
                    TextButton.icon(
                      onPressed: () async {
                        final confirm = await showDialog<bool>(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            title: const Text('Quit Quiz?'),
                            content: const Text(
                                'Your progress will be saved to Bookmarks.\nYou can review it there later.'),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx, false),
                                child: const Text('Continue'),
                              ),
                              ElevatedButton(
                                onPressed: () => Navigator.pop(ctx, true),
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFFDC2626),
                                    foregroundColor: Colors.white,
                                    elevation: 0),
                                child: const Text('Quit'),
                              ),
                            ],
                          ),
                        );
                        if (confirm == true) {
                          widget.onQuit(answeredCount);
                        }
                      },
                      icon: const Icon(Icons.exit_to_app, size: 14, color: Color(0xFFDC2626)),
                      label: Text(isMobile ? 'Quit' : 'Quit Exam', 
                        style: const TextStyle(color: Color(0xFFDC2626), fontWeight: FontWeight.w700, fontSize: 12)),
                    ),
                    if (!isMobile)
                      Text(
                        'Question ${currentQuestionIndex + 1}/${widget.quizQuestions.length}',
                        style: const TextStyle(color: Color(0xFF4B5563), fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 0.5),
                      ),
                    if (widget.totalTimeSeconds > 0)
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                        decoration: BoxDecoration(
                          color: _secondsRemaining <= 15 ? Colors.red.shade50 : const Color(0xFFF3F4F6),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.timer_outlined, color: timerColor, size: 14),
                            const SizedBox(width: 6),
                            Text(formattedTime, style: TextStyle(color: timerColor, fontSize: 13, fontWeight: FontWeight.w900, fontFeatures: const [FontFeature.tabularFigures()])),
                          ],
                        ),
                      ),
                  ],
                ),
                if (isMobile) ...[
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      'Question ${currentQuestionIndex + 1} of ${widget.quizQuestions.length}',
                      style: const TextStyle(color: Color(0xFF6B7280), fontSize: 11, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                
                LinearProgressIndicator(
                  value: progress == 0 ? 0.05 : progress, 
                  backgroundColor: const Color(0xFFE5E7EB),
                  valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF1D4ED8)),
                  minHeight: 5,
                  borderRadius: BorderRadius.circular(10),
                ),
                const SizedBox(height: 24),

                // Section Tabs (Only render if there's multiple subjects)
                if (uniqueSubjects.length > 1)
                  Container(
                    margin: const EdgeInsets.only(bottom: 24),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: uniqueSubjects.map((sub) {
                          final isCurrentSection = sub == currentQuestion.subject;
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: InkWell(
                              onTap: () {
                                final idx = widget.quizQuestions.indexWhere((q) => q.subject == sub);
                                if (idx != -1) {
                                  setState(() => currentQuestionIndex = idx);
                                }
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                decoration: BoxDecoration(
                                  color: isCurrentSection ? const Color(0xFF1D4ED8) : const Color(0xFFF3F4F6),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: isCurrentSection ? const Color(0xFF1D4ED8) : const Color(0xFFE5E7EB))
                                ),
                                child: Text(sub, style: TextStyle(
                                  color: isCurrentSection ? Colors.white : const Color(0xFF4B5563),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700
                                )),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),

                // Question Box
                Container(
                  padding: EdgeInsets.all(isMobile ? 24 : 32),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: const Color(0xFFE5E7EB)),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(color: Colors.black.withAlpha(5), blurRadius: 10, offset: const Offset(0, 4))],
                  ),
                  child: Text(
                    currentQuestion.text,
                    style: TextStyle(color: const Color(0xFF111827), fontSize: isMobile ? 16 : 18, fontWeight: FontWeight.w600, height: 1.5),
                  ),
                ),
                const SizedBox(height: 24),

                ...List.generate(currentOptions.length, (index) {
                  final isCurrentlySelected = selectedOption == currentOptions[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: InkWell(
                      onTap: () => answerQuestion(currentOptions[index]),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: isMobile ? 14 : 16, horizontal: isMobile ? 16 : 20),
                        decoration: BoxDecoration(
                          color: isCurrentlySelected ? const Color(0xFFEFF6FF) : Colors.white,
                          border: Border.all(color: isCurrentlySelected ? const Color(0xFF3B82F6) : const Color(0xFFE5E7EB), width: isCurrentlySelected ? 2 : 1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 28, height: 28,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: isCurrentlySelected ? const Color(0xFF3B82F6) : const Color(0xFFF3F4F6),
                                shape: BoxShape.circle,
                              ),
                              child: Text(prefixes[index], style: TextStyle(color: isCurrentlySelected ? Colors.white : const Color(0xFF4B5563), fontWeight: FontWeight.bold, fontSize: 12)),
                            ),
                            const SizedBox(width: 14),
                            Expanded(child: Text(currentOptions[index], style: TextStyle(color: isCurrentlySelected ? const Color(0xFF1D4ED8) : const Color(0xFF374151), fontSize: 14, fontWeight: FontWeight.w500))),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
                
                const SizedBox(height: 24),
                
                // Bottom Navigation Bar
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      onPressed: currentQuestionIndex > 0 ? () {
                        setState(() => currentQuestionIndex--);
                      } : null, 
                      icon: const Icon(Icons.arrow_back, size: 16), 
                      label: Text(isMobile ? 'Back' : 'Previous', style: const TextStyle(fontWeight: FontWeight.w600)),
                    ),
                    
                    if (currentQuestionIndex == widget.quizQuestions.length - 1)
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF16A34A),
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 24, vertical: 12),
                        ),
                        onPressed: () => widget.onSubmit(),
                        icon: const Icon(Icons.check_circle, size: 18),
                        label: const Text('Submit', style: TextStyle(fontWeight: FontWeight.bold)),
                      )
                    else 
                      TextButton.icon(
                        onPressed: () {
                          setState(() => currentQuestionIndex++);
                        },
                        icon: const Icon(Icons.arrow_forward, size: 16), 
                        label: Text(isMobile ? 'Next' : 'Next Question', style: const TextStyle(fontWeight: FontWeight.w600)),
                      )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
