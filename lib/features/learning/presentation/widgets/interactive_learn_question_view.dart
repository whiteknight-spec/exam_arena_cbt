import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../exam_engine/domain/models/question.dart';
import '../../../exam_engine/domain/services/exam_analytics_service.dart';
import '../../../progression/domain/models/exam_type.dart';

/// Shared untimed interactive tutor view used by both LearnHub and UntimedLearnPracticeScreen.
/// Allows tapping options for instant answer feedback, bilingual explanations, and memory hacks
/// without timer stress or heart penalties.
class InteractiveLearnQuestionView extends StatefulWidget {
  final List<Question> questions;
  final bool isTamil;
  final VoidCallback? onLaunchTimedCbt;

  const InteractiveLearnQuestionView({
    super.key,
    required this.questions,
    required this.isTamil,
    this.onLaunchTimedCbt,
  });

  @override
  State<InteractiveLearnQuestionView> createState() => _InteractiveLearnQuestionViewState();
}

class _InteractiveLearnQuestionViewState extends State<InteractiveLearnQuestionView> {
  int _currentIndex = 0;
  final Map<int, int> _selectedAnswers = {};
  final Set<int> _revealedIndices = {};

  @override
  void didUpdateWidget(covariant InteractiveLearnQuestionView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.questions != widget.questions) {
      _currentIndex = 0;
      _selectedAnswers.clear();
      _revealedIndices.clear();
    }
  }

  String _formatExamBadge(String examTypeId) {
    for (final e in ExamType.values) {
      if (e.id == examTypeId) return e.title;
    }
    return examTypeId.replaceAll('_', ' ').toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardBg = isDark ? const Color(0xFF131B2E) : Colors.white;
    final primaryText = isDark ? Colors.white : AppColors.textPrimary;
    final secondaryText = isDark ? const Color(0xFF94A3B8) : AppColors.textSecondary;
    final borderClr = isDark ? const Color(0xFF1E293B) : AppColors.border;

    if (widget.questions.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            widget.isTamil
                ? 'இந்த வடிகட்டலுக்கு வினாக்கள் இல்லை. மற்றொரு தேர்வைத் தேர்ந்தெடுக்கவும்.'
                : 'No questions match the current filter. Try selecting another exam or topic.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: secondaryText),
          ),
        ),
      );
    }

    final safeIndex = _currentIndex.clamp(0, widget.questions.length - 1);
    final q = widget.questions[safeIndex];
    final options = q.getOptions(widget.isTamil);
    final selectedOpt = _selectedAnswers[safeIndex];
    final isRevealed = selectedOpt != null || _revealedIndices.contains(safeIndex);
    final mnemonic = ExamAnalyticsService.getMnemonicForQuestion(q);

    return Column(
      children: [
        // Progress & Navigation Bar
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF1E293B) : const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Q${safeIndex + 1} / ${widget.questions.length}',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: isDark ? const Color(0xFF38BDF8) : AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: (safeIndex + 1) / widget.questions.length,
                    minHeight: 7,
                    backgroundColor: isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
                    valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF10B981)),
                  ),
                ),
              ),
              if (widget.onLaunchTimedCbt != null) ...[
                const SizedBox(width: 8),
                TextButton.icon(
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  icon: const Icon(Icons.timer_outlined, size: 15, color: Color(0xFF059669)),
                  label: const Text(
                    'CBT Quiz',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF059669),
                    ),
                  ),
                  onPressed: widget.onLaunchTimedCbt,
                ),
              ],
            ],
          ),
        ),

        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Metadata Badges
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    _pill(_formatExamBadge(q.examType), const Color(0xFF0284C7), isDark),
                    _pill(q.subject, const Color(0xFF7C3AED), isDark),
                    _pill(q.difficulty.toUpperCase(), const Color(0xFFD97706), isDark),
                  ],
                ),
                const SizedBox(height: 12),

                // Question Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: cardBg,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: borderClr),
                  ),
                  child: Text(
                    q.getQuestion(widget.isTamil),
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      height: 1.45,
                      color: primaryText,
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Interactive Options
                ...options.asMap().entries.map((entry) {
                  final idx = entry.key;
                  final optText = entry.value;
                  final isCorrectOpt = idx == q.correctIndex;
                  final isChosen = selectedOpt == idx;

                  Color tileBg = cardBg;
                  Color tileBorder = borderClr;
                  Color labelBg = isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9);
                  Color labelText = primaryText;

                  if (isRevealed) {
                    if (isCorrectOpt) {
                      tileBg = isDark ? const Color(0xFF064E3B).withValues(alpha: 0.45) : const Color(0xFFECFDF5);
                      tileBorder = const Color(0xFF10B981);
                      labelBg = const Color(0xFF10B981);
                      labelText = Colors.white;
                    } else if (isChosen) {
                      tileBg = isDark ? const Color(0xFF450A0A).withValues(alpha: 0.5) : const Color(0xFFFEF2F2);
                      tileBorder = const Color(0xFFEF4444);
                      labelBg = const Color(0xFFEF4444);
                      labelText = Colors.white;
                    }
                  }

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: InkWell(
                      onTap: isRevealed
                          ? null
                          : () {
                              setState(() {
                                _selectedAnswers[safeIndex] = idx;
                                _revealedIndices.add(safeIndex);
                              });
                            },
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                        decoration: BoxDecoration(
                          color: tileBg,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: tileBorder,
                            width: (isRevealed && (isCorrectOpt || isChosen)) ? 1.8 : 1,
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 26,
                              height: 26,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: labelBg,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                String.fromCharCode(65 + idx),
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                  color: labelText,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                optText,
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: isRevealed && isCorrectOpt ? FontWeight.w700 : FontWeight.w500,
                                  color: primaryText,
                                  height: 1.35,
                                ),
                              ),
                            ),
                            if (isRevealed && isCorrectOpt)
                              const Icon(Icons.check_circle_rounded, color: Color(0xFF10B981), size: 20),
                            if (isRevealed && isChosen && !isCorrectOpt)
                              const Icon(Icons.cancel_rounded, color: Color(0xFFEF4444), size: 20),
                          ],
                        ),
                      ),
                    ),
                  );
                }),

                // Reveal Answer directly button if not yet tapped
                if (!isRevealed)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        icon: const Icon(Icons.lightbulb_outline_rounded, size: 18),
                        label: Text(
                          widget.isTamil ? 'விடை & விளக்கத்தைப் பார்' : 'Reveal Answer & Explanation',
                          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
                        ),
                        onPressed: () {
                          setState(() {
                            _revealedIndices.add(safeIndex);
                          });
                        },
                      ),
                    ),
                  ),

                // Step-by-Step Explanation + Memory Shortcut Card
                if (isRevealed) ...[
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF0F172A) : const Color(0xFFF0FDF4),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: isDark ? const Color(0xFF065F46) : const Color(0xFFBBF7D0),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.menu_book_rounded, color: Color(0xFF059669), size: 18),
                            const SizedBox(width: 6),
                            Text(
                              widget.isTamil ? 'படிப்படியான விளக்கம்' : 'Step-by-Step Explanation',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF059669),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          q.getExplanation(widget.isTamil),
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.45,
                            color: primaryText,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: isDark ? const Color(0xFF1E293B) : const Color(0xFFFEF3C7),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            widget.isTamil ? mnemonic.$2 : mnemonic.$1,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: isDark ? const Color(0xFFFDE68A) : const Color(0xFF92400E),
                              height: 1.35,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),

        // Bottom Prev / Next Tutor Controls
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: cardBg,
            border: Border(top: BorderSide(color: borderClr)),
          ),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: safeIndex > 0 ? () => setState(() => _currentIndex = safeIndex - 1) : null,
                  icon: const Icon(Icons.arrow_back_rounded, size: 18),
                  label: Text(widget.isTamil ? 'முந்தையது' : 'Previous'),
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: safeIndex + 1 < widget.questions.length
                      ? () => setState(() => _currentIndex = safeIndex + 1)
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                  label: Text(widget.isTamil ? 'அடுத்த வினா' : 'Next Question'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _pill(String label, Color color, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: isDark ? 0.22 : 0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w800,
          color: isDark ? color.withValues(alpha: 0.9) : color,
        ),
      ),
    );
  }
}
