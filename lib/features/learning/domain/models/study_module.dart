enum StudyDomain {
  all(title: 'All Topics', tamilTitle: 'அனைத்து பாடங்கள்'),
  engineering(title: 'TNEB AE & Engg', tamilTitle: 'பொறியியல் & TNEB AE'),
  quant(title: 'Maths & Quant', tamilTitle: 'கணிதம் & திறனறிவு'),
  reasoning(title: 'Reasoning', tamilTitle: 'தர்க்க அறிவு'),
  polityHistory(title: 'Polity, History & TN', tamilTitle: 'அரசியல், வரலாறு & தமிழ்நாடு'),
  science(title: 'Science, NEET & JEE', tamilTitle: 'அறிவியல், NEET & JEE'),
  languages(title: 'Tamil & English', tamilTitle: 'தமிழ் & ஆங்கிலம்'),
  teachingLaw(title: 'Teaching & Law', tamilTitle: 'கற்பித்தல் & சட்டம்');

  final String title;
  final String tamilTitle;
  const StudyDomain({required this.title, required this.tamilTitle});
}

class StudyConceptCard {
  final String titleEn;
  final String titleTa;
  final List<String> keyPointsEn;
  final List<String> keyPointsTa;
  final String formulaOrRuleEn;
  final String formulaOrRuleTa;
  final String examTipEn;
  final String examTipTa;

  const StudyConceptCard({
    required this.titleEn,
    required this.titleTa,
    required this.keyPointsEn,
    required this.keyPointsTa,
    required this.formulaOrRuleEn,
    required this.formulaOrRuleTa,
    required this.examTipEn,
    required this.examTipTa,
  });
}

class StudyModule {
  final String id;
  final String titleEn;
  final String titleTa;
  final String subtitleEn;
  final String subtitleTa;
  final StudyDomain domain;
  final List<String> targetExamIds;
  final int accentColorHex;
  final int estimatedReadMinutes;
  final List<StudyConceptCard> concepts;

  const StudyModule({
    required this.id,
    required this.titleEn,
    required this.titleTa,
    required this.subtitleEn,
    required this.subtitleTa,
    required this.domain,
    required this.targetExamIds,
    required this.accentColorHex,
    required this.estimatedReadMinutes,
    required this.concepts,
  });
}
