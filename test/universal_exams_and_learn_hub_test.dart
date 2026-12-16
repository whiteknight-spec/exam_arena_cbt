import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:exam_arena_cbt/core/database/app_database.dart';
import 'package:exam_arena_cbt/core/theme/app_theme.dart';
import 'package:exam_arena_cbt/features/ai_generator/data/datasources/local_question_datasource.dart';
import 'package:exam_arena_cbt/features/ai_generator/data/seed/seed_questions.dart';
import 'package:exam_arena_cbt/features/ai_generator/data/seed/universal_exam_questions.dart';
import 'package:exam_arena_cbt/features/ai_generator/presentation/providers/ai_generator_provider.dart';
import 'package:exam_arena_cbt/features/ai_generator/presentation/screens/ai_gauntlet_screen.dart';
import 'package:exam_arena_cbt/features/exam_engine/domain/models/question.dart';
import 'package:exam_arena_cbt/features/learning/data/study_modules_seed.dart';
import 'package:exam_arena_cbt/features/learning/presentation/screens/learn_hub_screen.dart';
import 'package:exam_arena_cbt/features/learning/presentation/screens/study_module_detail_screen.dart';
import 'package:exam_arena_cbt/features/learning/presentation/widgets/interactive_learn_question_view.dart';
import 'package:exam_arena_cbt/features/progression/domain/models/exam_type.dart';
import 'package:exam_arena_cbt/features/progression/domain/models/pyq_paper.dart';
import 'package:exam_arena_cbt/features/progression/presentation/screens/progression_hub_screen.dart';
import 'package:exam_arena_cbt/features/progression/presentation/widgets/exam_selector_sheet.dart';

