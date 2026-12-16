import '../domain/models/study_module.dart';

class StudyModulesSeed {
  static List<StudyModule> getModules() {
    return const [
      // 1. TNEB AE Electrical & Power Systems
      StudyModule(
        id: 'mod_tneb_eee',
        titleEn: 'TNEB AE Electrical, Machines & Power Systems',
        titleTa: 'TNEB AE மின்னியல், இயந்திரங்கள் & மின் அமைப்புகள்',
        subtitleEn: 'High-yield formulas for TNEB AE (EEE), SSC JE, RRB JE & GATE',
        subtitleTa: 'TNEB AE (EEE), SSC JE, RRB JE & GATE தேர்வுகளுக்கான முக்கிய சூத்திரங்கள்',
        domain: StudyDomain.engineering,
        targetExamIds: ['tneb_ae_eee', 'tnpsc_cese_ae', 'ssc_je', 'rrb_je', 'gate_exam'],
        accentColorHex: 0xFFEA580C,
        estimatedReadMinutes: 8,
        concepts: [
          StudyConceptCard(
            titleEn: '3-Phase Induction Motor & Synchronous Speed',
            titleTa: '3-கட்ட தூண்டல் மோட்டார் & ஒத்திசைவு வேகம்',
            keyPointsEn: [
              'Rotating magnetic field speed depends only on supply frequency (f) and number of poles (P).',
              'At standstill (starting), rotor slip s = 1; at synchronous speed, s = 0.',
              'Rotor copper loss = s × Rotor Input Power (Pg); Mechanical Power Developed = (1 - s) × Pg.',
            ],
            keyPointsTa: [
              'சுழலும் காந்தப்புலத்தின் வேகம் அதிர்வெண் (f) மற்றும் முனைகளின் எண்ணிக்கையை (P) மட்டுமே சார்ந்துள்ளது.',
              'தொடக்க நிலையில் சறுக்கு (Slip) s = 1; ஒத்திசைவு வேகத்தில் s = 0.',
              'ரோட்டார் செப்பு இழப்பு = s × Pg; இயந்திரத் திறன் = (1 - s) × Pg.',
            ],
            formulaOrRuleEn: 'Ns = 120f / P  |  Slip s = (Ns - N) / Ns  |  fr = s × f',
            formulaOrRuleTa: 'Ns = 120f / P  |  சறுக்கு s = (Ns - N) / Ns  |  fr = s × f',
            examTipEn: 'In TNEB AE, 4-pole 50Hz always gives Ns = 1500 RPM; 2-pole gives 3000 RPM.',
            examTipTa: 'TNEB AE-ல் 4-முனை 50Hz = 1500 RPM; 2-முனை = 3000 RPM என்பதை மனதில் கொள்ளவும்.',
          ),
          StudyConceptCard(
            titleEn: 'Transformers: Losses, Efficiency & Buchholz Relay',
            titleTa: 'மின்மாற்றிகள்: இழப்புகள், திறன் & புக்ஹோல்ஸ் ரிலே',
            keyPointsEn: [
              'Core/Iron loss (Hysteresis + Eddy current) is constant from no-load to full-load.',
              'Copper loss varies with the square of load fraction x: Pcu(x) = x² × Pcu(full).',
              'Buchholz relay sits between main tank and conservator to sense internal gas faults.',
            ],
            keyPointsTa: [
              'இரும்பு இழப்பு (Core Loss) சுமையற்ற நிலையிலிருந்து முழு சுமை வரை மாறாமல் இருக்கும்.',
              'செப்பு இழப்பு சுமையின் வர்க்கத்திற்கு ஏற்ப மாறும்: Pcu(x) = x² × முழு சுமை Pcu.',
              'புக்ஹோல்ஸ் ரிலே உள் பழுதுகளால் உருவாகும் வாயுவைக் கண்டறிந்து பாதுகாக்கிறது.',
            ],
            formulaOrRuleEn: 'Max Efficiency when Pcu = Pi  |  Load at Max η = √(Pi / Pcu_full)',
            formulaOrRuleTa: 'அதிகபட்ச திறன் நிபந்தனை: Pcu = Pi  |  சுமை x = √(Pi / முழு Pcu)',
            examTipEn: 'OC test gives Iron Loss & Magnetizing branch; SC test gives Full-load Copper Loss.',
            examTipTa: 'OC சோதனை இரும்பு இழப்பையும், SC சோதனை செப்பு இழப்பையும் தரும்.',
          ),
          StudyConceptCard(
            titleEn: 'Circuit Theory, AC Power & Power Systems Protection',
            titleTa: 'மின்சுற்று விதிகள், AC திறன் & மின் அமைப்பு பாதுகாப்பு',
            keyPointsEn: [
              'Maximum Power Transfer in DC: RL = Rth (efficiency = 50%). In AC: ZL = Zth* (conjugate).',
              'Series Resonance: XL = XC, Z = R (min), Current = max, Power Factor = Unity (1).',
              'Ferranti Effect: On long lightly-loaded lines, receiving voltage Vr > sending voltage Vs due to charging current.',
            ],
            keyPointsTa: [
              'அதிகபட்ச திறன் பரிமாற்றம்: DC-ல் RL = Rth (திறன் 50%); AC-ல் ZL = Zth*.',
              'தொடர் ஒத்ததிர்வில் XL = XC, Z = R (குறைந்தபட்சம்), திறன் காரணி = 1.',
              'பெரான்டி விளைவு: குறைந்த சுமையில் நீண்ட மின் கம்பிகளில் பெறுநர் மின்னழுத்தம் உயரும்.',
            ],
            formulaOrRuleEn: 'Two-Wattmeter PF: tan(φ) = √3 (W1 - W2)/(W1 + W2) | At PF = 0.5, W2 = 0',
            formulaOrRuleTa: 'இரு-வாட்மீட்டர்: tan(φ) = √3 (W1 - W2)/(W1 + W2) | PF = 0.5 எனில் W2 = 0',
            examTipEn: 'Remember "CIVIL": in Capacitor (C), I leads V; in Inductor (L), V leads I.',
            examTipTa: '"CIVIL" குறிப்பு: C-ல் I முந்தும்; L-ல் V முந்தும்.',
          ),
        ],
      ),

      // 2. TNEB AE Civil, Mech, ECE & CSE Core
      StudyModule(
        id: 'mod_tneb_core_branches',
        titleEn: 'TNEB AE Core: ECE, Civil, Mechanical & CSE Essentials',
        titleTa: 'TNEB AE பொறியியல்: ECE, Civil, Mechanical & CSE சாரம்சம்',
        subtitleEn: 'Key laws, formulas & standards across ECE, Civil, Mech & CS/IT',
        subtitleTa: 'ECE, Civil, Mechanical & CS/IT துறைகளின் அத்தியாவசிய சூத்திரங்கள்',
        domain: StudyDomain.engineering,
        targetExamIds: ['tneb_ae_ece', 'tneb_ae_civil', 'tneb_ae_mech', 'tneb_ae_cse'],
        accentColorHex: 0xFF0D9488,
        estimatedReadMinutes: 9,
        concepts: [
          StudyConceptCard(
            titleEn: 'ECE: Universal Gates, Nyquist & Op-Amp Rules',
            titleTa: 'ECE: பொது வாயில்கள், நைகுவிஸ்ட் & Op-Amp விதிகள்',
            keyPointsEn: [
              'NAND and NOR are Universal Gates; any Boolean logic or flip-flop can be built from them.',
              'Nyquist criterion requires sampling rate fs ≥ 2 fm to prevent aliasing distortion.',
              'Ideal Op-Amp has infinite open-loop gain, infinite input impedance, infinite CMRR, and zero output impedance.',
            ],
            keyPointsTa: [
              'NAND மற்றும் NOR பொது வாயில்கள்; இவற்றால் எந்த தர்க்க சுற்றையும் உருவாக்கலாம்.',
              'அலையாசிங் தவிர்க்க மாதிரி அதிர்வெண் fs ≥ 2 fm ஆக இருக்க வேண்டும்.',
              'சிறந்த Op-Amp முடிவிலி உள்ளீட்டு மின்மறுப்பு மற்றும் முடிவிலி CMRR கொண்டது.',
            ],
            formulaOrRuleEn: 'AM Total Power Pt = Pc (1 + μ² / 2)  |  8085 Highest Priority Non-Maskable Interrupt = TRAP',
            formulaOrRuleTa: 'AM மொத்த திறன் Pt = Pc (1 + μ² / 2)  |  8085 உயர் முன்னுரிமை = TRAP',
            examTipEn: 'For Zener voltage regulation, always bias the diode in reverse breakdown region.',
            examTipTa: 'ஜீனர் டையோடு மின்னழுத்த சீராக்கியாக எதிர்-சார்பு முறிவுப் பகுதியில் இயங்கும்.',
          ),
          StudyConceptCard(
            titleEn: 'Civil: Cement Setting, Beams & Soil Mechanics',
            titleTa: 'Civil: சிமெண்ட் இறுகும் நேரம், விட்டம் & மண் இயந்திரவியல்',
            keyPointsEn: [
              'OPC Cement: Initial setting time ≥ 30 minutes; Final setting time ≤ 600 minutes (10 hours).',
              'Slump Cone test measures workability of fresh concrete; Gunter’s chain is 66 feet (100 links).',
              'Most economical rectangular open channel condition: Width B = 2 × Depth (y), Hydraulic Radius R = y/2.',
            ],
            keyPointsTa: [
              'OPC சிமெண்ட்: ஆரம்ப இறுகும் நேரம் ≥ 30 நிமி; இறுதி இறுகும் நேரம் ≤ 600 நிமி.',
              'ஸ்லம்ப் சோதனை வேலைத்திறனை அளவிடும்; கன்டர் சங்கிலி = 66 அடி (100 இணைப்புகள்).',
              'சிக்கன செவ்வக கால்வாய்: அகலம் B = 2y, நீரியல் ஆரம் R = y/2.',
            ],
            formulaOrRuleEn: 'Cantilever UDL Mmax = wL²/2  |  Porosity n = e / (1 + e)  |  Void Ratio e = n / (1 - n)',
            formulaOrRuleTa: 'கான்டிலீவர் UDL Mmax = wL²/2  |  n = e / (1 + e)  |  e = n / (1 - n)',
            examTipEn: 'Simply supported beam with UDL has Mmax = wL²/8 (contrast with cantilever wL²/2).',
            examTipTa: 'இருமுனை தாங்கு விட்டம் UDL: wL²/8; கான்டிலீவர் UDL: wL²/2.',
          ),
          StudyConceptCard(
            titleEn: 'Mechanical & CSE: Thermo, Fluids, Algorithms & OS',
            titleTa: 'Mechanical & CSE: வெப்ப இயக்கவியல், பாய்மம், நெறிமுறைகள் & OS',
            keyPointsEn: [
              'Pipe Laminar flow: Re < 2000; Pelton wheel = Impulse turbine for high head; Throttling = Constant Enthalpy (h).',
              'Grubler DOF for planar linkage: F = 3(L - 1) - 2j - h. Four-bar chain gives F = 1.',
              'Merge Sort is O(n log n) in all cases; BFS uses Queue (FIFO), DFS uses Stack (LIFO); 3NF removes transitive dependency.',
            ],
            keyPointsTa: [
              'குழாய் சீரான பாய்வு Re < 2000; பெல்டன் = உயர் தலை உந்து விசையாழி; த்ராட்லிங் = மாறா என்தால்பி.',
              'நான்கு-தண்டு இணைப்பின் சுதந்திரப் படி F = 1.',
              'Merge Sort = O(n log n); BFS = Queue; DFS = Stack; 3NF மாறுநிலைச் சார்பை நீக்கும்.',
            ],
            formulaOrRuleEn: 'Carnot η = 1 - (TL / TH) [Kelvin!]  |  Coffman Deadlock: Mutual Exclusion, Hold&Wait, No Preemption, Circular Wait',
            formulaOrRuleTa: 'கார்னோ திறன் η = 1 - (TL / TH) [கெல்வின்!]  |  Deadlock 4 நிபந்தனைகள் அவசியம்',
            examTipEn: 'Always add +273 to °C before computing Carnot efficiency or ideal gas ratios!',
            examTipTa: 'கார்னோ கணக்குகளில் முதலில் °C + 273 = கெல்வின் என மாற்ற மறக்காதீர்கள்!',
          ),
        ],
      ),

      // 3. Quantitative Aptitude & Engineering Maths Shortcuts
      StudyModule(
        id: 'mod_quant_maths',
        titleEn: 'Quantitative Aptitude & Maths Rapid Shortcuts',
        titleTa: 'கணிதம் & திறனறிவு விரைவு குறுக்குவழிகள்',
        subtitleEn: 'Formulas for RRB, SSC, Banking, TNPSC, GATE, CAT & JEE',
        subtitleTa: 'RRB, SSC, வங்கி, TNPSC, GATE, CAT & JEE தேர்வுகளுக்கான சூத்திரங்கள்',
        domain: StudyDomain.quant,
        targetExamIds: ['rrb_ntpc', 'ssc_cgl', 'ibps_sbi_clerk', 'tnpsc_group_2_4', 'cat_mba', 'gate_exam', 'jee_main'],
        accentColorHex: 0xFF0284C7,
        estimatedReadMinutes: 7,
        concepts: [
          StudyConceptCard(
            titleEn: 'Percentages, Profit/Loss & Interest Shortcuts',
            titleTa: 'சதவீதம், இலாப-நஷ்டம் & வட்டி குறுக்குவழிகள்',
            keyPointsEn: [
              'If price rises by R%, reduce consumption by [R / (100 + R)] × 100% to keep budget constant.',
              'Successive markup (+a%) and discount (-b%): Net change = a - b - (ab / 100)%.',
              '2-year difference between Compound Interest and Simple Interest: CI - SI = P (r / 100)².',
            ],
            keyPointsTa: [
              'விலை R% உயர்ந்தால் செலவு மாறாமல் இருக்க நுகர்வை [R / (100 + R)] × 100% குறைக்க வேண்டும்.',
              'தொடர் உயர்வு (+a%) மற்றும் தள்ளுபடி (-b%): நிகர மாற்றம் = a - b - (ab / 100)%.',
              '2 ஆண்டுகளுக்கான கூட்டு வட்டி - தனி வட்டி வித்தியாசம் = P (r / 100)².',
            ],
            formulaOrRuleEn: 'CI - SI (2 yrs) = P(r/100)²  |  3 yrs = P(r/100)² × (3 + r/100)',
            formulaOrRuleTa: '2 ஆண்டுகள் CI - SI = P(r/100)²  |  3 ஆண்டுகள் = P(r/100)² × (3 + r/100)',
            examTipEn: 'Base of Profit/Loss % is ALWAYS Cost Price (CP); Discount % is ALWAYS on Marked Price (MP).',
            examTipTa: 'இலாப/நஷ்ட சதவீதம் எப்போதும் அடக்க விலையிலும் (CP), தள்ளுபடி குறித்த விலையிலும் (MP) கணக்கிடப்படும்.',
          ),
          StudyConceptCard(
            titleEn: 'Time & Work, Pipes & Speed-Distance-Time',
            titleTa: 'காலம் & வேலை, குழாய்கள் & வேகம்-தூரம்-நேரம்',
            keyPointsEn: [
              'If A finishes work in x days and B in y days, together they take (xy) / (x + y) days.',
              'MDH Formula: (M₁ × D₁ × H₁) / W₁ = (M₂ × D₂ × H₂) / W₂.',
              'Average speed for equal distances at speeds u and v is Harmonic Mean: 2uv / (u + v).',
            ],
            keyPointsTa: [
              'A ஒரு வேலையை x நாட்களிலும் B y நாட்களிலும் செய்தால் இருவரும் சேர்ந்து (xy)/(x+y) நாட்களில் முடிப்பர்.',
              'MDH சூத்திரம்: (M₁ × D₁ × H₁) / W₁ = (M₂ × D₂ × H₂) / W₂.',
              'சம தூரத்தை u மற்றும் v வேகங்களில் கடந்தால் சராசரி வேகம் = 2uv / (u + v).',
            ],
            formulaOrRuleEn: 'km/h × (5/18) = m/s  |  m/s × (18/5) = km/h',
            formulaOrRuleTa: 'km/h × (5/18) = m/s  |  m/s × (18/5) = km/h',
            examTipEn: 'Use the LCM of days as Total Work units to avoid fraction errors in 10 seconds!',
            examTipTa: 'பின்னக் கணக்குகளைத் தவிர்க்க நாட்களின் மீ.பொ.ம (LCM)-ஐ மொத்த வேலையாக எடுத்துக்கொள்ளுங்கள்!',
          ),
          StudyConceptCard(
            titleEn: 'Algebra, Matrices & Calculus Quick Reference',
            titleTa: 'இயற்கணிதம், அணிகள் & நுண்கணித விரைவு குறிப்புகள்',
            keyPointsEn: [
              'If x + 1/x = k, then x² + 1/x² = k² - 2 and x³ + 1/x³ = k³ - 3k.',
              'Matrix Eigenvalues: Sum of eigenvalues = Trace(A); Product of eigenvalues = Determinant(A).',
              'Two vectors A and B are perpendicular (orthogonal) iff dot product A · B = 0.',
            ],
            keyPointsTa: [
              'x + 1/x = k எனில், x² + 1/x² = k² - 2 மற்றும் x³ + 1/x³ = k³ - 3k.',
              'அணியின் ஐகன் மதிப்புகளின் கூடுதல் = Trace(A); பெருக்கல் = Determinant(A).',
              'இரு வெக்டர்கள் செங்குத்தாக இருக்க புள்ளிப் பெருக்கல் A · B = 0 ஆக இருக்க வேண்டும்.',
            ],
            formulaOrRuleEn: 'lim(θ→0) sin(θ)/θ = 1  |  Simpson 1/3 needs EVEN n  |  Simpson 3/8 needs n multiple of 3',
            formulaOrRuleTa: 'lim(θ→0) sin(θ)/θ = 1  |  சிம்ப்சன் 1/3: n இரட்டை எண்  |  3/8: n என்பது 3-இன் மடங்கு',
            examTipEn: 'In quadratic ax² + bx + c = 0, sum of roots = -b/a and product of roots = c/a.',
            examTipTa: 'இருபடி சமன்பாட்டில் மூலங்களின் கூடுதல் = -b/a; பெருக்கல் = c/a.',
          ),
        ],
      ),

      // 4. Logical Reasoning & Analytical Ability
      StudyModule(
        id: 'mod_reasoning',
        titleEn: 'Logical Reasoning, Series & Syllogisms',
        titleTa: 'தர்க்க அறிவு, எண் தொடர்கள் & கூற்று-முடிவுகள்',
        subtitleEn: 'Pattern recognition rules for SSC, RRB, Banking, CSAT & CAT',
        subtitleTa: 'SSC, RRB, வங்கி, CSAT & CAT தேர்வுகளுக்கான தர்க்க விதிகள்',
        domain: StudyDomain.reasoning,
        targetExamIds: ['ssc_cgl', 'ssc_chsl', 'rrb_ntpc', 'ibps_sbi_clerk', 'upsc_cse_csat', 'cat_mba'],
        accentColorHex: 0xFF7C3AED,
        estimatedReadMinutes: 5,
        concepts: [
          StudyConceptCard(
            titleEn: 'Number & Alphanumeric Series Decoding',
            titleTa: 'எண் மற்றும் எழுத்துத் தொடர்களைக் கண்டறியும் முறை',
            keyPointsEn: [
              'Always check differences between adjacent terms first (+n², +n³, prime gaps, or alternating ×2 ± k).',
              'Remember EJOTY positions: E=5, J=10, O=15, T=20, Y=25.',
              'Opposite letter pairs sum to 27 (A↔Z: 1+26=27, B↔Y: 2+25=27, C↔X: 3+24=27).',
            ],
            keyPointsTa: [
              'முதலில் அடுத்தடுத்த எண்களுக்கு இடையேயான வித்தியாசத்தை (+n², +n³, பகா எண்கள்) சோதிக்கவும்.',
              'EJOTY எழுத்து நிலைகள்: E=5, J=10, O=15, T=20, Y=25.',
              'எதிர் எழுத்து இணைகளின் கூடுதல் எப்போதும் 27 (A↔Z = 1+26 = 27).',
            ],
            formulaOrRuleEn: 'EJOTY = 5, 10, 15, 20, 25  |  Reverse Position = 27 - Forward Position',
            formulaOrRuleTa: 'EJOTY = 5, 10, 15, 20, 25  |  தலைகீழ் நிலை = 27 - நேர் நிலை',
            examTipEn: 'Write A–M and N–Z side by side on the Virtual Rough Sheet before coding questions!',
            examTipTa: 'குறியீட்டு வினாக்களுக்கு A–M மற்றும் N–Z இணைகளை Rough Sheet-ல் எழுதிக்கொள்ளுங்கள்.',
          ),
          StudyConceptCard(
            titleEn: 'Syllogisms & Blood Relations Rules',
            titleTa: 'சிலோஜிசம் (Venn) & இரத்த உறவு விதிகள்',
            keyPointsEn: [
              'In Syllogisms ("All A are B"), draw the minimal Venn diagram first; definite conclusions must hold in ALL valid diagrams.',
              'Positive statements alone NEVER yield a definite negative conclusion ("No A is B").',
              'In Blood Relations, use + for male, - for female, = for spouse, and vertical lines for parent-child generations.',
            ],
            keyPointsTa: [
              'சிலோஜிசத்தில் மிக எளிய வென் வரைபடத்தை முதலில் வரையவும்; உறுதியான முடிவு அனைத்து படங்களிலும் பொருந்த வேண்டும்.',
              'நேர்மறை கூற்றுகளிலிருந்து உறுதியான எதிர்மறை முடிவு வராது.',
              'இரத்த உறவில் (+) ஆண், (-) பெண், (=) கணவன்-மனைவி எனக் குறியிட்டு தலைமுறை மரம் வரையவும்.',
            ],
            formulaOrRuleEn: 'Either-Or Pair: Complementary (Some+No OR All+Some Not) + Same Elements + Both Individually False',
            formulaOrRuleTa: 'Either-Or நிபந்தனை: ஒரே உறுப்புகள் + தனித்தனியாகத் தவறு + நிரப்பு இணை (Some+No)',
            examTipEn: '"Only a few A are B" means BOTH "Some A are B" AND "Some A are not B" (Banking favorite!).',
            examTipTa: '"Only a few A are B" என்றால் "சில A, B ஆகும்" மற்றும் "சில A, B அல்ல" இரண்டும் உண்மை.',
          ),
        ],
      ),

      // 5. Indian Polity, History & TNPSC Unit 8/9
      StudyModule(
        id: 'mod_polity_tnpsc',
        titleEn: 'Indian Polity, History & TNPSC Tamil Nadu Heritage',
        titleTa: 'இந்திய அரசியலமைப்பு, வரலாறு & TNPSC தமிழ்நாடு அலகு 8/9',
        subtitleEn: 'UPSC CSE, TNPSC Group 1/2/4, TNUSRB & SSC General Studies',
        subtitleTa: 'UPSC, TNPSC குரூப் 1/2/4, TNUSRB & SSC பொது அறிவு குறிப்புகள்',
        domain: StudyDomain.polityHistory,
        targetExamIds: ['upsc_cse_prelims_gs', 'tnpsc_group_1', 'tnpsc_group_2_4', 'tnusrb_police', 'ssc_cgl'],
        accentColorHex: 0xFF059669,
        estimatedReadMinutes: 8,
        concepts: [
          StudyConceptCard(
            titleEn: 'Constitution: Preamble, Fundamental Rights & Amendments',
            titleTa: 'அரசியலமைப்பு: முகவுரை, அடிப்படை உரிமைகள் & திருத்தங்கள்',
            keyPointsEn: [
              '42nd Amendment (1976) added Socialist, Secular, Integrity to Preamble + Fundamental Duties (Part IV-A, Art 51A).',
              'Art 14 = Equality before Law; Art 17 = Abolition of Untouchability; Art 21A = Right to Education (86th Amend); Art 32 = Constitutional Remedies ("Heart & Soul" - Ambedkar).',
              'Kesavananda Bharati (1973) established the Basic Structure Doctrine; Money Bill (Art 110) is certified exclusively by Lok Sabha Speaker.',
            ],
            keyPointsTa: [
              '42-வது சட்டத்திருத்தம் (1976) முகவுரையில் சமதர்மம், மதச்சார்பற்ற, ஒருமைப்பாடு மற்றும் அடிப்படைக் கடமைகளைச் (51A) சேர்த்தது.',
              'பிரிவு 14 = சமத்துவம்; பிரிவு 17 = தீண்டாமை ஒழிப்பு; பிரிவு 21A = கல்வி உரிமை; பிரிவு 32 = இதயம் & ஆன்மா.',
              'கேசவானந்த பாரதி வழக்கு (1973) அடிப்படைக் கட்டமைப்பு கோட்பாட்டை நிலைநாட்டியது; பண மசோதாவை (110) சபாநாயகர் சான்றளிப்பார்.',
            ],
            formulaOrRuleEn: 'Parts 1–4A: U-C-F-D-FD (Union, Citizenship, Fundamental Rights, DPSP, Fundamental Duties)',
            formulaOrRuleTa: 'பகுதி 1–4A: ஒன்றியம் → குடியுரிமை → அடிப்படை உரிமைகள் → வழிகாட்டு நெறிமுறைகள் → கடமைகள்',
            examTipEn: 'In TNPSC, never leave a question completely blank—mark Option E if genuinely unknown!',
            examTipTa: 'TNPSC தேர்வில் விடை தெரியாத வினாவை வெறுமனே விடாமல் Option E தேர்ந்தெடுக்கவும்.',
          ),
          StudyConceptCard(
            titleEn: 'Tamil Nadu History, Sangam Culture & Unit 8/9 Milestones',
            titleTa: 'தமிழ்நாடு வரலாறு, சங்க இலக்கியம் & அலகு 8/9 முக்கிய குறிப்புகள்',
            keyPointsEn: [
              'Tolkappiyam is the oldest extant Tamil grammar work; Sangam texts celebrate "Yaadhum Oore Yaavarum Kelir" (Kaniyan Pungundranar, Purananuru 192).',
              'Chola architecture apex: Brihadisvara Temple at Thanjavur built by Rajaraja Chola I (1010 CE).',
              'Justice Party (South Indian Liberal Federation, 1916) pioneered communal reservation G.O. and Hindu Religious Endowments Act in Madras Presidency.',
            ],
            keyPointsTa: [
              'தொல்காப்பியம் மிகப்பழமையான தமிழ் இலக்கண நூல்; "யாதும் ஊரே யாவரும் கேளிர்" — கணியன் பூங்குன்றனார் (புறநானூறு 192).',
              'தஞ்சை பெரிய கோவில் முதலாம் இராஜராஜ சோழனால் கி.பி. 1010-ல் கட்டப்பட்டது.',
              'நீதிக்கட்சி (1916) வகுப்புவாரி இடஒதுக்கீடு மற்றும் இந்து அறநிலையச் சட்டத்தை முன்னெடுத்தது.',
            ],
            formulaOrRuleEn: 'Thirukkural: 133 Chapters × 10 Kurals = 1,330 Couplets (Aram 38, Porul 70, Inbam 25)',
            formulaOrRuleTa: 'திருக்குறள்: 133 அதிகாரம் × 10 குறள் = 1,330 (அறம் 38, பொருள் 70, இன்பம் 25)',
            examTipEn: 'Self-Respect Movement was started by Periyar E.V. Ramasamy in 1925.',
            examTipTa: 'சுயமரியாதை இயக்கம் பெரியார் ஈ.வெ.ரா-வால் 1925-ல் தொடங்கப்பட்டது.',
          ),
        ],
      ),

      // 6. General Science, NEET Biology & JEE Physics/Chemistry
      StudyModule(
        id: 'mod_science_neet_jee',
        titleEn: 'General Science, NEET Biology & JEE Physics/Chemistry',
        titleTa: 'பொது அறிவியல், NEET உயிரியல் & JEE இயற்பியல்/வேதியியல்',
        subtitleEn: 'NCERT-aligned concepts for RRB, TNPSC, SSC, NEET & JEE',
        subtitleTa: 'RRB, TNPSC, SSC, NEET & JEE தேர்வுகளுக்கான NCERT அறிவியல் குறிப்புகள்',
        domain: StudyDomain.science,
        targetExamIds: ['neet_ug', 'jee_main', 'rrb_ntpc', 'rrb_group_d', 'rrb_alp', 'tnpsc_group_2_4'],
        accentColorHex: 0xFF16A34A,
        estimatedReadMinutes: 7,
        concepts: [
          StudyConceptCard(
            titleEn: 'Biology: Cell Organelles, Human Heart & Genetics',
            titleTa: 'உயிரியல்: செல் உறுப்புகள், மனித இதயம் & மரபியல்',
            keyPointsEn: [
              'Mitochondria = Powerhouse (ATP); Lysosome = Suicidal Bag; Ribosome = Protein Factory.',
              'SA Node is the heart’s natural pacemaker; Nephron is the structural/functional unit of Kidney.',
              'Mendel’s Monohybrid Cross (Tt × Tt): Phenotypic ratio 3:1, Genotypic ratio 1:2:1. Universal blood donor = O⁻, recipient = AB⁺.',
            ],
            keyPointsTa: [
              'மைட்டோகாண்ட்ரியா = ஆற்றல் நிலையம் (ATP); லைசோசோம் = தற்கொலைப் பை; ரைபோசோம் = புரதத் தொழிற்சாலை.',
              'SA கணு = இதயத்தின் பேஸ்மேக்கர்; நெஃப்ரான் = சிறுநீரகத்தின் அடிப்படை அலகு.',
              'மெண்டல் ஒரு பண்புக் கலப்பு: புறத்தோற்ற விகிதம் 3:1, மரபணு விகிதம் 1:2:1. பொது கொடையாளர் = O⁻.',
            ],
            formulaOrRuleEn: 'Vitamins: A (Night blindness), B1 (Beriberi), C (Scurvy), D (Rickets), K (Blood Clotting)',
            formulaOrRuleTa: 'வைட்டமின்கள்: A (மாலைக்கண்), B1 (பெரிபெரி), C (ஸ்கர்வி), D (ரிக்கெட்ஸ்), K (இரத்தம் உறைதல்)',
            examTipEn: 'Fat-soluble vitamins are A, D, E, K ("KEDA"); water-soluble are B-complex and C.',
            examTipTa: 'கொழுப்பில் கரையும் வைட்டமின்கள்: A, D, E, K; நீரில் கரையும் வைட்டமின்கள்: B மற்றும் C.',
          ),
          StudyConceptCard(
            titleEn: 'Physics & Chemistry: Optics, Electrostatics & Hybridization',
            titleTa: 'இயற்பியல் & வேதியியல்: ஒளியியல், மின்னியல் & இனக்கலப்பு',
            keyPointsEn: [
              'Total Internal Reflection (TIR) powers optical fibers and diamond sparkle when light moves denser → rarer at i > ic.',
              'Projectile max horizontal range R_max = u²/g occurs at launch angle θ = 45°.',
              'Hybridization: CH₄ = sp³ (Tetrahedral 109.5°), BF₃/C₂H₄ = sp² (120°), BeCl₂/C₂H₂ = sp (Linear 180°).',
            ],
            keyPointsTa: [
              'முழு அக எதிரொளிப்பு (TIR): ஒளி அடர்மிகு ஊடகத்திலிருந்து அடர்குறை ஊடகத்திற்கு i > ic கோணத்தில் செல்லும்போது நிகழும்.',
              'எறிபொருளின் அதிகபட்ச கிடைமட்டத் தூரம் θ = 45° கோணத்தில் கிடைக்கும் (R_max = u²/g).',
              'இனக்கலப்பு: CH₄ = sp³ (109.5°), C₂H₄ = sp² (120°), C₂H₂ = sp (180°).',
            ],
            formulaOrRuleEn: 'Gauss Law: Φ = q_in / ε₀  |  Work W = F·d cos(θ) [W = 0 at 90°]  |  Ohm Law: V = I × R',
            formulaOrRuleTa: 'காஸ் விதி: Φ = q_in / ε₀  |  வேலை W = F·d cos(θ) [90°-ல் 0]  |  ஓம் விதி: V = I × R',
            examTipEn: 'SO₂ and NOx cause Acid Rain; Montreal Protocol protects Stratospheric Ozone from CFCs.',
            examTipTa: 'SO₂ மற்றும் NOx அமில மழையை உருவாக்கும்; மாண்ட்ரீல் ஒப்பந்தம் ஓசோனைப் பாதுகாக்கிறது.',
          ),
        ],
      ),

      // 7. General Tamil & English Grammar Mastery
      StudyModule(
        id: 'mod_languages',
        titleEn: 'General Tamil Ilakkanam & English Grammar Mastery',
        titleTa: 'பொதுத் தமிழ் இலக்கணம் & ஆங்கில இலக்கணக் குறிப்புகள்',
        subtitleEn: 'High-scoring rules for TNPSC, TNTET, SSC, Banking & CAT',
        subtitleTa: 'TNPSC, TNTET, SSC, வங்கி & CAT தேர்வுகளில் முழு மதிப்பெண் பெற',
        domain: StudyDomain.languages,
        targetExamIds: ['tnpsc_group_2_4', 'tnpsc_group_1', 'tntet_ctet', 'ssc_cgl', 'ssc_chsl', 'ibps_sbi_clerk'],
        accentColorHex: 0xFFD97706,
        estimatedReadMinutes: 6,
        concepts: [
          StudyConceptCard(
            titleEn: 'தமிழ் இலக்கணம்: எழுத்து, சொல் & பகுபத உறுப்புகள்',
            titleTa: 'தமிழ் இலக்கணம்: எழுத்து, சொல் & பகுபத உறுப்புகள்',
            keyPointsEn: [
              'Tamil Mei Ezhuthukkal (18 consonants) split into 3 groups of 6: Vallinam (கசடதபற), Mellinam (ஙஞணநமன), Idaiyinam (யரலவழள).',
              'Pagu-patha Uruppugal (6 components): Paguthi, Viguthi, Idainilai, Sandhi, Saariyai, Vikaaram.',
              'Uyirmei = 12 Uyir × 18 Mei = 216 letters; Total Tamil letters = 247 (including 1 Aaytham).',
            ],
            keyPointsTa: [
              'மெய்யெழுத்துக்கள் 18: வல்லினம் (கசடதபற), மெல்லினம் (ஙஞணநமன), இடையினம் (யரலவழள).',
              'பகுபத உறுப்புகள் 6: பகுதி, விகுதி, இடைநிலை, சந்தி, சாரியை, விகாரம்.',
              'உயிர் 12 + மெய் 18 + உயிர்மெய் 216 + ஆய்தம் 1 = மொத்தம் 247 தமிழ் எழுத்துக்கள்.',
            ],
            formulaOrRuleEn: 'வல்லினம்: க், ச், ட், த், ப், ற்  |  மெல்லினம்: ங், ஞ், ண், ந், ம், ன்  |  இடையினம்: ய், ர், ல், வ், ழ், ள்',
            formulaOrRuleTa: 'வல்லினம் (கசடதபற) | மெல்லினம் (ஙஞணநமன) | இடையினம் (யரலவழள)',
            examTipEn: 'In "வந்தனன்", வா(வ) = பகுதி, த்(ந்) = சந்தி(விகாரம்), த் = இறந்தகால இடைநிலை, அன் = சாரியை, அன் = ஆண்பால் விகுதி.',
            examTipTa: '"வந்தனன்" பிரித்துப் பார்த்தால் வா(வ) + த்(ந்) + த் + அன் + அன் என 6 உறுப்புகளும் எளிதில் புரியும்.',
          ),
          StudyConceptCard(
            titleEn: 'English Grammar: Subject-Verb Agreement, Voice & Vocabulary',
            titleTa: 'ஆங்கில இலக்கணம்: வினை இயைபு, செய்வினை-செயப்பாட்டுவினை & சொற்கள்',
            keyPointsEn: [
              '"Neither...nor" and "Either...or": The verb agrees with the CLOSER (second) subject.',
              'Collective nouns / titles take singular verb when acting as one unit; "Each / Every / One of the..." always take a SINGULAR verb.',
              'Passive Voice transformation keeps the SAME tense: Simple Past "designed" → "was designed".',
            ],
            keyPointsTa: [
              '"Neither...nor" / "Either...or" வாக்கியங்களில் வினைச்சொல் அருகிலுள்ள (இரண்டாவது) எழுவாய்க்கு ஏற்ப அமையும்.',
              '"Each / Every / One of the..." எப்போதும் ஒருமை (Singular) வினைச்சொல்லையே எடுக்கும்.',
              'Passive Voice மாற்றத்தில் காலம் (Tense) மாறாது: designed → was designed.',
            ],
            formulaOrRuleEn: 'Neither A nor B + [Verb matching B]  |  One of the + Plural Noun + Singular Verb',
            formulaOrRuleTa: 'Neither A nor B + [B-க்கு ஏற்ற Verb]  |  One of the + பன்மைப் பெயர் + ஒருமை வினை',
            examTipEn: 'Spot "Ephemeral" (short-lived) vs "Perpetual" (lasting forever) and "A blessing in disguise"!',
            examTipTa: 'முக்கிய சொற்கள்: Ephemeral = தற்காலிகமான; Perpetual = நிரந்தரமான.',
          ),
        ],
      ),

      // 8. Teaching Pedagogy (TNTET/TRB/NET) & Legal Reasoning (CLAT)
      StudyModule(
        id: 'mod_teaching_law',
        titleEn: 'Teaching Pedagogy (TET/TRB/NET) & Legal Reasoning (CLAT)',
        titleTa: 'கற்பித்தல் உளவியல் (TET/TRB/NET) & சட்ட அறிவு (CLAT)',
        subtitleEn: 'Educational psychology, NEP 2020, research & constitutional writs',
        subtitleTa: 'கல்வி உளவியல், NEP 2020, ஆராய்ச்சி முறைகள் & அரசியலமைப்பு நீதிப்பேராணைகள்',
        domain: StudyDomain.teachingLaw,
        targetExamIds: ['tntet_ctet', 'tn_trb_pg', 'ugc_net_paper1', 'clat_law'],
        accentColorHex: 0xFFDB2777,
        estimatedReadMinutes: 7,
        concepts: [
          StudyConceptCard(
            titleEn: 'Piaget, Vygotsky, Bloom & NEP 2020 Pedagogy',
            titleTa: 'பியாஜே, வைகோட்ஸ்கி, புளூம் & NEP 2020 கல்வி முறை',
            keyPointsEn: [
              'Piaget Stages: Sensorimotor (0–2, Object Permanence), Pre-operational (2–7), Concrete (7–11), Formal (11+).',
              'Vygotsky: Zone of Proximal Development (ZPD) & Scaffolding; Thorndike: Trial & Error (Readiness, Exercise, Effect).',
              'NEP 2020 replaces 10+2 with 5+3+3+4; Revised Bloom top level = Create; Formative = Assessment FOR Learning.',
            ],
            keyPointsTa: [
              'பியாஜே நிலைகள்: புலனியக்க (0–2, பொருள் நிலைத்தன்மை), முன்-செயல்பாடு (2–7), பருப்பொருள் (7–11), கருத்தியல் (11+).',
              'வைகோட்ஸ்கி: ZPD மற்றும் சாரக்கட்டு உதவி (Scaffolding); தார்ண்டைக்: முயன்று தவறிக் கற்றல்.',
              'NEP 2020: 5+3+3+4 முறை; புளூமின் உச்ச படிநிலை = உருவாக்குதல் (Create).',
            ],
            formulaOrRuleEn: 'Type I Error (α) = Rejecting TRUE H₀  |  Action Research = Plan → Act → Observe → Reflect',
            formulaOrRuleTa: 'Type I பிழை = உண்மையான H₀-ஐ நிராகரித்தல்  |  Action Research = வகுப்பறை உடனடித் தீர்வு',
            examTipEn: 'Distinguish Dyslexia (Reading), Dysgraphia (Writing), and Dyscalculia (Mathematics).',
            examTipTa: 'டிஸ்லெக்ஸியா (படித்தல்), டிஸ்கிராபியா (எழுதுதல்), டிஸ்கால்குலியா (கணிதம்) வேறுபாட்டை நினைவில் கொள்க.',
          ),
          StudyConceptCard(
            titleEn: 'CLAT Legal Maxims, Writs & Contract Fundamentals',
            titleTa: 'CLAT சட்டப் பழமொழிகள், நீதிப்பேராணைகள் & ஒப்பந்தச் சட்டம்',
            keyPointsEn: [
              '5 Writs (Art 32 SC / Art 226 HC): Habeas Corpus (unlawful detention), Mandamus (command public duty), Prohibition, Certiorari, Quo Warranto.',
              'Tort Law: Injuria Sine Damno (legal right infringed without money loss = Actionable); Damnum Sine Injuria = Not actionable.',
              'Contract Act Sec 11 (Mohori Bibee case): Agreement with a minor is Void ab initio; Crime requires Actus Reus + Mens Rea.',
            ],
            keyPointsTa: [
              '5 நீதிப்பேராணைகள் (பிரிவு 32 & 226): Habeas Corpus (சட்டவிரோதக் காவல்), Mandamus, Prohibition, Certiorari, Quo Warranto.',
              'Injuria Sine Damno = சட்ட உரிமை மீறப்பட்டால் நஷ்டம் இன்றியும் வழக்குத் தொடரலாம்.',
              'சிறாருடனான ஒப்பந்தம் ஆரம்பத்திலிருந்தே செல்லாது (Void ab initio).',
            ],
            formulaOrRuleEn: 'Actus Non Facit Reum Nisi Mens Sit Rea = Guilty Act + Guilty Mind required for crime',
            formulaOrRuleTa: 'குற்றத்திற்கு குற்றச் செயலும் (Actus Reus) குற்ற மனநிலையும் (Mens Rea) இரண்டும் அவசியம்',
            examTipEn: 'Notice Art 226 gives High Courts WIDER writ jurisdiction (Fundamental + Legal rights) than Art 32 (Fundamental rights only).',
            examTipTa: 'பிரிவு 226 உயர் நீதிமன்றத்திற்குப் பிரிவு 32-ஐ விடப் பரந்த நீதிப்பேராணை அதிகாரத்தை வழங்குகிறது.',
          ),
        ],
      ),
    ];
  }
}
