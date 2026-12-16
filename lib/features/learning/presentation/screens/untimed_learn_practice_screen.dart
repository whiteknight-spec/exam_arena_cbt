import 'package:flutter/material.dart';
import '../../../exam_engine/domain/models/question.dart';
import '../../../exam_engine/presentation/screens/cbt_exam_screen.dart';
import '../../../exam_engine/presentation/widgets/language_toggle_chip.dart';
import '../../../progression/domain/models/arena_level.dart';
import '../../../progression/domain/models/exam_type.dart';
import '../widgets/interactive_learn_question_view.dart';

class UntimedLearnPracticeScreen extends StatefulWidget {
  final String title;
  final List<Question> questions;
  final ExamType examType;
  final bool initialTamil;

  const UntimedLearnPracticeScreen({
    super.key,
    required this.title,
    required this.questions,
    required this.examType,
    this.initialTamil = false,
  });

  @override
  State<UntimedLearnPracticeScreen> createState() => _UntimedLearnPracticeScreenState();
}

class _UntimedLearnPracticeScreenState extends State<UntimedLearnPracticeScreen> {
  late bool _isTamil;

  @override
  void initState() {
    super.initState();
    _isTamil = widget.initialTamil;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scaffoldBg = isDark ? const Color(0xFF090D16) : const Color(0xFFF8FAFC);

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        title: Text(
          widget.title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: LanguageToggleChip(
                isTamil: _isTamil,
                compact: true,
                onToggle: () => setState(() => _isTamil = !_isTamil),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: isDark ? const Color(0xFF0F172A) : const Color(0xFFECFDF5),
            child: Row(
              children: [
                const Icon(Icons.school_rounded, size: 16, color: Color(0xFF059669)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _isTamil
                        ? 'கற்றல் முறை: நேர வரம்பு இல்லை • உடனடி விளக்கம் • இதயம் (❤️) இழப்பு இல்லை'
                        : 'Untimed Learn Mode: Instant step-by-step solutions • Zero heart penalty',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: isDark ? const Color(0xFF6EE7B7) : const Color(0xFF065F46),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: InteractiveLearnQuestionView(
              questions: widget.questions,
              isTamil: _isTamil,
              onLaunchTimedCbt: widget.questions.isEmpty
                  ? null
                  : () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CbtExamScreen(
                            level: ArenaLevel.level1,
                            examType: widget.examType,
                            customQuestions: widget.questions,
                          ),
                        ),
                      );
                    },
            ),
          ),
        ],
      ),
    );
  }
}