void main() {
  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  setUp(() async {
    await AppDatabase.createInMemoryDatabase();
  });

  group('Universal Competitive Exam Blueprints & Question Bank', () {
    test('Includes TNEB AE, TNPSC CESE, GATE, JE, Teaching, and Entrance exam blueprints', () {
      expect(ExamType.tnebAeEee.category, ExamCategory.engineering);
      expect(ExamType.tnebAeEce.category, ExamCategory.engineering);
      expect(ExamType.tnebAeCivil.category, ExamCategory.engineering);
      expect(ExamType.tnebAeMech.category, ExamCategory.engineering);
      expect(ExamType.tnebAeCse.category, ExamCategory.engineering);
      expect(ExamType.gateExam.category, ExamCategory.engineering);
      expect(ExamType.sscJe.category, ExamCategory.engineering);
      expect(ExamType.rrbJe.category, ExamCategory.engineering);

      expect(ExamType.tnpscCeseAe.category, ExamCategory.tnpsc);
      expect(ExamType.tnpscCeseAe.hasOptionE, isTrue);
      expect(ExamType.tnpscCeseAe.totalOptions, 5);

      expect(ExamType.tntetCtet.category, ExamCategory.teaching);
      expect(ExamType.tnTrbPg.category, ExamCategory.teaching);
      expect(ExamType.ugcNetPaper1.category, ExamCategory.teaching);

      expect(ExamType.neetUg.category, ExamCategory.entrance);
      expect(ExamType.jeeMain.category, ExamCategory.entrance);
      expect(ExamType.catMba.category, ExamCategory.entrance);
      expect(ExamType.clatLaw.category, ExamCategory.entrance);

      expect(PyqPaper.standardPapers.any((p) => p.examId == 'tneb_ae_eee'), isTrue);
      expect(PyqPaper.standardPapers.any((p) => p.examId == 'neet_ug'), isTrue);
    });

    test('UniversalExamQuestions are 100% bilingual with valid answers and explanations', () {
      final universal = UniversalExamQuestions.getQuestions();
      expect(universal.length, greaterThanOrEqualTo(70));

      for (final q in universal) {
        expect(q.id.trim().isNotEmpty, isTrue);
        expect(q.subject.trim().isNotEmpty, isTrue);
        expect(q.examType.trim().isNotEmpty, isTrue);
        expect(q.questionEn.trim().isNotEmpty, isTrue);
        expect(q.questionTa.trim().isNotEmpty, isTrue);
        expect(q.optionsEn.length, q.optionsTa.length);
        expect(q.correctIndex, inInclusiveRange(0, q.optionsEn.length - 1));
        expect(q.explanationEn.trim().isNotEmpty, isTrue);
        expect(q.explanationTa.trim().isNotEmpty, isTrue);
        if (q.examType.startsWith('tnpsc')) {
          expect(q.hasOptionE, isTrue);
          expect(q.optionsEn.length, 5);
        } else {
          expect(q.optionsEn.length, 4);
        }
      }
    });

    test('LocalQuestionDatasource seeds 150+ questions and retrieves TNEB AE, Teaching & Entrance questions', () async {
      final ds = LocalQuestionDatasource(appDatabase: AppDatabase.instance);
      await ds.seedAllExpandedQuestionsIfNeeded();

      final total = await ds.getQuestionCount();
      expect(total, greaterThanOrEqualTo(150));
      expect(total, SeedQuestions.getAllComprehensiveQuestions().length);

      for (final examId in [
        'tneb_ae_eee',
        'tneb_ae_ece',
        'tneb_ae_civil',
        'tneb_ae_mech',
        'tneb_ae_cse',
        'tnpsc_cese_ae',
        'gate_exam',
        'ssc_je',
        'rrb_je',
        'tntet_ctet',
        'tn_trb_pg',
        'ugc_net_paper1',
        'neet_ug',
        'jee_main',
        'cat_mba',
        'clat_law',
      ]) {
        final qs = await ds.getQuestionsByExamType(examId);
        expect(qs.isNotEmpty, isTrue, reason: 'Expected questions for $examId');
        expect(qs.any((q) => q.examType == examId), isTrue);
      }
    });
  });

  group('Learn & Study Hub, Study Guides & Untimed Tutor UI', () {
    test('StudyModulesSeed provides complete bilingual guides across all domains', () {
      final modules = StudyModulesSeed.getModules();
      expect(modules.length, greaterThanOrEqualTo(8));
      for (final m in modules) {
        expect(m.titleEn.isNotEmpty, isTrue);
        expect(m.titleTa.isNotEmpty, isTrue);
        expect(m.concepts.isNotEmpty, isTrue);
        for (final c in m.concepts) {
          expect(c.keyPointsEn.isNotEmpty, isTrue);
          expect(c.keyPointsTa.isNotEmpty, isTrue);
          expect(c.formulaOrRuleEn.isNotEmpty, isTrue);
          expect(c.formulaOrRuleTa.isNotEmpty, isTrue);
        }
      }
    });

    testWidgets('ProgressionHubScreen displays Learn & Study Hub card without overflow on 360x640', (tester) async {
      tester.view.physicalSize = const Size(360, 640);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(home: ProgressionHubScreen()),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('Learn & Study Hub 📚'), findsOneWidget);
    });

    testWidgets('LearnHubScreen renders Concepts, Flashcards & Learn-Practice tabs and opens module detail', (tester) async {
      final sampleQs = UniversalExamQuestions.getQuestions().take(5).toList();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            localDatasourceProvider.overrideWithValue(_FakeLocalDs(sampleQs)),
          ],
          child: const MaterialApp(home: LearnHubScreen()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Learn & Study Hub 📚'), findsOneWidget);
      expect(find.text('📖 Concepts'), findsOneWidget);
      expect(find.text('🗂️ Flashcards'), findsOneWidget);
      expect(find.text('💡 Learn-Practice'), findsOneWidget);
      expect(find.text('TNEB AE Electrical, Machines & Power Systems'), findsOneWidget);

      // Open StudyModuleDetailScreen
      await tester.tap(find.text('TNEB AE Electrical, Machines & Power Systems'));
      await tester.pumpAndSettle();

      expect(find.byType(StudyModuleDetailScreen), findsOneWidget);
      expect(find.text('KEY FORMULA / RULE:'), findsWidgets);
      expect(find.text('Learn Practice'), findsOneWidget);
      expect(find.text('Timed Mini-Quiz'), findsOneWidget);
    });

    testWidgets('LearnHubScreen Flashcards tab flips cards, tracks mastery, and Learn-Practice tab switches to Tamil', (tester) async {
      final sampleQs = UniversalExamQuestions.getQuestions().take(3).toList();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            localDatasourceProvider.overrideWithValue(_FakeLocalDs(sampleQs)),
          ],
          child: const MaterialApp(home: LearnHubScreen()),
        ),
      );
      await tester.pumpAndSettle();

      // Switch to Flashcards tab
      await tester.tap(find.text('🗂️ Flashcards'));
      await tester.pumpAndSettle();

      expect(find.text('PROMPT • TAP TO FLIP'), findsOneWidget);
      expect(find.text(sampleQs.first.questionEn), findsOneWidget);

      // Tap card to flip
      await tester.tap(find.text(sampleQs.first.questionEn));
      await tester.pumpAndSettle();
      expect(find.text('CORRECT ANSWER:'), findsOneWidget);

      // Tap Got It & Next -> Mastered count becomes 1
      await tester.tap(find.text('Got It & Next'));
      await tester.pumpAndSettle();
      expect(find.text('✓ 1 Mastered'), findsOneWidget);

      // Switch to Learn-Practice tab
      await tester.tap(find.text('💡 Learn-Practice'));
      await tester.pumpAndSettle();
      expect(find.text('Q1 / 3'), findsOneWidget);

      // Toggle language to Tamil
      await tester.tap(find.text('English (EN)'));
      await tester.pumpAndSettle();
      expect(find.text('தமிழ் (TA)'), findsOneWidget);
      expect(find.text(sampleQs.first.questionTa), findsOneWidget);
    });

    testWidgets('InteractiveLearnQuestionView reveals instant bilingual explanation and mnemonic on tap', (tester) async {
      final sampleQ = UniversalExamQuestions.getQuestions().first;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: Scaffold(
            body: InteractiveLearnQuestionView(
              questions: [sampleQ],
              isTamil: false,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text(sampleQ.questionEn), findsOneWidget);
      expect(find.text('Step-by-Step Explanation'), findsNothing);

      // Tap Option A (correct answer)
      await tester.tap(find.text(sampleQ.optionsEn.first));
      await tester.pumpAndSettle();

      expect(find.text('Step-by-Step Explanation'), findsOneWidget);
      expect(find.text(sampleQ.explanationEn), findsOneWidget);
    });

    testWidgets('ExamSelectorSheet search filters down to TNEB AE EEE', (tester) async {
      ExamType? picked;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ExamSelectorSheet(
              currentExam: ExamType.rrbNtpc,
              onSelect: (e) => picked = e,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'TNEB');
      await tester.pumpAndSettle();

      expect(find.text('TNEB / TANGEDCO AE (EEE)'), findsOneWidget);
      await tester.tap(find.text('TNEB / TANGEDCO AE (EEE)'));
      await tester.pumpAndSettle();

      expect(picked, ExamType.tnebAeEee);
    });

    testWidgets('AiGauntletScreen exposes custom topic input and Learn Mode action', (tester) async {
      final sampleQ = UniversalExamQuestions.getQuestions().first;
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            localDatasourceProvider.overrideWithValue(_FakeLocalDs([sampleQ])),
          ],
          child: const MaterialApp(home: AiGauntletScreen()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Custom Topic / Exam Focus (Optional)'), findsOneWidget);

      final offlineBtn = find.textContaining('Load 5 Questions from SQLite Bank');
      await tester.ensureVisible(offlineBtn);
      await tester.tap(offlineBtn);
      await tester.pumpAndSettle();

      expect(find.text('Learn Mode'), findsOneWidget);
      expect(find.text('Launch CBT'), findsOneWidget);
    });
  });
}

class _FakeLocalDs implements LocalQuestionDatasource {
  final List<Question> _qs;
  _FakeLocalDs(this._qs);

  @override
  AppDatabase get appDatabase => AppDatabase.instance;

  @override
  Future<void> seedIfEmpty() async {}

  @override
  Future<void> seedUpscQuestionsIfNeeded() async {}

  @override
  Future<void> seedAllExpandedQuestionsIfNeeded() async {}

  @override
  Future<List<Question>> getQuestionsByExamType(
    String examType, {
    String? subject,
    String? difficulty,
  }) async =>
      _qs;

  @override
  Future<List<Question>> getQuestionsByCategory(String category) async => _qs;

  @override
  Future<List<Question>> getAllQuestions() async => _qs;

  @override
  Future<int> getQuestionCount() async => _qs.length;

  @override
  Future<void> saveGeneratedQuestions(List<Question> questions) async {}
}
