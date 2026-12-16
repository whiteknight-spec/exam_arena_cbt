import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../ai_generator/presentation/providers/ai_generator_provider.dart';
import '../../../exam_engine/domain/models/question.dart';
import '../../../exam_engine/presentation/screens/cbt_exam_screen.dart';
import '../../../exam_engine/presentation/widgets/language_toggle_chip.dart';
import '../../../progression/domain/models/arena_level.dart';
import '../../../progression/domain/models/exam_type.dart';
import '../../domain/models/study_module.dart';
import 'untimed_learn_practice_screen.dart';

class StudyModuleDetailScreen extends ConsumerStatefulWidget {
  final StudyModule module;
  final bool initialTamil;

  const StudyModuleDetailScreen({
    super.key,
    required this.module,
    this.initialTamil = false,
  });

  @override
  ConsumerState<StudyModuleDetailScreen> createState() => _StudyModuleDetailScreenState();
}

class _StudyModuleDetailScreenState extends ConsumerState<StudyModuleDetailScreen> {
  late bool _isTamil;
  bool _isLoadingPractice = false;

  @override
  void initState() {
    super.initState();
    _isTamil = widget.initialTamil;
  }

  ExamType get _primaryExam {
    final targetIds = widget.module.targetExamIds;
    if (targetIds.isNotEmpty) {
      for (final e in ExamType.values) {
        if (e.id == targetIds.first) return e;
      }
    }
    return ExamType.rrbNtpc;
  }

  Future<List<Question>> _fetchModuleQuestions() async {
    final ds = ref.read(localDatasourceProvider);
    await ds.seedAllExpandedQuestionsIfNeeded();
    final all = await ds.getAllQuestions();
    final targetSet = widget.module.targetExamIds.toSet();
    final matched = all.where((q) => targetSet.contains(q.examType)).toList();
    if (matched.isNotEmpty) return matched;
    return ds.getQuestionsByExamType(_primaryExam.id);
  }

  Future<void> _openPracticeMode({required bool timedCbt}) async {
    if (_isLoadingPractice) return;
    setState(() => _isLoadingPractice = true);
    try {
      final questions = await _fetchModuleQuestions();
      if (!mounted) return;
      if (timedCbt) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CbtExamScreen(
              level: ArenaLevel.level1,
              examType: _primaryExam,
              customQuestions: questions.take(10).toList(),
            ),
          ),
        );
      } else {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => UntimedLearnPracticeScreen(
              title: _isTamil ? widget.module.titleTa : widget.module.titleEn,
              questions: questions,
              examType: _primaryExam,
              initialTamil: _isTamil,
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoadingPractice = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scaffoldBg = isDark ? const Color(0xFF090D16) : const Color(0xFFF8FAFC);
    final cardBg = isDark ? const Color(0xFF131B2E) : Colors.white;
    final primaryText = isDark ? Colors.white : AppColors.textPrimary;
    final borderClr = isDark ? const Color(0xFF1E293B) : AppColors.border;
    final accent = Color(widget.module.accentColorHex);

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        title: Text(
          _isTamil ? 'கருத்துப் பாடங்கள்' : 'Concept Study Guide',
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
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
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Header Summary Banner
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [accent, accent.withValues(alpha: 0.78)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _isTamil ? widget.module.titleTa : widget.module.titleEn,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _isTamil ? widget.module.subtitleTa : widget.module.subtitleEn,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          _bannerPill(
                            '${widget.module.concepts.length} ${_isTamil ? "பாடப்பிரிவுகள்" : "Concept Units"}',
                          ),
                          _bannerPill(
                            '~${widget.module.estimatedReadMinutes} ${_isTamil ? "நிமி" : "min read"}',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Concept Cards
                ...widget.module.concepts.asMap().entries.map((entry) {
                  final idx = entry.key;
                  final concept = entry.value;
                  final points = _isTamil ? concept.keyPointsTa : concept.keyPointsEn;

                  return Container(
                    margin: const EdgeInsets.only(bottom: 14),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: cardBg,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: borderClr),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: accent.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                '${idx + 1}',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w900,
                                  color: accent,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                _isTamil ? concept.titleTa : concept.titleEn,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: primaryText,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Key Points
                        ...points.map(
                          (pt) => Padding(
                            padding: const EdgeInsets.only(bottom: 7),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Icon(Icons.circle, size: 6, color: accent),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    pt,
                                    style: TextStyle(
                                      fontSize: 13,
                                      height: 1.4,
                                      color: primaryText,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Highlighted Formula / Rule Box
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isDark ? const Color(0xFF0F172A) : const Color(0xFFEFF6FF),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: isDark ? const Color(0xFF1E3A8A) : const Color(0xFFBFDBFE),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _isTamil ? 'சூத்திரம் / முக்கிய விதி:' : 'KEY FORMULA / RULE:',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.5,
                                  color: isDark ? const Color(0xFF60A5FA) : AppColors.primary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _isTamil ? concept.formulaOrRuleTa : concept.formulaOrRuleEn,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: primaryText,
                                  height: 1.35,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Exam Tip
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: isDark ? const Color(0xFF1E293B) : const Color(0xFFFEF3C7),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.tips_and_updates_rounded, size: 16, color: Color(0xFFD97706)),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  _isTamil ? concept.examTipTa : concept.examTipEn,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: isDark ? const Color(0xFFFDE68A) : const Color(0xFF92400E),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),

          // Bottom Action Strip: Untimed Practice vs Timed Quiz
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: cardBg,
              border: Border(top: BorderSide(color: borderClr)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _isLoadingPractice ? null : () => _openPracticeMode(timedCbt: false),
                    icon: const Icon(Icons.menu_book_rounded, size: 18),
                    label: Text(
                      _isTamil ? 'கற்றல் பயிற்சி' : 'Learn Practice',
                      style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12.5),
                    ),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _isLoadingPractice ? null : () => _openPracticeMode(timedCbt: true),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF059669),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    icon: const Icon(Icons.bolt_rounded, size: 18),
                    label: Text(
                      _isTamil ? 'மாதிரித் தேர்வு' : 'Timed Mini-Quiz',
                      style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12.5),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _bannerPill(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700),
      ),
    );
  }
}
