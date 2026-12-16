import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../ai_generator/presentation/providers/ai_generator_provider.dart';
import '../../../exam_engine/domain/models/question.dart';
import '../../../exam_engine/domain/services/exam_analytics_service.dart';
import '../../../exam_engine/presentation/screens/cbt_exam_screen.dart';
import '../../../exam_engine/presentation/widgets/language_toggle_chip.dart';
import '../../../progression/domain/models/arena_level.dart';
import '../../../progression/domain/models/exam_type.dart';
import '../../../progression/presentation/providers/progression_provider.dart';
import '../../data/study_modules_seed.dart';
import '../../domain/models/study_module.dart';
import '../widgets/interactive_learn_question_view.dart';
import 'study_module_detail_screen.dart';

class LearnHubScreen extends ConsumerStatefulWidget {
  final int initialTabIndex;

  const LearnHubScreen({
    super.key,
    this.initialTabIndex = 0,
  });

  @override
  ConsumerState<LearnHubScreen> createState() => _LearnHubScreenState();
}

class _LearnHubScreenState extends ConsumerState<LearnHubScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isTamil = false;
  StudyDomain _selectedDomain = StudyDomain.all;
  String _conceptSearchQuery = '';

  List<Question> _allBankQuestions = [];
  bool _isLoadingBank = true;
  String _selectedExamFilter = 'all';
  String _selectedDifficultyFilter = 'all';
  String _questionSearchQuery = '';

  int _flashcardIndex = 0;
  bool _isFlashcardFlipped = false;
  final Set<String> _masteredCardIds = {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 3,
      vsync: this,
      initialIndex: widget.initialTabIndex.clamp(0, 2),
    );
    _loadQuestionBank();
  }

  Future<void> _loadQuestionBank() async {
    try {
      final ds = ref.read(localDatasourceProvider);
      await ds.seedIfEmpty();
      await ds.seedAllExpandedQuestionsIfNeeded();
      final all = await ds.getAllQuestions();
      if (mounted) {
        setState(() {
          _allBankQuestions = all;
          _isLoadingBank = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _isLoadingBank = false);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Question> get _filteredQuestions {
    final qLower = _questionSearchQuery.trim().toLowerCase();
    return _allBankQuestions.where((q) {
      if (_selectedExamFilter != 'all' && q.examType != _selectedExamFilter) {
        return false;
      }
      if (_selectedDifficultyFilter != 'all' &&
          q.difficulty.toLowerCase() != _selectedDifficultyFilter) {
        return false;
      }
      if (qLower.isNotEmpty) {
        final haystack =
            '${q.questionEn} ${q.questionTa} ${q.subject} ${q.category}'.toLowerCase();
        if (!haystack.contains(qLower)) return false;
      }
      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scaffoldBg = isDark ? const Color(0xFF090D16) : const Color(0xFFF8FAFC);
    final cardBg = isDark ? const Color(0xFF131B2E) : Colors.white;
    final primaryText = isDark ? Colors.white : AppColors.textPrimary;
    final secondaryText = isDark ? const Color(0xFF94A3B8) : AppColors.textSecondary;
    final borderClr = isDark ? const Color(0xFF1E293B) : AppColors.border;

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        title: Text(
          _isTamil ? 'கற்றல் & பயிற்சி மையம் 📚' : 'Learn & Study Hub 📚',
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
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
        bottom: TabBar(
          controller: _tabController,
          labelColor: isDark ? const Color(0xFF38BDF8) : AppColors.primary,
          unselectedLabelColor: secondaryText,
          indicatorColor: isDark ? const Color(0xFF38BDF8) : AppColors.primary,
          labelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
          tabs: [
            Tab(text: _isTamil ? '📖 பாடங்கள்' : '📖 Concepts'),
            Tab(text: _isTamil ? '🗂️ அட்டைகள்' : '🗂️ Flashcards'),
            Tab(text: _isTamil ? '💡 பயிற்சி' : '💡 Learn-Practice'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildConceptsTab(isDark, cardBg, primaryText, secondaryText, borderClr),
          _buildFlashcardsTab(isDark, cardBg, primaryText, secondaryText, borderClr),
          _buildLearnPracticeTab(isDark, cardBg, primaryText, secondaryText, borderClr),
        ],
      ),
    );
  }

  // =========================================================================
  // TAB 1: CONCEPT GUIDES & FORMULAS
  // =========================================================================
  Widget _buildConceptsTab(
    bool isDark,
    Color cardBg,
    Color primaryText,
    Color secondaryText,
    Color borderClr,
  ) {
    final allModules = StudyModulesSeed.getModules();
    final q = _conceptSearchQuery.trim().toLowerCase();
    final filteredModules = allModules.where((m) {
      if (_selectedDomain != StudyDomain.all && m.domain != _selectedDomain) {
        return false;
      }
      if (q.isNotEmpty) {
        final hay = '${m.titleEn} ${m.titleTa} ${m.subtitleEn} ${m.subtitleTa}'.toLowerCase();
        if (!hay.contains(q)) return false;
      }
      return true;
    }).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Search Input
        TextField(
          onChanged: (val) => setState(() => _conceptSearchQuery = val),
          style: TextStyle(fontSize: 13, color: primaryText),
          decoration: InputDecoration(
            hintText: _isTamil
                ? 'TNEB AE, கணிதம், TNPSC, NEET எனத் தேடுக...'
                : 'Search concepts (TNEB AE, Quant, Polity, NEET, TET)...',
            hintStyle: TextStyle(fontSize: 12, color: secondaryText),
            prefixIcon: Icon(Icons.search_rounded, size: 20, color: secondaryText),
            filled: true,
            fillColor: cardBg,
            contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: borderClr),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: borderClr),
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Domain Filter Pills
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: StudyDomain.values.map((dom) {
              final isSelected = dom == _selectedDomain;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(_isTamil ? dom.tamilTitle : dom.title),
                  selected: isSelected,
                  labelStyle: TextStyle(
                    fontSize: 11,
                    fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                    color: isSelected ? Colors.white : primaryText,
                  ),
                  selectedColor: AppColors.primary,
                  backgroundColor: cardBg,
                  side: BorderSide(color: isSelected ? AppColors.primary : borderClr),
                  onSelected: (_) => setState(() => _selectedDomain = dom),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 14),

        if (filteredModules.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 40),
            child: Center(
              child: Text(
                _isTamil ? 'பொருந்தும் பாடங்கள் இல்லை.' : 'No study modules match your search.',
                style: TextStyle(color: secondaryText, fontSize: 13),
              ),
            ),
          )
        else
          ...filteredModules.map((mod) {
            final accent = Color(mod.accentColorHex);
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => StudyModuleDetailScreen(
                        module: mod,
                        initialTamil: _isTamil,
                      ),
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: cardBg,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: borderClr),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(Icons.auto_stories_rounded, color: accent, size: 22),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _isTamil ? mod.titleTa : mod.titleEn,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: primaryText,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              _isTamil ? mod.subtitleTa : mod.subtitleEn,
                              style: TextStyle(fontSize: 11.5, color: secondaryText),
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 6,
                              runSpacing: 4,
                              children: [
                                _miniChip(
                                  '${mod.concepts.length} ${_isTamil ? "பாடங்கள்" : "Topics"}',
                                  accent,
                                  isDark,
                                ),
                                _miniChip(
                                  '${mod.estimatedReadMinutes} ${_isTamil ? "நிமி" : "min"}',
                                  const Color(0xFF059669),
                                  isDark,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.chevron_right_rounded, color: secondaryText),
                    ],
                  ),
                ),
              ),
            );
          }),
      ],
    );
  }

  // =========================================================================
  // TAB 2: INTERACTIVE BILINGUAL FLASHCARDS
  // =========================================================================
  Widget _buildFlashcardsTab(
    bool isDark,
    Color cardBg,
    Color primaryText,
    Color secondaryText,
    Color borderClr,
  ) {
    if (_isLoadingBank) {
      return const Center(child: CircularProgressIndicator());
    }

    final cards = _filteredQuestions;
    if (cards.isEmpty) {
      return Column(
        children: [
          _buildBankFilterBar(isDark, cardBg, primaryText, secondaryText, borderClr),
          Expanded(
            child: Center(
              child: Text(
                _isTamil ? 'அட்டைகள் எதுவும் இல்லை.' : 'No flashcards match this filter.',
                style: TextStyle(color: secondaryText),
              ),
            ),
          ),
        ],
      );
    }

    final safeIdx = _flashcardIndex.clamp(0, cards.length - 1);
    final q = cards[safeIdx];
    final mnemonic = ExamAnalyticsService.getMnemonicForQuestion(q);

    return Column(
      children: [
        _buildBankFilterBar(isDark, cardBg, primaryText, secondaryText, borderClr),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${_isTamil ? "அட்டை" : "Card"} ${safeIdx + 1} / ${cards.length}',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: primaryText),
              ),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: const Color(0xFF10B981).withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '✓ ${_masteredCardIds.length} ${_isTamil ? "கற்றது" : "Mastered"}',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF10B981),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.shuffle_rounded, size: 18),
                    tooltip: 'Shuffle Flashcards',
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
                    onPressed: () {
                      setState(() {
                        _allBankQuestions = List<Question>.from(_allBankQuestions)..shuffle();
                        _flashcardIndex = 0;
                        _isFlashcardFlipped = false;
                      });
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: InkWell(
              onTap: () => setState(() => _isFlashcardFlipped = !_isFlashcardFlipped),
              borderRadius: BorderRadius.circular(18),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: _isFlashcardFlipped
                      ? (isDark ? const Color(0xFF0F172A) : const Color(0xFFECFDF5))
                      : cardBg,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: _isFlashcardFlipped ? const Color(0xFF10B981) : borderClr,
                    width: _isFlashcardFlipped ? 1.8 : 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.04),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: _miniChip(
                              q.subject,
                              _isFlashcardFlipped ? const Color(0xFF059669) : AppColors.primary,
                              isDark,
                            ),
                          ),
                          Text(
                            _isFlashcardFlipped
                                ? (_isTamil ? 'விடைப் பக்கம் • திருப்ப தட்டவும்' : 'ANSWER SIDE • TAP TO FLIP')
                                : (_isTamil ? 'வினாப் பக்கம் • விடை காண தட்டவும்' : 'PROMPT • TAP TO FLIP'),
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: _isFlashcardFlipped ? const Color(0xFF059669) : secondaryText,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      if (!_isFlashcardFlipped) ...[
                        Text(
                          q.getQuestion(_isTamil),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            height: 1.45,
                            color: primaryText,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Center(
                          child: Text(
                            _isTamil
                                ? '👆 விடை மற்றும் விளக்கத்தைப் பார்க்க அட்டையைத் தட்டவும்'
                                : '👆 Tap card to reveal answer & explanation',
                            style: TextStyle(fontSize: 12, color: secondaryText),
                          ),
                        ),
                      ] else ...[
                        Text(
                          _isTamil ? 'சரியான விடை:' : 'CORRECT ANSWER:',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF059669),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${String.fromCharCode(65 + q.correctIndex)}. ${q.getSafeCorrectOption(_isTamil)}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            color: isDark ? const Color(0xFF6EE7B7) : const Color(0xFF065F46),
                          ),
                        ),
                        const Divider(height: 24),
                        Text(
                          q.getExplanation(_isTamil),
                          style: TextStyle(fontSize: 13.5, height: 1.45, color: primaryText),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: isDark ? const Color(0xFF1E293B) : const Color(0xFFFEF3C7),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            _isTamil ? mnemonic.$2 : mnemonic.$1,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: isDark ? const Color(0xFFFDE68A) : const Color(0xFF92400E),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
          child: Row(
            children: [
              IconButton.outlined(
                onPressed: safeIdx > 0
                    ? () => setState(() {
                          _flashcardIndex = safeIdx - 1;
                          _isFlashcardFlipped = false;
                        })
                    : null,
                icon: const Icon(Icons.arrow_back_rounded),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF10B981),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  icon: const Icon(Icons.check_rounded, size: 18),
                  label: Text(
                    _isTamil ? 'கற்றுவிட்டேன் & அடுத்து' : 'Got It & Next',
                    style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
                  ),
                  onPressed: () {
                    setState(() {
                      _masteredCardIds.add(q.id);
                      _isFlashcardFlipped = false;
                      _flashcardIndex = safeIdx + 1 < cards.length ? safeIdx + 1 : 0;
                    });
                  },
                ),
              ),
              const SizedBox(width: 8),
              IconButton.outlined(
                onPressed: safeIdx + 1 < cards.length
                    ? () => setState(() {
                          _flashcardIndex = safeIdx + 1;
                          _isFlashcardFlipped = false;
                        })
                    : null,
                icon: const Icon(Icons.arrow_forward_rounded),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // =========================================================================
  // TAB 3: UNTIMED INTERACTIVE LEARN-PRACTICE TUTOR
  // =========================================================================
  Widget _buildLearnPracticeTab(
    bool isDark,
    Color cardBg,
    Color primaryText,
    Color secondaryText,
    Color borderClr,
  ) {
    if (_isLoadingBank) {
      return const Center(child: CircularProgressIndicator());
    }

    final filtered = _filteredQuestions;
    final currentSelectedExam = ref.watch(progressionProvider).selectedExam;

    return Column(
      children: [
        _buildBankFilterBar(isDark, cardBg, primaryText, secondaryText, borderClr),
        Expanded(
          child: InteractiveLearnQuestionView(
            questions: filtered,
            isTamil: _isTamil,
            onLaunchTimedCbt: filtered.isEmpty
                ? null
                : () {
                    final exam = ExamType.values.firstWhere(
                      (e) => e.id == _selectedExamFilter,
                      orElse: () => currentSelectedExam,
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CbtExamScreen(
                          level: ArenaLevel.level1,
                          examType: exam,
                          customQuestions: filtered.take(10).toList(),
                        ),
                      ),
                    );
                  },
          ),
        ),
      ],
    );
  }

  Widget _buildBankFilterBar(
    bool isDark,
    Color cardBg,
    Color primaryText,
    Color secondaryText,
    Color borderClr,
  ) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0F172A) : Colors.white,
        border: Border(bottom: BorderSide(color: borderClr)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                flex: 3,
                child: Container(
                  height: 38,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: cardBg,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: borderClr),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      isExpanded: true,
                      dropdownColor: cardBg,
                      value: _selectedExamFilter,
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: primaryText),
                      items: [
                        DropdownMenuItem(
                          value: 'all',
                          child: Text(_isTamil ? 'அனைத்துத் தேர்வுகளும்' : 'All Exams (${_allBankQuestions.length} Qs)'),
                        ),
                        ...ExamType.values.map(
                          (e) => DropdownMenuItem(
                            value: e.id,
                            child: Text(e.title, overflow: TextOverflow.ellipsis),
                          ),
                        ),
                      ],
                      onChanged: (val) {
                        if (val != null) {
                          setState(() {
                            _selectedExamFilter = val;
                            _flashcardIndex = 0;
                            _isFlashcardFlipped = false;
                          });
                        }
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 2,
                child: Container(
                  height: 38,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: cardBg,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: borderClr),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      isExpanded: true,
                      dropdownColor: cardBg,
                      value: _selectedDifficultyFilter,
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: primaryText),
                      items: const [
                        DropdownMenuItem(value: 'all', child: Text('All Levels')),
                        DropdownMenuItem(value: 'easy', child: Text('Easy')),
                        DropdownMenuItem(value: 'medium', child: Text('Medium')),
                        DropdownMenuItem(value: 'hard', child: Text('Hard')),
                      ],
                      onChanged: (val) {
                        if (val != null) {
                          setState(() {
                            _selectedDifficultyFilter = val;
                            _flashcardIndex = 0;
                            _isFlashcardFlipped = false;
                          });
                        }
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 36,
            child: TextField(
              onChanged: (val) => setState(() {
                _questionSearchQuery = val;
                _flashcardIndex = 0;
                _isFlashcardFlipped = false;
              }),
              style: TextStyle(fontSize: 12, color: primaryText),
              decoration: InputDecoration(
                hintText: _isTamil ? 'தலைப்பு அல்லது வினாச் சொல் தேடுக...' : 'Filter by topic or keyword...',
                hintStyle: TextStyle(fontSize: 11.5, color: secondaryText),
                prefixIcon: Icon(Icons.search_rounded, size: 17, color: secondaryText),
                filled: true,
                fillColor: cardBg,
                contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 10),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: borderClr),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: borderClr),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _miniChip(String text, Color color, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: isDark ? 0.2 : 0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w800,
          color: isDark ? color.withValues(alpha: 0.9) : color,
        ),
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
