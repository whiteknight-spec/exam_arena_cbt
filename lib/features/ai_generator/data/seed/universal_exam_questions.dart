import '../../../exam_engine/domain/models/question.dart';

/// Comprehensive offline-first bilingual MCQ bank covering Engineering (TNEB AE,
/// TNPSC CESE, GATE, SSC JE, RRB JE), Teaching (TNTET/CTET, TN TRB, UGC NET),
/// and Entrance Exams (NEET UG, JEE Main, CAT/TANCET MBA, CLAT Law).
class UniversalExamQuestions {
  static List<Question> getQuestions() {
    return const [
      // =======================================================================
      // 1. TNEB / TANGEDCO AE — EEE (10 Questions)
      // =======================================================================
      Question(
        id: 'tneb_eee_01',
        subject: 'Electrical Machines',
        category: 'TNEB AE (EEE)',
        examType: 'tneb_ae_eee',
        questionEn:
            'A 4-pole, 50 Hz, 3-phase induction motor runs at 1440 RPM under full load. What is its percentage slip?',
        questionTa:
            '4-முனை (4-pole), 50 Hz, 3-கட்ட தூண்டல் மோட்டார் முழு சுமையில் 1440 RPM வேகத்தில் சுழன்றால் அதன் சறுக்கு (Slip) சதவீதம் என்ன?',
        optionsEn: ['4%', '2.5%', '5%', '6%'],
        optionsTa: ['4%', '2.5%', '5%', '6%'],
        correctIndex: 0,
        explanationEn:
            'Synchronous speed Ns = 120f / P = (120 × 50) / 4 = 1500 RPM. Percentage slip s = ((Ns - N) / Ns) × 100 = ((1500 - 1440) / 1500) × 100 = (60 / 1500) × 100 = 4%.',
        explanationTa:
            'ஒத்திசைவு வேகம் Ns = 120f / P = (120 × 50) / 4 = 1500 RPM. சறுக்கு s = ((1500 - 1440) / 1500) × 100 = 4%.',
        difficulty: 'easy',
      ),
      Question(
        id: 'tneb_eee_02',
        subject: 'Power Systems',
        category: 'TNEB AE (EEE)',
        examType: 'tneb_ae_eee',
        questionEn:
            'Which protective relay is primarily used for protection against internal incipient faults in oil-immersed power transformers?',
        questionTa:
            'எண்ணெயில் மூழ்கிய பவர் டிரான்ஸ்பார்மர்களில் ஏற்படும் உள் ஆரம்பகட்ட பழுதுகளைக் கண்டறிய முதன்மையாகப் பயன்படுத்தப்படும் பாதுகாப்பு ரிலே எது?',
        optionsEn: [
          'Buchholz Relay',
          'Mho Relay',
          'Thermal Overload Relay',
          'Negative Sequence Relay',
        ],
        optionsTa: [
          'புக்ஹோல்ஸ் ரிலே (Buchholz Relay)',
          'மோ ரிலே (Mho Relay)',
          'வெப்ப மிகை சுமை ரிலே',
          'எதிர்மறை வரிசை ரிலே',
        ],
        correctIndex: 0,
        explanationEn:
            'Buchholz relay is a gas-actuated relay placed between the main transformer tank and the conservator tank to detect internal faults like winding-to-winding short circuits and core heating.',
        explanationTa:
            'புக்ஹோல்ஸ் ரிலே என்பது பிரதான டிரான்ஸ்பார்மர் தொட்டிக்கும் கன்சர்வேட்டருக்கும் இடையே பொருத்தப்பட்டு உள் வாயு உருவாக்கம்/பழுதுகளைக் கண்டறியும்.',
        difficulty: 'easy',
      ),
      Question(
        id: 'tneb_eee_03',
        subject: 'Circuit Theory',
        category: 'TNEB AE (EEE)',
        examType: 'tneb_ae_eee',
        questionEn:
            'According to the Maximum Power Transfer Theorem for a DC circuit, maximum power is transferred from source to load when:',
        questionTa:
            'நேரடி மின்னோட்ட (DC) சுற்றில் அதிகபட்ச திறன் பரிமாற்றத் தேற்றத்தின்படி, மூலத்திலிருந்து சுமைக்கு (Load) எப்போது அதிகபட்ச திறன் கடத்தப்படும்?',
        optionsEn: [
          'Load resistance equals Thevenin equivalent resistance (RL = Rth)',
          'Load resistance is zero (RL = 0)',
          'Load resistance is half of source resistance (RL = 0.5 Rth)',
          'Load resistance is infinite',
        ],
        optionsTa: [
          'சுமை மின்தடை தேவனின் சமமான மின்தடைக்கு சமமாக இருக்கும்போது (RL = Rth)',
          'சுமை மின்தடை பூஜ்யமாக இருக்கும்போது',
          'சுமை மின்தடை பாதி அளவாக இருக்கும்போது',
          'சுமை மின்தடை முடிவிலியாக இருக்கும்போது',
        ],
        correctIndex: 0,
        explanationEn:
            'In DC circuits, maximum power Pmax = Vth² / (4 Rth) occurs when RL = Rth, yielding an efficiency of 50%.',
        explanationTa:
            'DC சுற்றில் RL = Rth ஆக இருக்கும்போது அதிகபட்ச திறன் Pmax = Vth² / (4 Rth) கிடைக்கும் (திறன் 50%).',
        difficulty: 'easy',
      ),
      Question(
        id: 'tneb_eee_04',
        subject: 'Power Systems',
        category: 'TNEB AE (EEE)',
        examType: 'tneb_ae_eee',
        questionEn:
            'The Ferranti effect occurs in long transmission lines when the receiving-end voltage is higher than the sending-end voltage under which condition?',
        questionTa:
            'நீண்ட மின் தொடரமைப்புக் கம்பிகளில் (Transmission Lines) பெரான்டி விளைவு (Ferranti Effect) எந்த நிலையில் பெறுநர் முனை மின்னழுத்தத்தை அனுப்புநர் முனையை விட அதிகரிக்கச் செய்கிறது?',
        optionsEn: [
          'No-load or lightly loaded condition',
          'Full lagging inductive load condition',
          'Dead short-circuit condition',
          'Unity power factor heavy load',
        ],
        optionsTa: [
          'சுமையற்ற அல்லது மிகக் குறைந்த சுமை நிலையில் (No-load / Light load)',
          'முழு தூண்டல் சுமை நிலையில்',
          'குறுக்குச் சுற்று (Short-circuit) நிலையில்',
          'ஒற்றை திறன் காரணி அதிக சுமை நிலையில்',
        ],
        correctIndex: 0,
        explanationEn:
            'On long lines under no-load or light load, the shunt capacitive charging current flows through the line inductance, producing a voltage rise at the receiving end.',
        explanationTa:
            'சுமையற்ற நிலையில் மின்தேக்கி மின்னோட்டம் (Charging Current) மின் கம்பியின் தூண்டல் வழியே பாய்வதால் பெறுநர் முனையில் மின்னழுத்தம் உயர்கிறது.',
        difficulty: 'medium',
      ),
      Question(
        id: 'tneb_eee_05',
        subject: 'Electrical Machines',
        category: 'TNEB AE (EEE)',
        examType: 'tneb_ae_eee',
        questionEn:
            'In a single-phase transformer, copper loss at full load is 1600 W. What will be the copper loss at half (1/2) full load?',
        questionTa:
            'ஒரு ஒற்றை-கட்ட மின்மாற்றியில் (Transformer) முழு சுமையில் செப்பு இழப்பு (Copper Loss) 1600 W எனில், பாதி (1/2) சுமையில் செப்பு இழப்பு எவ்வளவு?',
        optionsEn: ['400 W', '800 W', '200 W', '1200 W'],
        optionsTa: ['400 W', '800 W', '200 W', '1200 W'],
        correctIndex: 0,
        explanationEn:
            'Copper loss is proportional to the square of the load fraction (I²R). At half load (x = 1/2), Pcu = (1/2)² × 1600 = (1/4) × 1600 = 400 W.',
        explanationTa:
            'செப்பு இழப்பு சுமை விகிதத்தின் வர்க்கத்திற்கு நேர்விகிதத்தில் இருக்கும்: Pcu = (1/2)² × 1600 = 400 W.',
        difficulty: 'medium',
      ),
      Question(
        id: 'tneb_eee_06',
        subject: 'Electrical Measurements',
        category: 'TNEB AE (EEE)',
        examType: 'tneb_ae_eee',
        questionEn:
            'In the two-wattmeter method of measuring 3-phase balanced power, one wattmeter reads zero and the other reads total power when the load power factor is:',
        questionTa:
            '3-கட்ட சமநிலை திறனை அளவிடும் இரு-வாட்மீட்டர் முறையில், ஒரு வாட்மீட்டர் பூஜ்யத்தையும் மற்றொன்று முழு திறனையும் காட்டும்போது சுமையின் திறன் காரணி (Power Factor) என்ன?',
        optionsEn: ['0.5', '1.0', '0.866', '0.0'],
        optionsTa: ['0.5', '1.0', '0.866', '0.0'],
        correctIndex: 0,
        explanationEn:
            'W2 = VL IL cos(30° + φ). When φ = 60°, cos(90°) = 0, so W2 = 0. Power factor = cos(60°) = 0.5.',
        explanationTa:
            'φ = 60° ஆகும்போது cos(30° + 60°) = cos(90°) = 0 என்பதால் ஒரு வாட்மீட்டர் 0 காட்டும். திறன் காரணி cos(60°) = 0.5.',
        difficulty: 'medium',
      ),
      Question(
        id: 'tneb_eee_07',
        subject: 'Control Systems',
        category: 'TNEB AE (EEE)',
        examType: 'tneb_ae_eee',
        questionEn:
            'For a unity-feedback Type-1 control system, what is the steady-state error for a unit step input?',
        questionTa:
            'ஒற்றை பின்னூட்ட Type-1 கட்டுப்பாட்டு அமைப்பிற்கு, அலகு படி (Unit Step) உள்ளீட்டிற்கான நிலைத்த பிழை (Steady-State Error) என்ன?',
        optionsEn: ['Zero (0)', 'Infinite (∞)', '1 / Kv', '1 / (1 + Kp)'],
        optionsTa: ['பூஜ்யம் (0)', 'முடிவிலி (∞)', '1 / Kv', '1 / (1 + Kp)'],
        correctIndex: 0,
        explanationEn:
            'For a Type-1 system (one pole at origin), position error constant Kp = ∞, so steady-state error ess = 1 / (1 + Kp) = 0 for a step input.',
        explanationTa:
            'Type-1 அமைப்பில் Kp = ∞ என்பதால் படி உள்ளீட்டிற்கான நிலைத்த பிழை ess = 1 / (1 + ∞) = 0 ஆகும்.',
        difficulty: 'medium',
      ),
      Question(
        id: 'tneb_eee_08',
        subject: 'Power Electronics',
        category: 'TNEB AE (EEE)',
        examType: 'tneb_ae_eee',
        questionEn:
            'Which statement is true regarding Latching Current (IL) and Holding Current (IH) of an SCR (Thyristor)?',
        questionTa:
            'ஒரு SCR (தைரிஸ்டர்)-இன் லாச்சிங் மின்னோட்டம் (IL) மற்றும் ஹோல்டிங் மின்னோட்டம் (IH) பற்றிய சரியான கூற்று எது?',
        optionsEn: [
          'Latching current is always greater than Holding current (IL > IH)',
          'Holding current is always greater than Latching current (IH > IL)',
          'Latching current is associated with turn-off process',
          'Both IL and IH are equal to zero in ON state',
        ],
        optionsTa: [
          'லாச்சிங் மின்னோட்டம் எப்போதும் ஹோல்டிங் மின்னோட்டத்தை விட அதிகம் (IL > IH)',
          'ஹோல்டிங் மின்னோட்டம் எப்போதும் அதிகம் (IH > IL)',
          'லாச்சிங் மின்னோட்டம் Turn-off செயல்முறையுடன் தொடர்புடையது',
          'இரண்டும் ON நிலையில் பூஜ்யமாக இருக்கும்',
        ],
        correctIndex: 0,
        explanationEn:
            'Latching current (IL) is associated with turn-ON and is typically 2 to 3 times larger than Holding current (IH), which is associated with turn-OFF.',
        explanationTa:
            'IL என்பது Turn-ON உடன் தொடர்புடையது; IH என்பது Turn-OFF உடன் தொடர்புடையது. பொதுவாக IL ஆனது IH-ஐ விட 2–3 மடங்கு அதிகமாக இருக்கும்.',
        difficulty: 'medium',
      ),
      Question(
        id: 'tneb_eee_09',
        subject: 'Engineering Mathematics',
        category: 'Engineering Mathematics',
        examType: 'tneb_ae_eee',
        questionEn:
            'The sum of the eigenvalues of a square matrix is always equal to its:',
        questionTa:
            'ஒரு சதுர அணியின் (Square Matrix) ஐகன் மதிப்புகளின் (Eigenvalues) கூடுதல் எப்போதும் எதற்குச் சமமாக இருக்கும்?',
        optionsEn: [
          'Trace (sum of main diagonal elements)',
          'Determinant',
          'Rank',
          'Inverse determinant',
        ],
        optionsTa: [
          'மூலைவிட்ட உறுப்புகளின் கூடுதல் (Trace)',
          'அணிக்கோவை (Determinant)',
          'அணியின் தரம் (Rank)',
          'நேர்மாறு அணிக்கோவை',
        ],
        correctIndex: 0,
        explanationEn:
            'A fundamental linear algebra property: Sum of eigenvalues = Trace(A), and Product of eigenvalues = Determinant(A).',
        explanationTa:
            'நேரியல் இயற்கணித விதிப்படி: ஐகன் மதிப்புகளின் கூடுதல் = Trace(A), மற்றும் பெருக்கல் = Determinant(A).',
        difficulty: 'easy',
      ),
      Question(
        id: 'tneb_eee_10',
        subject: 'Circuit Theory',
        category: 'TNEB AE (EEE)',
        examType: 'tneb_ae_eee',
        questionEn:
            'At resonance in a series RLC circuit, the circuit impedance is purely resistive and the power factor is:',
        questionTa:
            'தொடர் RLC சுற்றில் ஒத்ததிர்வு (Resonance) நிலையில் சுற்றின் மின்மறுப்பு முழுதும் மின்தடையாக இருந்து திறன் காரணி என்னவாக இருக்கும்?',
        optionsEn: ['Unity (1)', 'Zero (0)', '0.5 lagging', '0.707 leading'],
        optionsTa: ['ஒன்று (Unity = 1)', 'பூஜ்யம் (0)', '0.5 பின்தங்கியது', '0.707 முந்தியது'],
        correctIndex: 0,
        explanationEn:
            'At series resonance, XL = XC so net reactance X = 0, impedance Z = R (minimum), phase angle φ = 0°, and power factor cos(0°) = 1.',
        explanationTa:
            'தொடர் ஒத்ததிர்வில் XL = XC என்பதால் மின்தடை R மட்டுமே இருக்கும்; கட்டக் கோணம் φ = 0° மற்றும் திறன் காரணி = 1.',
        difficulty: 'easy',
      ),

      // =======================================================================
      // 2. TNEB / TANGEDCO AE — ECE (6 Questions)
      // =======================================================================
      Question(
        id: 'tneb_ece_01',
        subject: 'Digital Electronics',
        category: 'TNEB AE (ECE)',
        examType: 'tneb_ae_ece',
        questionEn:
            'Which pair of logic gates is known as Universal Gates because any Boolean function can be implemented using them alone?',
        questionTa:
            'எந்த தர்க்க வாயில்களின் (Logic Gates) இணை பொது வாயில்கள் (Universal Gates) என அழைக்கப்படுகிறது?',
        optionsEn: [
          'NAND and NOR gates',
          'AND and OR gates',
          'XOR and XNOR gates',
          'NOT and AND gates',
        ],
        optionsTa: [
          'NAND மற்றும் NOR வாயில்கள்',
          'AND மற்றும் OR வாயில்கள்',
          'XOR மற்றும் XNOR வாயில்கள்',
          'NOT மற்றும் AND வாயில்கள்',
        ],
        correctIndex: 0,
        explanationEn:
            'NAND and NOR gates are Universal Gates because NOT, AND, OR, XOR, and any combinational or sequential circuit can be constructed solely from either NAND or NOR gates.',
        explanationTa:
            'NAND அல்லது NOR வாயில்களை மட்டுமே பயன்படுத்தி அனைத்து பூலியன் செயல்பாடுகளையும் உருவாக்க முடியும் என்பதால் அவை பொது வாயில்கள் எனப்படுகின்றன.',
        difficulty: 'easy',
      ),
      Question(
        id: 'tneb_ece_02',
        subject: 'Signals & Systems',
        category: 'TNEB AE (ECE)',
        examType: 'tneb_ae_ece',
        questionEn:
            'According to the Nyquist Sampling Theorem, a band-limited signal with maximum frequency fm must be sampled at a rate fs such that:',
        questionTa:
            'நைகுவிஸ்ட் மாதிரி எடுக்கும் தேற்றத்தின்படி (Nyquist Theorem), அதிகபட்ச அதிர்வெண் fm கொண்ட சைகையைப் பிழையின்றி மீட்டெடுக்க மாதிரி எடுக்கும் வீதம் fs எவ்வளவு இருக்க வேண்டும்?',
        optionsEn: ['fs ≥ 2 fm', 'fs = fm / 2', 'fs < fm', 'fs = fm'],
        optionsTa: ['fs ≥ 2 fm', 'fs = fm / 2', 'fs < fm', 'fs = fm'],
        correctIndex: 0,
        explanationEn:
            'To avoid aliasing and allow exact reconstruction, the sampling frequency fs must be at least twice the highest frequency component (fs ≥ 2 fm).',
        explanationTa:
            'அலையாசிங் (Aliasing) தவிர்த்து சைகையை முழுமையாக மீட்டெடுக்க மாதிரி அதிர்வெண் fs ≥ 2 fm ஆக இருக்க வேண்டும்.',
        difficulty: 'easy',
      ),
      Question(
        id: 'tneb_ece_03',
        subject: 'Analog Electronics',
        category: 'TNEB AE (ECE)',
        examType: 'tneb_ae_ece',
        questionEn:
            'For an ideal Operational Amplifier (Op-Amp), what are the values of Input Impedance and Common-Mode Rejection Ratio (CMRR)?',
        questionTa:
            'ஒரு சிறந்த செயல்பாட்டு பெருக்கியின் (Ideal Op-Amp) உள்ளீட்டு மின்மறுப்பு மற்றும் பொது-முறை நிராகரிப்பு விகிதம் (CMRR) மதிப்புகள் யாவை?',
        optionsEn: [
          'Infinite Input Impedance and Infinite CMRR',
          'Zero Input Impedance and Infinite CMRR',
          'Infinite Input Impedance and Zero CMRR',
          'Zero Input Impedance and Zero CMRR',
        ],
        optionsTa: [
          'முடிவிலி (Infinite) உள்ளீட்டு மின்மறுப்பு மற்றும் முடிவிலி CMRR',
          'பூஜ்ய உள்ளீட்டு மின்மறுப்பு மற்றும் முடிவிலி CMRR',
          'முடிவிலி உள்ளீட்டு மின்மறுப்பு மற்றும் பூஜ்ய CMRR',
          'இரண்டும் பூஜ்யம்',
        ],
        correctIndex: 0,
        explanationEn:
            'An ideal Op-Amp has infinite open-loop gain, infinite input impedance, zero output impedance, infinite bandwidth, and infinite CMRR.',
        explanationTa:
            'ஒரு சிறந்த Op-Amp முடிவிலி உள்ளீட்டு மின்மறுப்பு, பூஜ்ய வெளியீட்டு மின்மறுப்பு மற்றும் முடிவிலி CMRR கொண்டிருக்கும்.',
        difficulty: 'easy',
      ),
      Question(
        id: 'tneb_ece_04',
        subject: 'Communication Systems',
        category: 'TNEB AE (ECE)',
        examType: 'tneb_ae_ece',
        questionEn:
            'In Amplitude Modulation (AM), if modulation index μ = 1 and carrier power is Pc, what is the total transmitted power Pt?',
        questionTa:
            'வீச்சு பண்பேற்றத்தில் (AM), பண்பேற்ற குறியீடு μ = 1 மற்றும் கேரியர் திறன் Pc எனில், மொத்த கடத்தப்படும் திறன் Pt எவ்வளவு?',
        optionsEn: ['1.5 Pc', '2.0 Pc', '1.25 Pc', '0.5 Pc'],
        optionsTa: ['1.5 Pc', '2.0 Pc', '1.25 Pc', '0.5 Pc'],
        correctIndex: 0,
        explanationEn:
            'AM total power Pt = Pc (1 + μ² / 2). Substituting μ = 1 gives Pt = Pc (1 + 0.5) = 1.5 Pc.',
        explanationTa:
            'AM மொத்த திறன் Pt = Pc (1 + μ² / 2). இதில் μ = 1 எனப் பிரதியிட்டால் Pt = 1.5 Pc கிடைக்கும்.',
        difficulty: 'medium',
      ),
      Question(
        id: 'tneb_ece_05',
        subject: 'Microprocessors',
        category: 'TNEB AE (ECE)',
        examType: 'tneb_ae_ece',
        questionEn:
            'In the Intel 8085 microprocessor, which hardware interrupt has the highest priority and is non-maskable?',
        questionTa:
            'இன்டெல் 8085 நுண்செயலியில் (Microprocessor) மிக உயர்ந்த முன்னுரிமை கொண்ட மறைக்க முடியாத (Non-maskable) குறுக்கீடு எது?',
        optionsEn: ['TRAP', 'RST 7.5', 'INTR', 'RST 5.5'],
        optionsTa: ['TRAP', 'RST 7.5', 'INTR', 'RST 5.5'],
        correctIndex: 0,
        explanationEn:
            'TRAP is the highest-priority vectored hardware interrupt in 8085 (vector address 0024H) and is non-maskable (both edge and level triggered).',
        explanationTa:
            'TRAP என்பது 8085-ல் மிக உயர்ந்த முன்னுரிமை கொண்ட மறைக்க முடியாத (Non-maskable) குறுக்கீடு ஆகும்.',
        difficulty: 'medium',
      ),
      Question(
        id: 'tneb_ece_06',
        subject: 'Semiconductor Devices',
        category: 'TNEB AE (ECE)',
        examType: 'tneb_ae_ece',
        questionEn:
            'A Zener diode is primarily operated in which bias region when used as a voltage regulator?',
        questionTa:
            'மின்னழுத்த சீராக்கியாக (Voltage Regulator) பயன்படுத்தப்படும்போது ஜீனர் டையோடு எந்த சார்பு பகுதியில் இயக்கப்படுகிறது?',
        optionsEn: [
          'Reverse breakdown region',
          'Forward active region',
          'Zero-bias depletion region',
          'Saturation region',
        ],
        optionsTa: [
          'எதிர்-சார்பு முறிவுப் பகுதி (Reverse Breakdown Region)',
          'முன்-சார்பு பகுதி',
          'பூஜ்ய-சார்பு பகுதி',
          'செறிவுப் பகுதி',
        ],
        correctIndex: 0,
        explanationEn:
            'In reverse breakdown (Zener breakdown), voltage across the Zener diode remains nearly constant despite wide changes in current, ideal for voltage regulation.',
        explanationTa:
            'எதிர்-சார்பு முறிவு நிலையில் மின்னோட்டம் மாறினாலும் ஜீனர் டையோடின் குறுக்கே மின்னழுத்தம் மாறாமல் நிலைத்திருக்கும்.',
        difficulty: 'easy',
      ),

      // =======================================================================
      // 3. TNEB / TANGEDCO AE — CIVIL (6 Questions)
      // =======================================================================
      Question(
        id: 'tneb_civ_01',
        subject: 'Concrete Technology',
        category: 'TNEB AE (Civil)',
        examType: 'tneb_ae_civil',
        questionEn:
            'As per IS 269 / IS 12269, what is the minimum initial setting time of Ordinary Portland Cement (OPC)?',
        questionTa:
            'IS தரநிலையின்படி சாதாரண போர்ட்லேண்ட் சிமெண்டின் (OPC) குறைந்தபட்ச ஆரம்ப இறுகும் நேரம் (Initial Setting Time) எவ்வளவு?',
        optionsEn: ['30 minutes', '10 minutes', '60 minutes', '600 minutes'],
        optionsTa: ['30 நிமிடங்கள்', '10 நிமிடங்கள்', '60 நிமிடங்கள்', '600 நிமிடங்கள்'],
        correctIndex: 0,
        explanationEn:
            'For Ordinary Portland Cement (OPC), initial setting time must not be less than 30 minutes, and final setting time must not exceed 600 minutes (10 hours).',
        explanationTa:
            'OPC சிமெண்டின் குறைந்தபட்ச ஆரம்ப இறுகும் நேரம் 30 நிமிடங்கள்; இறுதி இறுகும் நேரம் அதிகபட்சம் 600 நிமிடங்கள் (10 மணி நேரம்).',
        difficulty: 'easy',
      ),
      Question(
        id: 'tneb_civ_02',
        subject: 'Strength of Materials',
        category: 'TNEB AE (Civil)',
        examType: 'tneb_ae_civil',
        questionEn:
            'A cantilever beam of span L carries a uniformly distributed load (UDL) of w per unit length. What is the maximum bending moment at the fixed end?',
        questionTa:
            'L நீளமுள்ள ஒரு கான்டிலீவர் விட்டத்தின் (Cantilever Beam) முழு நீளத்திற்கும் w என்ற சீரான சுமை (UDL) செயல்பட்டால், நிலையான முனையில் அதிகபட்ச வளைவுத் திருப்புத்திறன் (Max Bending Moment) எவ்வளவு?',
        optionsEn: ['wL² / 2', 'wL² / 8', 'wL² / 12', 'wL / 2'],
        optionsTa: ['wL² / 2', 'wL² / 8', 'wL² / 12', 'wL / 2'],
        correctIndex: 0,
        explanationEn:
            'For a cantilever with UDL w over span L, total load = wL acting at centroid L/2 from the fixed end, so Mmax = wL × (L/2) = wL² / 2.',
        explanationTa:
            'மொத்த சுமை wL, மையம் L/2 தூரத்தில் செயல்படுவதால் அதிகபட்ச வளைவுத் திருப்புத்திறன் = wL² / 2.',
        difficulty: 'medium',
      ),
      Question(
        id: 'tneb_civ_03',
        subject: 'Geotechnical Engineering',
        category: 'TNEB AE (Civil)',
        examType: 'tneb_ae_civil',
        questionEn:
            'If the void ratio (e) of a soil sample is 0.50, what is its porosity (n)?',
        questionTa:
            'ஒரு மண் மாதிரியின் வெற்றிட விகிதம் (Void Ratio, e) 0.50 எனில், அதன் நுண்துளைத்தன்மை (Porosity, n) என்ன?',
        optionsEn: ['33.33% (1/3)', '50%', '25%', '66.67%'],
        optionsTa: ['33.33% (1/3)', '50%', '25%', '66.67%'],
        correctIndex: 0,
        explanationEn:
            'Porosity n = e / (1 + e) = 0.5 / (1 + 0.5) = 0.5 / 1.5 = 1/3 ≈ 33.33%.',
        explanationTa:
            'நுண்துளைத்தன்மை n = e / (1 + e) = 0.5 / 1.5 = 1/3 = 33.33%.',
        difficulty: 'easy',
      ),
      Question(
        id: 'tneb_civ_04',
        subject: 'Surveying',
        category: 'TNEB AE (Civil)',
        examType: 'tneb_ae_civil',
        questionEn:
            'What is the standard length of a Metric Engineer’s / Revenue Survey Gunter’s chain (in feet) used to measure acres directly?',
        questionTa:
            'நில அளவையில் ஏக்கர் கணக்கிடுவதற்கு நேரடியாகப் பயன்படும் கன்டர் சங்கிலியின் (Gunter’s Chain) நீளம் எத்தனை அடி?',
        optionsEn: ['66 feet (100 links)', '100 feet', '33 feet', '20 meters'],
        optionsTa: ['66 அடி (100 இணைப்புகள்)', '100 அடி', '33 அடி', '20 மீட்டர்'],
        correctIndex: 0,
        explanationEn:
            'A Gunter’s chain is 66 feet long divided into 100 links (each 0.66 ft). 10 square Gunter’s chains = 1 acre (43,560 sq ft).',
        explanationTa:
            'கன்டர் சங்கிலியின் நீளம் 66 அடி (100 இணைப்புகள்). 10 சதுர கன்டர் சங்கிலிகள் = 1 ஏக்கர்.',
        difficulty: 'medium',
      ),
      Question(
        id: 'tneb_civ_05',
        subject: 'Environmental Engineering',
        category: 'TNEB AE (Civil)',
        examType: 'tneb_ae_civil',
        questionEn:
            'In water treatment, the main purpose of adding Alum (Aluminium Sulphate) is:',
        questionTa:
            'குடிநீர் சுத்திகரிப்பில் ஆலம் (Alum - அலுமினியம் சல்பேட்) சேர்ப்பதன் முக்கிய நோக்கம் என்ன?',
        optionsEn: [
          'Coagulation of suspended colloidal impurities',
          'Disinfection of bacteria by chlorination',
          'Removing permanent hardness',
          'Increasing dissolved oxygen',
        ],
        optionsTa: [
          'மிதக்கும் நுண்துகள்களை உறையச் செய்தல் (Coagulation)',
          'பாக்டீரியாக்களை கிருமி நீக்கம் செய்தல்',
          'நிரந்தரக் கடினத்தன்மையை நீக்குதல்',
          'கரைந்த ஆக்ஸிஜனை அதிகரித்தல்',
        ],
        correctIndex: 0,
        explanationEn:
            'Alum acts as a chemical coagulant that neutralizes negatively charged colloidal particles, forming flocs that settle down during sedimentation.',
        explanationTa:
            'ஆலம் ஒரு உறைபொருளாக (Coagulant) செயல்பட்டு நீரில் மிதக்கும் நுண்துகள்களைத் திரளச் செய்து அடியில் படிய வைக்கிறது.',
        difficulty: 'easy',
      ),
      Question(
        id: 'tneb_civ_06',
        subject: 'Fluid Mechanics',
        category: 'TNEB AE (Civil)',
        examType: 'tneb_ae_civil',
        questionEn:
            'For a rectangular open channel of width B and depth y, the hydraulic efficiency is maximum when:',
        questionTa:
            'B அகலமும் y ஆழமும் கொண்ட செவ்வக திறந்த கால்வாயில், அதிகபட்ச நீரியல் திறன் (Most Economical Section) எப்போது கிடைக்கும்?',
        optionsEn: ['B = 2y (Width = 2 × Depth)', 'B = y', 'B = 4y', 'y = 2B'],
        optionsTa: ['B = 2y (அகலம் = 2 × ஆழம்)', 'B = y', 'B = 4y', 'y = 2B'],
        correctIndex: 0,
        explanationEn:
            'For the most economical rectangular channel, wetted perimeter P = B + 2y is minimized when B = 2y and hydraulic radius R = y / 2.',
        explanationTa:
            'மிகச் சிக்கனமான செவ்வக கால்வாயில் அகலம் B = 2y மற்றும் நீரியல் ஆரம் R = y / 2 ஆக இருக்க வேண்டும்.',
        difficulty: 'medium',
      ),

      // =======================================================================
      // 4. TNEB / TANGEDCO AE — MECHANICAL (6 Questions)
      // =======================================================================
      Question(
        id: 'tneb_mech_01',
        subject: 'Thermodynamics',
        category: 'TNEB AE (Mechanical)',
        examType: 'tneb_ae_mech',
        questionEn:
            'A reversible Carnot heat engine operates between a source at 627°C and a sink at 27°C. What is its thermal efficiency?',
        questionTa:
            'ஒரு மீள் கார்னோ வெப்ப இயந்திரம் 627°C வெப்ப மூலத்திற்கும் 27°C வெப்ப ஏற்பிக்கும் இடையே செயல்பட்டால் அதன் வெப்பத் திறன் என்ன?',
        optionsEn: ['66.67%', '95.69%', '50.00%', '33.33%'],
        optionsTa: ['66.67%', '95.69%', '50.00%', '33.33%'],
        correctIndex: 0,
        explanationEn:
            'Convert to Kelvin: TH = 627 + 273 = 900 K, TL = 27 + 273 = 300 K. Efficiency η = 1 - (TL / TH) = 1 - (300 / 900) = 2/3 = 66.67%.',
        explanationTa:
            'கெல்வினுக்கு மாற்றவும்: TH = 900 K, TL = 300 K. திறன் η = 1 - (300/900) = 2/3 = 66.67%.',
        difficulty: 'medium',
      ),
      Question(
        id: 'tneb_mech_02',
        subject: 'Fluid Mechanics',
        category: 'TNEB AE (Mechanical)',
        examType: 'tneb_ae_mech',
        questionEn:
            'In laminar flow through a circular pipe, the Reynolds number (Re) is always:',
        questionTa:
            'வட்டக் குழாய் வழியாகச் செல்லும் சீரான பாய்வில் (Laminar Flow) ரெனால்ட்ஸ் எண் (Re) எப்போது எதைவிடக் குறைவாக இருக்கும்?',
        optionsEn: ['Less than 2000', 'Between 2000 and 4000', 'Greater than 4000', 'Equal to 10,000'],
        optionsTa: ['2000-ஐ விடக் குறைவு', '2000 முதல் 4000 வரை', '4000-க்கு மேல்', '10,000-க்கு சமம்'],
        correctIndex: 0,
        explanationEn:
            'For internal pipe flow: Re < 2000 is Laminar flow, 2000–4000 is Transitional flow, and Re > 4000 is Turbulent flow.',
        explanationTa:
            'குழாய் பாய்வில் Re < 2000 என்பது சீரான பாய்வு (Laminar), 2000–4000 மாறுநிலை, Re > 4000 கொந்தளிப்புப் பாய்வு (Turbulent).',
        difficulty: 'easy',
      ),
      Question(
        id: 'tneb_mech_03',
        subject: 'Theory of Machines',
        category: 'TNEB AE (Mechanical)',
        examType: 'tneb_ae_mech',
        questionEn:
            'A simple four-bar planar linkage with 4 links and 4 revolute pairs has how many degrees of freedom (DOF)?',
        questionTa:
            '4 இணைப்புகளும் 4 சுழல் இணைகளும் கொண்ட எளிய நான்கு-தண்டு இணைப்பின் (Four-bar Linkage) சுதந்திரப் படிகள் (Degrees of Freedom) எத்தனை?',
        optionsEn: ['1', '2', '0', '3'],
        optionsTa: ['1', '2', '0', '3'],
        correctIndex: 0,
        explanationEn:
            'Using Grübler/Kutzbach criterion: DOF = 3(L - 1) - 2j - h = 3(4 - 1) - 2(4) - 0 = 9 - 8 = 1.',
        explanationTa:
            'குட்ஸ்பாக் சமன்பாட்டின்படி: DOF = 3(4 - 1) - 2(4) = 9 - 8 = 1.',
        difficulty: 'easy',
      ),
      Question(
        id: 'tneb_mech_04',
        subject: 'Heat Transfer',
        category: 'TNEB AE (Mechanical)',
        examType: 'tneb_ae_mech',
        questionEn:
            'According to Stefan-Boltzmann law, the total thermal radiation emitted by a black body per unit area is proportional to:',
        questionTa:
            'ஸ்டீபன்-போல்ட்ஸ்மேன் விதியின்படி, ஒரு கரும்பொருளிலிருந்து வெளிப்படும் மொத்த வெப்பக் கதிர்வீச்சு அதன் தனி வெப்பநிலையின் எத்தனையாவது அடுக்கிற்கு நேர்விகிதத்தில் இருக்கும்?',
        optionsEn: [
          'Fourth power of absolute temperature (T⁴)',
          'Square of absolute temperature (T²)',
          'First power of temperature (T)',
          'Inverse square of temperature (1/T²)',
        ],
        optionsTa: [
          'தனி வெப்பநிலையின் நான்காவது அடுக்கு (T⁴)',
          'வெப்பநிலையின் வர்க்கம் (T²)',
          'முதல் அடுக்கு (T)',
          'எதிர் வர்க்கம் (1/T²)',
        ],
        correctIndex: 0,
        explanationEn:
            'Stefan-Boltzmann law states Eb = σ T⁴, where σ = 5.67 × 10⁻⁸ W/(m²·K⁴) and T is absolute temperature in Kelvin.',
        explanationTa:
            'ஸ்டீபன்-போல்ட்ஸ்மேன் விதிப்படி Eb = σ T⁴; இதில் T என்பது கெல்வின் வெப்பநிலை.',
        difficulty: 'easy',
      ),
      Question(
        id: 'tneb_mech_05',
        subject: 'Fluid Machinery',
        category: 'TNEB AE (Mechanical)',
        examType: 'tneb_ae_mech',
        questionEn:
            'Which hydraulic turbine is an impulse turbine best suited for very high heads and low discharge?',
        questionTa:
            'மிக அதிக நீர்மட்ட உயரம் (High Head) மற்றும் குறைந்த நீர் வெளியேற்றத்திற்கு ஏற்ற உந்து விசையாழி (Impulse Turbine) எது?',
        optionsEn: ['Pelton Wheel', 'Francis Turbine', 'Kaplan Turbine', 'Propeller Turbine'],
        optionsTa: ['பெல்டன் சக்கரம் (Pelton Wheel)', 'பிரான்சிஸ் டர்பைன்', 'கப்ளான் டர்பைன்', 'புரொப்பல்லர் டர்பைன்'],
        correctIndex: 0,
        explanationEn:
            'Pelton wheel is a tangential-flow impulse turbine used for high heads (>300 m) and low discharge. Kaplan is for low heads and high discharge.',
        explanationTa:
            'பெல்டன் சக்கரம் அதிக உயரத்திற்கும் (High Head) குறைந்த நீரோட்டத்திற்கும் பயன்படும் உந்து விசையாழியாகும்.',
        difficulty: 'easy',
      ),
      Question(
        id: 'tneb_mech_06',
        subject: 'Thermodynamics',
        category: 'TNEB AE (Mechanical)',
        examType: 'tneb_ae_mech',
        questionEn:
            'For an ideal gas undergoing a throttling (Joule-Thomson) expansion process, which property remains strictly constant?',
        questionTa:
            'ஒரு சிறந்த வாயுவின் த்ராட்லிங் (Throttling) விரிவாக்கச் செயல்முறையில் மாறாமல் இருக்கும் பண்பு எது?',
        optionsEn: ['Enthalpy (h)', 'Entropy (s)', 'Pressure (P)', 'Volume (V)'],
        optionsTa: ['என்தால்பி (Enthalpy, h)', 'என்ட்ரோபி (s)', 'அழுத்தம் (P)', 'கன அளவு (V)'],
        correctIndex: 0,
        explanationEn:
            'Throttling is an isenthalpic (constant enthalpy: h1 = h2) and irreversible adiabatic expansion where pressure drops and entropy increases.',
        explanationTa:
            'த்ராட்லிங் என்பது மாறா என்தால்பி (h1 = h2) செயல்முறையாகும்; இதில் அழுத்தம் குறையும், என்ட்ரோபி அதிகரிக்கும்.',
        difficulty: 'medium',
      ),

      // =======================================================================
      // 5. TNEB / TANGEDCO AE — CSE / IT (6 Questions)
      // =======================================================================
      Question(
        id: 'tneb_cse_01',
        subject: 'Data Structures & Algorithms',
        category: 'TNEB AE (CSE / IT)',
        examType: 'tneb_ae_cse',
        questionEn:
            'What is the worst-case time complexity of Merge Sort on an array of n elements?',
        questionTa:
            'n உறுப்புகள் கொண்ட வரிசையில் Merge Sort நெறிமுறையின் மோசமான நேரச் சிக்கல் (Worst-Case Time Complexity) என்ன?',
        optionsEn: ['O(n log n)', 'O(n²)', 'O(n)', 'O(log n)'],
        optionsTa: ['O(n log n)', 'O(n²)', 'O(n)', 'O(log n)'],
        correctIndex: 0,
        explanationEn:
            'Merge Sort divides the array into halves recursively (log n levels) and merges n elements at each level, guaranteeing O(n log n) in best, average, and worst cases.',
        explanationTa:
            'Merge Sort வரிசையைப் பாதியாகப் பிரித்து ஒன்றிணைப்பதால் அனைத்து நிலைகளிலும் O(n log n) நேரத்தை மட்டுமே எடுத்துக்கொள்ளும்.',
        difficulty: 'easy',
      ),
      Question(
        id: 'tneb_cse_02',
        subject: 'Operating Systems',
        category: 'TNEB AE (CSE / IT)',
        examType: 'tneb_ae_cse',
        questionEn:
            'Which of the following is NOT one of the four necessary Coffman conditions for a Deadlock to occur in an OS?',
        questionTa:
            'இயக்க முறைமையில் (OS) முட்டுக்கட்டை (Deadlock) ஏற்படுவதற்கான நான்கு கோஃப்மேன் நிபந்தனைகளில் இல்லாதது எது?',
        optionsEn: [
          'Preemption Allowed',
          'Mutual Exclusion',
          'Hold and Wait',
          'Circular Wait',
        ],
        optionsTa: [
          'வலுக்கட்டாயப் பறிப்பு அனுமதி (Preemption Allowed)',
          'பரஸ்பர விலக்கல் (Mutual Exclusion)',
          'பிடித்துக் காத்திருத்தல் (Hold and Wait)',
          'வட்டக் காத்திருப்பு (Circular Wait)',
        ],
        correctIndex: 0,
        explanationEn:
            'The four Coffman conditions for deadlock are: (1) Mutual Exclusion, (2) Hold and Wait, (3) No Preemption, and (4) Circular Wait.',
        explanationTa:
            'Deadlock ஏற்பட Mutual Exclusion, Hold and Wait, No Preemption, மற்றும் Circular Wait ஆகிய நான்கும் இருக்க வேண்டும்.',
        difficulty: 'easy',
      ),
      Question(
        id: 'tneb_cse_03',
        subject: 'Database Management Systems',
        category: 'TNEB AE (CSE / IT)',
        examType: 'tneb_ae_cse',
        questionEn:
            'A relational database table is in Third Normal Form (3NF) if it is in 2NF and contains no:',
        questionTa:
            'ஒரு தொடர்பு தரவுத்தள அட்டவணை 2NF நிலையில் இருந்து, எது இல்லாதிருந்தால் மூன்றாம் இயல்பாக்க நிலையில் (3NF) உள்ளது எனப்படும்?',
        optionsEn: [
          'Transitive functional dependency of non-prime attributes',
          'Primary key',
          'Foreign key constraint',
          'Atomic column values',
        ],
        optionsTa: [
          'மாறுநிலை சார்பு (Transitive Dependency)',
          'முதன்மைத் திறவுகோல் (Primary Key)',
          'அயல் திறவுகோல் (Foreign Key)',
          'தனித்த மதிப்புகள்',
        ],
        correctIndex: 0,
        explanationEn:
            '1NF removes repeating groups, 2NF removes partial dependencies on composite keys, and 3NF eliminates transitive dependencies of non-key attributes.',
        explanationTa:
            '2NF பகுதி சார்ந்திருத்தலை நீக்கும்; 3NF முதன்மை அல்லாத பண்புகளின் மாறுநிலைச் சார்பை (Transitive Dependency) நீக்கும்.',
        difficulty: 'medium',
      ),
      Question(
        id: 'tneb_cse_04',
        subject: 'Computer Networks',
        category: 'TNEB AE (CSE / IT)',
        examType: 'tneb_ae_cse',
        questionEn:
            'Which layer of the OSI Reference Model is responsible for end-to-end reliable process delivery, flow control, and error recovery (TCP/UDP)?',
        questionTa:
            'OSI மாதிரியின் எந்த அடுக்கு (Layer) முனையிலிருந்து முனைக்கு நம்பகமான தரவுப் பரிமாற்றத்திற்கும் (TCP/UDP) ஓட்டக் கட்டுப்பாட்டிற்கும் பொறுப்பாகும்?',
        optionsEn: [
          'Transport Layer (Layer 4)',
          'Network Layer (Layer 3)',
          'Data Link Layer (Layer 2)',
          'Session Layer (Layer 5)',
        ],
        optionsTa: [
          'போக்குவரத்து அடுக்கு (Transport Layer - 4)',
          'பிணைய அடுக்கு (Network Layer - 3)',
          'தரவு இணைப்பு அடுக்கு (Data Link - 2)',
          'அமர்வு அடுக்கு (Session Layer - 5)',
        ],
        correctIndex: 0,
        explanationEn:
            'Layer 4 (Transport Layer) manages end-to-end communication between processes using protocols like TCP and UDP.',
        explanationTa:
            'அடுக்கு 4 (Transport Layer) TCP மற்றும் UDP நெறிமுறைகள் மூலம் செயல்முறைகளுக்கு இடையேயான தரவுப் பரிமாற்றத்தை நிர்வகிக்கிறது.',
        difficulty: 'easy',
      ),
      Question(
        id: 'tneb_cse_05',
        subject: 'Data Structures & Algorithms',
        category: 'TNEB AE (CSE / IT)',
        examType: 'tneb_ae_cse',
        questionEn:
            'Which data structure is used internally by Breadth-First Search (BFS) traversal of a graph?',
        questionTa:
            'ஒரு வரைபடத்தின் அகல-முதல் தேடல் (Breadth-First Search - BFS) செயல்பாட்டில் எந்த தரவுக் கட்டமைப்பு (Data Structure) பயன்படுத்தப்படுகிறது?',
        optionsEn: ['Queue (FIFO)', 'Stack (LIFO)', 'Priority Heap only', 'Binary Search Tree'],
        optionsTa: ['வரிசை (Queue - FIFO)', 'அடுக்கு (Stack - LIFO)', 'முன்னுரிமைக் குவியல்', 'இரும தேடல் மரம்'],
        correctIndex: 0,
        explanationEn:
            'BFS explores vertices level by level using a FIFO Queue, whereas DFS uses a LIFO Stack (or call stack recursion).',
        explanationTa:
            'BFS நிலை வாரியாகத் தேடுவதால் Queue (FIFO) பயன்படுத்துகிறது; DFS ஆழமாகத் தேடுவதால் Stack (LIFO) பயன்படுத்துகிறது.',
        difficulty: 'easy',
      ),
      Question(
        id: 'tneb_cse_06',
        subject: 'Digital Logic & Architecture',
        category: 'TNEB AE (CSE / IT)',
        examType: 'tneb_ae_cse',
        questionEn:
            'In IEEE 754 single-precision (32-bit) floating-point representation, how many bits are allocated for Sign, Exponent, and Mantissa?',
        questionTa:
            'IEEE 754 ஒற்றை-துல்லிய (32-பிட்) மிதவைப் புள்ளி எண்ணில் குறி (Sign), அடுக்கு (Exponent), மற்றும் மான்டிசா பிட்கள் எத்தனை?',
        optionsEn: [
          '1 bit Sign, 8 bits Exponent, 23 bits Mantissa',
          '1 bit Sign, 11 bits Exponent, 20 bits Mantissa',
          '2 bits Sign, 8 bits Exponent, 22 bits Mantissa',
          '1 bit Sign, 7 bits Exponent, 24 bits Mantissa',
        ],
        optionsTa: [
          '1 பிட் குறி, 8 பிட் அடுக்கு, 23 பிட் மான்டிசா',
          '1 பிட் குறி, 11 பிட் அடுக்கு, 20 பிட் மான்டிசா',
          '2 பிட் குறி, 8 பிட் அடுக்கு, 22 பிட் மான்டிசா',
          '1 பிட் குறி, 7 பிட் அடுக்கு, 24 பிட் மான்டிசா',
        ],
        correctIndex: 0,
        explanationEn:
            'IEEE 754 32-bit single-precision uses 1 sign bit + 8 biased exponent bits (bias 127) + 23 fraction/mantissa bits = 32 bits.',
        explanationTa:
            '32-பிட் IEEE 754 வடிவம்: 1 குறி பிட் + 8 அடுக்கு பிட் + 23 மான்டிசா பிட் = 32 பிட்கள்.',
        difficulty: 'medium',
      ),

      // =======================================================================
      // 6. TNPSC CESE (Assistant Engineer) — 5-Option Format (5 Questions)
      // =======================================================================
      Question(
        id: 'cese_01',
        subject: 'Basic Engineering & Sciences',
        category: 'TNPSC CESE (AE)',
        examType: 'tnpsc_cese_ae',
        questionEn:
            'Which renewable energy source contributes the largest share of installed renewable electricity capacity in Tamil Nadu?',
        questionTa:
            'தமிழ்நாட்டில் நிறுவப்பட்ட புதுப்பிக்கத்தக்க மின் உற்பத்தித் திறனில் மிகப்பெரிய பங்கைக் கொண்ட ஆற்றல் மூலம் எது?',
        optionsEn: [
          'Wind Energy',
          'Geothermal Energy',
          'Tidal Energy',
          'Biogas Energy',
          'Option E: Answer Not Known (விடை தெரியவில்லை)',
        ],
        optionsTa: [
          'காற்றாலை மின்சாரம் (Wind Energy)',
          'புவிவெப்ப ஆற்றல்',
          'அலை ஆற்றல்',
          'உயிரிவாயு ஆற்றல்',
          'Option E: விடை தெரியவில்லை',
        ],
        correctIndex: 0,
        explanationEn:
            'Tamil Nadu is India’s pioneer in Wind Energy (especially Muppandal, Aralvaimozhi pass), followed closely by rapidly growing Solar capacity.',
        explanationTa:
            'தமிழ்நாடு இந்தியாவிலேயே காற்றாலை மின் உற்பத்தியில் முன்னோடி மாநிலமாகும் (முப்பந்தல், ஆரல்வாய்மொழி கணவாய்).',
        hasOptionE: true,
        difficulty: 'easy',
      ),
      Question(
        id: 'cese_02',
        subject: 'Basic Engineering',
        category: 'TNPSC CESE (AE)',
        examType: 'tnpsc_cese_ae',
        questionEn:
            'What is the SI unit of Magnetic Flux Density (B)?',
        questionTa:
            'காந்தப் பாய அடர்த்தியின் (Magnetic Flux Density) SI அலகு என்ன?',
        optionsEn: [
          'Tesla (Wb/m²)',
          'Weber',
          'Henry',
          'Siemens',
          'Option E: Answer Not Known (விடை தெரியவில்லை)',
        ],
        optionsTa: [
          'டெஸ்லா (Tesla / Wb/m²)',
          'வெபர் (Weber)',
          'ஹென்றி (Henry)',
          'சீமன்ஸ் (Siemens)',
          'Option E: விடை தெரியவில்லை',
        ],
        correctIndex: 0,
        explanationEn:
            'Magnetic flux is measured in Weber (Wb), while Magnetic Flux Density (Flux per unit area) is measured in Tesla (1 T = 1 Wb/m²).',
        explanationTa:
            'காந்தப் பாயம் வெபர் (Wb) அலகிலும், காந்தப் பாய அடர்த்தி டெஸ்லா (Tesla = Wb/m²) அலகிலும் அளவிடப்படுகிறது.',
        hasOptionE: true,
        difficulty: 'easy',
      ),
      Question(
        id: 'cese_03',
        subject: 'Engineering Mechanics',
        category: 'TNPSC CESE (AE)',
        examType: 'tnpsc_cese_ae',
        questionEn:
            'Hooke’s Law states that within the elastic limit, stress is directly proportional to:',
        questionTa:
            'ஹூக் விதியின்படி (Hooke’s Law), மீட்சி எல்லைக்குள் தகைவு (Stress) எதற்கு நேர்விகிதத்தில் இருக்கும்?',
        optionsEn: [
          'Strain',
          'Cross-sectional area',
          'Bending moment',
          'Velocity gradient',
          'Option E: Answer Not Known (விடை தெரியவில்லை)',
        ],
        optionsTa: [
          'திரிபு (Strain)',
          'குறுக்குவெட்டுப் பரப்பளவு',
          'வளைவுத் திருப்புத்திறன்',
          'திசைவேக சரிவு',
          'Option E: விடை தெரியவில்லை',
        ],
        correctIndex: 0,
        explanationEn:
            'Within the proportional/elastic limit, Stress (σ) ∝ Strain (ε), and the constant of proportionality is Young’s Modulus (E = σ / ε).',
        explanationTa:
            'மீட்சி எல்லைக்குள் தகைவு (Stress) திரிபிற்கு (Strain) நேர்விகிதத்தில் இருக்கும்; இதன் விகித மாறிலி யங் குணகம் (E) ஆகும்.',
        hasOptionE: true,
        difficulty: 'easy',
      ),
      Question(
        id: 'cese_04',
        subject: 'Engineering Ethics & Safety',
        category: 'TNPSC CESE (AE)',
        examType: 'tnpsc_cese_ae',
        questionEn:
            'In electrical installations, Earthing (Grounding) is provided primarily to:',
        questionTa:
            'மின் அமைப்புகளில் நில இணைப்பு (Earthing) வழங்கப்படுவதன் முதன்மை நோக்கம் என்ன?',
        optionsEn: [
          'Protect human life and equipment from leakage/fault currents',
          'Increase line voltage at consumer end',
          'Eliminate transformer core hysteresis',
          'Convert AC supply into DC supply',
          'Option E: Answer Not Known (விடை தெரியவில்லை)',
        ],
        optionsTa: [
          'மனித உயிரையும் கருவிகளையும் கசிவு/பழுது மின்னோட்டத்திலிருந்து பாதுகாக்க',
          'நுகர்வோர் முனையில் மின்னழுத்தத்தை அதிகரிக்க',
          'மின்மாற்றி இழப்பை முற்றிலும் நீக்க',
          'AC மின்சாரத்தை DC ஆக மாற்ற',
          'Option E: விடை தெரியவில்லை',
        ],
        correctIndex: 0,
        explanationEn:
            'Earthing provides a very low-resistance path for fault or leakage current to flow safely to earth, preventing electric shock and tripping protective breakers.',
        explanationTa:
            'Earthing பழுது மின்னோட்டத்தைக் குறைந்த மின்தடை பாதை வழியே பூமிக்கு அனுப்பி மின்சார அதிர்ச்சியிலிருந்து பாதுகாக்கிறது.',
        hasOptionE: true,
        difficulty: 'easy',
      ),
      Question(
        id: 'cese_05',
        subject: 'Engineering Mathematics',
        category: 'TNPSC CESE (AE)',
        examType: 'tnpsc_cese_ae',
        questionEn:
            'What is the Laplace Transform of the unit step function u(t) for s > 0?',
        questionTa:
            's > 0 எனில் அலகு படி சார்பு u(t)-இன் லாப்லாஸ் மாற்றம் (Laplace Transform) என்ன?',
        optionsEn: [
          '1 / s',
          '1 / s²',
          's',
          '1 / (s + 1)',
          'Option E: Answer Not Known (விடை தெரியவில்லை)',
        ],
        optionsTa: [
          '1 / s',
          '1 / s²',
          's',
          '1 / (s + 1)',
          'Option E: விடை தெரியவில்லை',
        ],
        correctIndex: 0,
        explanationEn:
            'L{u(t)} = ∫₀^∞ 1 · e^(-st) dt = 1 / s for Re(s) > 0. For ramp function t·u(t), it is 1 / s².',
        explanationTa:
            'அலகு படி சார்பு u(t)-இன் லாப்லாஸ் மாற்றம் L{1} = 1 / s ஆகும்.',
        hasOptionE: true,
        difficulty: 'medium',
      ),

      // =======================================================================
      // 7. GATE / SSC JE / RRB JE (12 Questions)
      // =======================================================================
      Question(
        id: 'gate_01',
        subject: 'Engineering Mathematics',
        category: 'GATE & Engineering Maths',
        examType: 'gate_exam',
        questionEn:
            'What is the value of the limit: lim(x → 0) [sin(3x) / (5x)]?',
        questionTa:
            'lim(x → 0) [sin(3x) / (5x)] என்ற எல்லையின் (Limit) மதிப்பு என்ன?',
        optionsEn: ['3 / 5', '5 / 3', '1', '0'],
        optionsTa: ['3 / 5', '5 / 3', '1', '0'],
        correctIndex: 0,
        explanationEn:
            'Since lim(θ→0) sin(θ)/θ = 1, rewrite sin(3x)/(5x) = (3/5) × [sin(3x)/(3x)]. As x→0, limit = 3/5.',
        explanationTa:
            'lim(θ→0) sin(θ)/θ = 1 என்பதால், sin(3x)/(5x) = (3/5) × [sin(3x)/(3x)] → 3/5.',
        difficulty: 'easy',
      ),
      Question(
        id: 'gate_02',
        subject: 'Engineering Mathematics',
        category: 'GATE & Engineering Maths',
        examType: 'gate_exam',
        questionEn:
            'A fair six-sided die is rolled twice. What is the probability that the sum of the two outcomes is equal to 9?',
        questionTa:
            'ஒரு சீரான பகடை இருமுறை உருட்டப்படும்போது, கிடைக்கும் எண்களின் கூடுதல் 9 ஆக இருப்பதற்கான நிகழ்தகவு என்ன?',
        optionsEn: ['1 / 9', '1 / 6', '5 / 36', '1 / 12'],
        optionsTa: ['1 / 9', '1 / 6', '5 / 36', '1 / 12'],
        correctIndex: 0,
        explanationEn:
            'Total outcomes = 36. Favorable pairs with sum 9 are (3,6), (4,5), (5,4), (6,3) = 4 pairs. Probability = 4/36 = 1/9.',
        explanationTa:
            'மொத்த விளைவுகள் = 36. கூடுதல் 9 தரும் இணைகள்: (3,6), (4,5), (5,4), (6,3) = 4. நிகழ்தகவு = 4/36 = 1/9.',
        difficulty: 'easy',
      ),
      Question(
        id: 'gate_03',
        subject: 'Engineering Mathematics',
        category: 'GATE & Engineering Maths',
        examType: 'gate_exam',
        questionEn:
            'What are the order and degree of the differential equation: (d²y/dx²)³ + 5(dy/dx)⁴ + y = 0?',
        questionTa:
            '(d²y/dx²)³ + 5(dy/dx)⁴ + y = 0 என்ற வகைக்கெழு சமன்பாட்டின் வரிசை (Order) மற்றும் படி (Degree) யாவை?',
        optionsEn: [
          'Order = 2, Degree = 3',
          'Order = 3, Degree = 2',
          'Order = 2, Degree = 4',
          'Order = 4, Degree = 2',
        ],
        optionsTa: [
          'வரிசை = 2, படி = 3',
          'வரிசை = 3, படி = 2',
          'வரிசை = 2, படி = 4',
          'வரிசை = 4, படி = 2',
        ],
        correctIndex: 0,
        explanationEn:
            'The highest derivative present is d²y/dx² (Order = 2), and the power raised to that highest derivative is 3 (Degree = 3).',
        explanationTa:
            'மிக உயர்ந்த வகைக்கெழு d²y/dx² என்பதால் வரிசை = 2; அதன் அடுக்கு 3 என்பதால் படி = 3.',
        difficulty: 'easy',
      ),
      Question(
        id: 'gate_04',
        subject: 'Engineering Mathematics',
        category: 'GATE & Engineering Maths',
        examType: 'gate_exam',
        questionEn:
            'In numerical integration, Simpson’s 1/3rd rule requires the total number of sub-intervals n to be:',
        questionTa:
            'எண்முறைத் தொகையிடலில் (Numerical Integration) சிம்ப்சனின் 1/3 விதியைப் பயன்படுத்த, துணை இடைவெளிகளின் எண்ணிக்கை (n) எவ்வாறு இருக்க வேண்டும்?',
        optionsEn: [
          'An even integer (multiple of 2)',
          'A multiple of 3',
          'An odd prime number',
          'Any integer ≥ 1',
        ],
        optionsTa: [
          'இரட்டைப் படை முழு எண் (2-இன் மடங்கு)',
          '3-இன் மடங்கு',
          'ஒற்றைப் படை எண்',
          'எந்தவொரு முழு எண்ணும்',
        ],
        correctIndex: 0,
        explanationEn:
            'Simpson’s 1/3rd rule fits parabolas across pairs of sub-intervals, requiring n to be even. Simpson’s 3/8th rule requires n to be a multiple of 3.',
        explanationTa:
            'சிம்ப்சன் 1/3 விதிக்கு n இரட்டை எண்ணாகவும், 3/8 விதிக்கு n என்பது 3-இன் மடங்காகவும் இருக்க வேண்டும்.',
        difficulty: 'medium',
      ),
      Question(
        id: 'sscje_01',
        subject: 'General Engineering',
        category: 'SSC JE & RRB JE',
        examType: 'ssc_je',
        questionEn:
            'A transformer achieves its maximum efficiency when:',
        questionTa:
            'ஒரு மின்மாற்றி (Transformer) எப்போது தனது அதிகபட்ச திறனை (Maximum Efficiency) அடையும்?',
        optionsEn: [
          'Variable copper loss equals constant iron (core) loss',
          'Copper loss is double the iron loss',
          'Iron loss is zero',
          'Power factor is zero',
        ],
        optionsTa: [
          'செப்பு இழப்பு இரும்பு இழப்பிற்குச் சமமாக இருக்கும்போது',
          'செப்பு இழப்பு இரும்பு இழப்பை விட இரு மடங்காகும்போது',
          'இரும்பு இழப்பு பூஜ்யமாகும்போது',
          'திறன் காரணி பூஜ்யமாகும்போது',
        ],
        correctIndex: 0,
        explanationEn:
            'Maximum efficiency in a transformer occurs at the load fraction where I²R (copper loss) = Pi (constant iron/core loss).',
        explanationTa:
            'மாறும் செப்பு இழப்பும் நிலையான இரும்பு இழப்பும் சமமாகும்போது (Pcu = Pi) மின்மாற்றி அதிகபட்ச திறனை அடையும்.',
        difficulty: 'easy',
      ),
      Question(
        id: 'sscje_02',
        subject: 'General Engineering',
        category: 'SSC JE & RRB JE',
        examType: 'ssc_je',
        questionEn:
            'Which instrument is used to measure very high insulation resistance (in Megaohms) of cables and motors?',
        questionTa:
            'மின் கம்பிகள் மற்றும் மோட்டார்களின் மிக அதிக காப்பு மின்தடையை (Megaohms) அளவிடப் பயன்படும் கருவி எது?',
        optionsEn: ['Megger', 'Wheatstone Bridge', 'Kelvin Double Bridge', 'Ammeter'],
        optionsTa: ['மெக்கர் (Megger)', 'வீட்ஸ்டோன் பிரிட்ஜ்', 'கெல்வின் இரட்டை பிரிட்ஜ்', 'அம்மீட்டர்'],
        correctIndex: 0,
        explanationEn:
            'Megger measures high insulation resistance (MΩ), Wheatstone bridge measures medium resistance, and Kelvin double bridge measures very low resistance.',
        explanationTa:
            'அதிக காப்பு மின்தடையை மெக்கர் (Megger) அளவிடும்; மிகக் குறைந்த மின்தடையை கெல்வின் இரட்டை பிரிட்ஜ் அளவிடும்.',
        difficulty: 'easy',
      ),
      Question(
        id: 'sscje_03',
        subject: 'Civil & Materials',
        category: 'SSC JE & RRB JE',
        examType: 'ssc_je',
        questionEn:
            'The Slump Cone test on fresh concrete is performed in the field to determine its:',
        questionTa:
            'புதிய கான்கிரீட்டின் மீது செய்யப்படும் ஸ்லம்ப் கூம்பு சோதனை (Slump Cone Test) எதனை அறிய உதவுகிறது?',
        optionsEn: ['Workability', 'Compressive strength', 'Tensile strength', 'Fineness modulus'],
        optionsTa: ['செயல்திறன் / வேலைத்திறன் (Workability)', 'அமுக்க வலிமை', 'இழுவிசை வலிமை', 'நுண்மை குணகம்'],
        correctIndex: 0,
        explanationEn:
            'The slump test measures consistency and workability of fresh concrete using a truncated cone of 30 cm height, 20 cm bottom diameter, and 10 cm top diameter.',
        explanationTa:
            'ஸ்லம்ப் சோதனை புதிய கான்கிரீட்டின் வேலைத்திறன் (Workability) மற்றும் நெகிழ்வுத் தன்மையை அளவிடுகிறது.',
        difficulty: 'easy',
      ),
      Question(
        id: 'sscje_04',
        subject: 'Mechanical & Thermal',
        category: 'SSC JE & RRB JE',
        examType: 'ssc_je',
        questionEn:
            'Which nondestructive test uses high-frequency sound waves to detect internal cracks in welded joints?',
        questionTa:
            'பற்றவைக்கப்பட்ட (Welded) இணைப்புகளில் உள்ள உள் விரிசல்களைக் கண்டறிய உயர் அதிர்வெண் ஒலி அலைகளைப் பயன்படுத்தும் சோதனை எது?',
        optionsEn: [
          'Ultrasonic Testing',
          'Brinell Hardness Test',
          'Charpy Impact Test',
          'Universal Tensile Test',
        ],
        optionsTa: [
          'மீயொலி சோதனை (Ultrasonic Testing)',
          'பிரினெல் கடினத்தன்மை சோதனை',
          'சார்பி மோதல் சோதனை',
          'இழுவிசை சோதனை',
        ],
        correctIndex: 0,
        explanationEn:
            'Ultrasonic Testing (UT) sends high-frequency sound pulses through materials to detect internal flaws without damaging the component.',
        explanationTa:
            'மீயொலி சோதனை (Ultrasonic Testing) என்பது பொருளைச் சேதப்படுத்தாமல் உள் குறைபாடுகளைக் கண்டறியும் NDT முறையாகும்.',
        difficulty: 'medium',
      ),
      Question(
        id: 'rrbje_01',
        subject: 'Basic Science & Engineering',
        category: 'SSC JE & RRB JE',
        examType: 'rrb_je',
        questionEn:
            'According to Faraday’s Law of Electromagnetic Induction, the magnitude of induced EMF in a coil is proportional to:',
        questionTa:
            'பாரடேயின் மின்காந்தத் தூண்டல் விதியின்படி, ஒரு சுருளில் தூண்டப்படும் மின்னியக்கு விசையின் அளவு எதற்கு நேர்விகிதத்தில் இருக்கும்?',
        optionsEn: [
          'Rate of change of magnetic flux linkage',
          'Total steady magnetic field only',
          'Resistance of the coil',
          'Square of current in coil',
        ],
        optionsTa: [
          'காந்தப் பாய மாற்ற வீதம் (Rate of change of magnetic flux)',
          'நிலையான காந்தப்புலம் மட்டும்',
          'சுருளின் மின்தடை',
          'மின்னோட்டத்தின் வர்க்கம்',
        ],
        correctIndex: 0,
        explanationEn:
            'Faraday’s second law states e = -N (dΦ/dt); induced EMF is directly proportional to the time rate of change of magnetic flux linkage.',
        explanationTa:
            'பாரடேயின் விதிப்படி e = -N (dΦ/dt); காந்தப் பாய மாற்ற வீதத்திற்கு நேர்விகிதத்தில் மின்னியக்கு விசை தூண்டப்படும்.',
        difficulty: 'easy',
      ),
      Question(
        id: 'rrbje_02',
        subject: 'Computer Basics (RRB JE)',
        category: 'SSC JE & RRB JE',
        examType: 'rrb_je',
        questionEn:
            'In digital computing, 1 Kilobyte (KB) in binary memory addressing equals:',
        questionTa:
            'கணினி நினைவகத்தில் 1 கிலோபைட் (KB) என்பது எத்தனை பைட்டுகளுக்குச் சமம்?',
        optionsEn: ['1024 Bytes', '1000 Bytes', '512 Bytes', '2048 Bytes'],
        optionsTa: ['1024 பைட்டுகள்', '1000 பைட்டுகள்', '512 பைட்டுகள்', '2048 பைட்டுகள்'],
        correctIndex: 0,
        explanationEn:
            'In binary memory addressing, 2¹⁰ = 1024 Bytes equals 1 Kilobyte (KiB/KB).',
        explanationTa:
            'இரும நினைவக முறையில் 2¹⁰ = 1024 பைட்டுகள் = 1 கிலோபைட்.',
        difficulty: 'easy',
      ),
      Question(
        id: 'rrbje_03',
        subject: 'Physics & Measurements',
        category: 'SSC JE & RRB JE',
        examType: 'rrb_je',
        questionEn:
            'Which device converts mechanical energy into electrical energy using electromagnetic induction?',
        questionTa:
            'மின்காந்தத் தூண்டல் தத்துவத்தின் அடிப்படையில் இயந்திர ஆற்றலை மின் ஆற்றலாக மாற்றும் கருவி எது?',
        optionsEn: ['Electric Generator (Dynamo)', 'Electric Motor', 'Transformer', 'Rectifier'],
        optionsTa: ['மின்னாக்கி (Generator / Dynamo)', 'மின் மோட்டார்', 'மின்மாற்றி', 'திருத்தி (Rectifier)'],
        correctIndex: 0,
        explanationEn:
            'A Generator converts mechanical energy to electrical energy, whereas a Motor converts electrical energy to mechanical energy.',
        explanationTa:
            'மின்னாக்கி (Generator) இயந்திர ஆற்றலை மின் ஆற்றலாக மாற்றுகிறது; மோட்டார் மின் ஆற்றலை இயந்திர ஆற்றலாக மாற்றுகிறது.',
        difficulty: 'easy',
      ),
      Question(
        id: 'rrbje_04',
        subject: 'Environment & Pollution Control',
        category: 'SSC JE & RRB JE',
        examType: 'rrb_je',
        questionEn:
            'Which gas is the primary contributor to Acid Rain when emitted from thermal power stations and vehicles?',
        questionTa:
            'அனல் மின் நிலையங்கள் மற்றும் வாகனங்களிலிருந்து வெளியேறி அமில மழைக்கு (Acid Rain) முதன்மைக் காரணமாக அமையும் வாயுக்கள் எவை?',
        optionsEn: [
          'Sulphur Dioxide (SO₂) and Nitrogen Oxides (NOx)',
          'Oxygen and Argon',
          'Methane and Helium',
          'Neon and Krypton',
        ],
        optionsTa: [
          'சல்பர் டை ஆக்சைடு (SO₂) மற்றும் நைட்ரஜன் ஆக்சைடுகள் (NOx)',
          'ஆக்ஸிஜன் மற்றும் ஆர்கான்',
          'மீத்தேன் மற்றும் ஹீலியம்',
          'நியான் மற்றும் கிரிப்டான்',
        ],
        correctIndex: 0,
        explanationEn:
            'SO₂ and NOx react with atmospheric water vapor to form H₂SO₄ (Sulphuric Acid) and HNO₃ (Nitric Acid), causing acid rain.',
        explanationTa:
            'SO₂ மற்றும் NOx வாயுக்கள் வளிமண்டல நீராவியுடன் வினைபுரிந்து கந்தக அமிலம் மற்றும் நைட்ரிக் அமிலமாக மாறி அமில மழையை உருவாக்குகின்றன.',
        difficulty: 'easy',
      ),

      // =======================================================================
      // 8. TEACHING EXAMS: TNTET / CTET, TN TRB, UGC NET (12 Questions)
      // =======================================================================
      Question(
        id: 'tet_01',
        subject: 'Child Development & Pedagogy',
        category: 'Teaching & Pedagogy',
        examType: 'tntet_ctet',
        questionEn:
            'In Jean Piaget’s theory of cognitive development, "Object Permanence" develops during which stage?',
        questionTa:
            'ஜீன் பியாஜேயின் அறிவாற்றல் வளர்ச்சிக் கோட்பாட்டில் "பொருள் நிலைத்தன்மை" (Object Permanence) எந்த நிலையில் உருவாகிறது?',
        optionsEn: [
          'Sensorimotor stage (0–2 years)',
          'Pre-operational stage (2–7 years)',
          'Concrete operational stage (7–11 years)',
          'Formal operational stage (11+ years)',
        ],
        optionsTa: [
          'புலனியக்க நிலை (0–2 வயது)',
          'முன்-செயல்பாட்டு நிலை (2–7 வயது)',
          'பருப்பொருள் செயல்பாட்டு நிலை (7–11 வயது)',
          'கருத்தியல் செயல்பாட்டு நிலை (11+ வயது)',
        ],
        correctIndex: 0,
        explanationEn:
            'Object permanence—understanding that objects continue to exist even when hidden from view—is the hallmark achievement of the Sensorimotor stage (0–2 years).',
        explanationTa:
            'பொருள் கண்களுக்குத் தெரியாவிட்டாலும் அது அங்கேயே உள்ளது என்ற புரிதல் (Object Permanence) புலனியக்க நிலையில் (0–2 வயது) உருவாகிறது.',
        difficulty: 'easy',
      ),
      Question(
        id: 'tet_02',
        subject: 'Child Development & Pedagogy',
        category: 'Teaching & Pedagogy',
        examType: 'tntet_ctet',
        questionEn:
            'According to Lev Vygotsky, the gap between what a learner can do independently and what they can achieve with guidance is called:',
        questionTa:
            'லெவ் வைகோட்ஸ்கியின் கூற்றுப்படி, ஒரு மாணவர் தனியாகச் செய்யக்கூடியதற்கும் வழிகாட்டுதலுடன் செய்யக்கூடியதற்கும் இடையிலான இடைவெளி எவ்வாறு அழைக்கப்படுகிறது?',
        optionsEn: [
          'Zone of Proximal Development (ZPD)',
          'Law of Readiness',
          'Classical Conditioning',
          'Schema Equilibrium',
        ],
        optionsTa: [
          'அண்மை வளர்ச்சி மண்டலம் (Zone of Proximal Development - ZPD)',
          'ஆயத்த விதி',
          'ஆக்க நிலையுறுத்தல்',
          'அறிவுக்கட்டமைப்பு சமநிலை',
        ],
        correctIndex: 0,
        explanationEn:
            'Vygotsky defined ZPD as the space between independent problem solving and potential development under adult guidance or capable peers (supported via Scaffolding).',
        explanationTa:
            'தனிப்பட்ட திறனுக்கும் தகுந்த வழிகாட்டுதலோடு (Scaffolding) அடையும் திறனுக்கும் இடைப்பட்ட பகுதி ZPD ஆகும்.',
        difficulty: 'easy',
      ),
      Question(
        id: 'tet_03',
        subject: 'Child Development & Pedagogy',
        category: 'Teaching & Pedagogy',
        examType: 'tntet_ctet',
        questionEn:
            'Dyslexia is a specific learning disability primarily associated with difficulty in:',
        questionTa:
            'டிஸ்லெக்ஸியா (Dyslexia) என்ற கற்றல் குறைபாடு முதன்மையாக எதில் சிரமத்தை ஏற்படுத்துகிறது?',
        optionsEn: [
          'Reading and decoding written words',
          'Arithmetic calculations only',
          'Fine motor muscle coordination',
          'Hearing high-pitched sounds',
        ],
        optionsTa: [
          'எழுத்துக்களைப் படித்தல் மற்றும் புரிந்துகொள்ளுதல்',
          'கணிதக் கணக்கீடுகள் மட்டும் (Dyscalculia)',
          'தசை இயக்க ஒருங்கிணைப்பு',
          'கேட்டல் திறன்',
        ],
        correctIndex: 0,
        explanationEn:
            'Dyslexia affects reading/phonological decoding, Dyscalculia affects mathematics/numbers, and Dysgraphia affects writing.',
        explanationTa:
            'டிஸ்லெக்ஸியா படித்தலிலும், டிஸ்கால்குலியா கணிதத்திலும், டிஸ்கிராபியா எழுதுவதிலும் சிரமத்தை ஏற்படுத்தும்.',
        difficulty: 'easy',
      ),
      Question(
        id: 'tet_04',
        subject: 'Educational Evaluation',
        category: 'Teaching & Pedagogy',
        examType: 'tntet_ctet',
        questionEn:
            'Assessment conducted during the learning process to monitor student progress and provide immediate feedback is known as:',
        questionTa:
            'கற்றல் செயல்முறையின்போது மாணவர்களின் முன்னேற்றத்தைக் கண்காணித்து உடனுக்குடன் பின்னூட்டம் வழங்க நடத்தப்படும் மதிப்பீடு எது?',
        optionsEn: [
          'Formative Assessment (Assessment FOR Learning)',
          'Summative Assessment (Assessment OF Learning)',
          'Placement Diagnostic Only',
          'Norm-Referenced Entrance Exam',
        ],
        optionsTa: [
          'வளரறி மதிப்பீடு (Formative Assessment)',
          'தொகுத்தறி மதிப்பீடு (Summative Assessment)',
          'தகுதித் தேர்வு',
          'நெறிமுறை சார் தேர்வு',
        ],
        correctIndex: 0,
        explanationEn:
            'Formative assessment occurs continuously during instruction ("Assessment FOR learning"), whereas Summative assessment evaluates end-of-term achievement ("Assessment OF learning").',
        explanationTa:
            'வளரறி மதிப்பீடு (Formative) கற்பித்தலின்போது மாணவரை மேம்படுத்த நடத்தப்படுகிறது; தொகுத்தறி மதிப்பீடு (Summative) பருவ முடிவில் நடத்தப்படுகிறது.',
        difficulty: 'easy',
      ),
      Question(
        id: 'tet_05',
        subject: 'Psychology & Learning',
        category: 'Teaching & Pedagogy',
        examType: 'tntet_ctet',
        questionEn:
            'Who proposed the "Trial and Error" theory of learning along with the Law of Effect, Law of Exercise, and Law of Readiness?',
        questionTa:
            'முயன்று தவறிக் கற்றல் (Trial and Error) கோட்பாட்டையும் விளைவு விதி, பயிற்சி விதி, ஆயத்த விதி ஆகியவற்றையும் வழங்கியவர் யார்?',
        optionsEn: [
          'Edward L. Thorndike',
          'Ivan Pavlov',
          'B.F. Skinner',
          'Albert Bandura',
        ],
        optionsTa: [
          'எட்வர்ட் எல். தார்ண்டைக் (E.L. Thorndike)',
          'இவான் பாவ்லோவ்',
          'பி.எஃப். ஸ்கின்னர்',
          'ஆல்பர்ட் பண்டூரா',
        ],
        correctIndex: 0,
        explanationEn:
            'E.L. Thorndike formulated Trial & Error learning using his famous puzzle-box cat experiment, establishing Readiness, Exercise, and Effect.',
        explanationTa:
            'தார்ண்டைக் பூனைப் பெட்டிச் சோதனையின் மூலம் முயன்று தவறிக் கற்றல் மற்றும் மூன்று முதன்மை கற்றல் விதிகளை உருவாக்கினார்.',
        difficulty: 'medium',
      ),
      Question(
        id: 'trb_01',
        subject: 'Educational Methodology',
        category: 'Teaching & Pedagogy',
        examType: 'tn_trb_pg',
        questionEn:
            'In the Revised Bloom’s Taxonomy (Anderson & Krathwohl, 2001), which is the highest-order cognitive level?',
        questionTa:
            'திருத்தப்பட்ட புளூமின் அறிவாற்றல் வகைப்பாட்டில் (Revised Bloom’s Taxonomy) மிக உயர்ந்த அறிவாற்றல் படிநிலை எது?',
        optionsEn: ['Create', 'Evaluate', 'Analyze', 'Apply'],
        optionsTa: ['உருவாக்குதல் (Create)', 'மதிப்பிடுதல் (Evaluate)', 'பகுப்பாய்வு செய்தல்', 'பயன்படுத்துதல்'],
        correctIndex: 0,
        explanationEn:
            'Revised Bloom’s cognitive hierarchy from lowest to highest is: Remember → Understand → Apply → Analyze → Evaluate → Create.',
        explanationTa:
            'திருத்தப்பட்ட புளூம் வரிசை: நினைவுகூர்தல் → புரிதல் → பயன்படுத்துதல் → பகுப்பாய்வு → மதிப்பிடுதல் → உருவாக்குதல் (Create).',
        difficulty: 'easy',
      ),
      Question(
        id: 'trb_02',
        subject: 'Education Policy',
        category: 'Teaching & Pedagogy',
        examType: 'tn_trb_pg',
        questionEn:
            'National Education Policy (NEP) 2020 proposes replacing the old 10+2 school curricular structure with which new pedagogical structure?',
        questionTa:
            'தேசியக் கல்விக் கொள்கை (NEP) 2020 பழைய 10+2 பள்ளி கல்வி முறைக்குப் பதிலாக எந்தப் புதிய கட்டமைப்பைப் பரிந்துரைக்கிறது?',
        optionsEn: ['5 + 3 + 3 + 4', '4 + 4 + 4 + 2', '6 + 3 + 3 + 2', '5 + 4 + 3 + 3'],
        optionsTa: ['5 + 3 + 3 + 4', '4 + 4 + 4 + 2', '6 + 3 + 3 + 2', '5 + 4 + 3 + 3'],
        correctIndex: 0,
        explanationEn:
            'NEP 2020 introduces the 5+3+3+4 curricular structure covering ages 3–18: Foundational (5), Preparatory (3), Middle (3), and Secondary (4).',
        explanationTa:
            'NEP 2020 3 முதல் 18 வயது வரை 5 (அடிப்படை) + 3 (ஆயத்த) + 3 (நடுநிலை) + 4 (மேல்நிலை) என்ற கட்டமைப்பைப் பரிந்துரைக்கிறது.',
        difficulty: 'easy',
      ),
      Question(
        id: 'trb_03',
        subject: 'Educational Psychology',
        category: 'Teaching & Pedagogy',
        examType: 'tn_trb_pg',
        questionEn:
            'Who is the proponent of "Operant Conditioning" (Programmed Learning & Reinforcement theory)?',
        questionTa:
            '"செயல்பாட்டு ஆக்க நிலையுறுத்தல்" (Operant Conditioning) மற்றும் திட்டமிட்ட கற்றல் கோட்பாட்டை வழங்கியவர் யார்?',
        optionsEn: ['B.F. Skinner', 'Ivan Pavlov', 'Wolfgang Köhler', 'Carl Rogers'],
        optionsTa: ['பி.எஃப். ஸ்கின்னர் (B.F. Skinner)', 'இவான் பாவ்லோவ்', 'கூலர்', 'கார்ல் ரோஜர்ஸ்'],
        correctIndex: 0,
        explanationEn:
            'B.F. Skinner demonstrated Operant Conditioning (reinforcement & punishment shaping voluntary behavior) using the Skinner Box.',
        explanationTa:
            'பி.எஃப். ஸ்கின்னர் வலுவூட்டல் (Reinforcement) அடிப்படையிலான செயல்பாட்டு ஆக்க நிலையுறுத்தல் கோட்பாட்டை உருவாக்கினார்.',
        difficulty: 'easy',
      ),
      Question(
        id: 'net_01',
        subject: 'Research Aptitude',
        category: 'Teaching & Pedagogy',
        examType: 'ugc_net_paper1',
        questionEn:
            'Which type of research is specifically conducted by classroom teachers to solve an immediate local practical problem?',
        questionTa:
            'வகுப்பறை ஆசிரியர்கள் உடனடி நடைமுறைச் சிக்கலைத் தீர்க்க மேற்கொள்ளும் ஆராய்ச்சி முறை எது?',
        optionsEn: [
          'Action Research',
          'Fundamental (Pure) Research',
          'Historical Research',
          'Ex-post Facto Research',
        ],
        optionsTa: [
          'செயல்முறை ஆராய்ச்சி (Action Research)',
          'அடிப்படை ஆராய்ச்சி',
          'வரலாற்று ஆராய்ச்சி',
          'பின் நிகழ்வு ஆராய்ச்சி',
        ],
        correctIndex: 0,
        explanationEn:
            'Action Research follows the cyclic Plan → Act → Observe → Reflect loop to solve immediate, localized classroom or organizational issues.',
        explanationTa:
            'திட்டமிடுதல் → செயல்படுதல் → கவனித்தல் → பிரதிபலித்தல் என்ற சுழற்சி முறையில் உடனடி சிக்கலைத் தீர்ப்பது Action Research ஆகும்.',
        difficulty: 'easy',
      ),
      Question(
        id: 'net_02',
        subject: 'Higher Education & ICT',
        category: 'Teaching & Pedagogy',
        examType: 'ugc_net_paper1',
        questionEn:
            'SWAYAM, an initiative of the Ministry of Education, Government of India, stands for:',
        questionTa:
            'இந்திய அரசின் கல்வி அமைச்சகத்தால் தொடங்கப்பட்ட SWAYAM தளத்தின் விரிவாக்கம் என்ன?',
        optionsEn: [
          'Study Webs of Active-Learning for Young Aspiring Minds',
          'Student Web Portal for Academic Youth and Assessment Modules',
          'Smart Workforce Academic Youth Advancement Mission',
          'System for Wide Access to Youth Academic Materials',
        ],
        optionsTa: [
          'Study Webs of Active-Learning for Young Aspiring Minds',
          'Student Web Portal for Academic Youth and Assessment Modules',
          'Smart Workforce Academic Youth Advancement Mission',
          'System for Wide Access to Youth Academic Materials',
        ],
        correctIndex: 0,
        explanationEn:
            'SWAYAM (Study Webs of Active-Learning for Young Aspiring Minds) provides free MOOCs based on Access, Equity, and Quality.',
        explanationTa:
            'SWAYAM (Study Webs of Active-Learning for Young Aspiring Minds) என்பது அனைவருக்கும் தரமான ஆன்லைன் கல்வி வழங்கும் இந்திய அரசின் MOOC தளமாகும்.',
        difficulty: 'medium',
      ),
      Question(
        id: 'net_03',
        subject: 'Research Methodology',
        category: 'Teaching & Pedagogy',
        examType: 'ugc_net_paper1',
        questionEn:
            'In statistical hypothesis testing, a Type I Error occurs when:',
        questionTa:
            'புள்ளியியல் கருதுகோள் சோதனையில் முதல் வகைப் பிழை (Type I Error) எப்போது ஏற்படுகிறது?',
        optionsEn: [
          'A true Null Hypothesis (H₀) is rejected',
          'A false Null Hypothesis (H₀) is accepted',
          'Sample size is too large',
          'Alternative hypothesis is rejected when false',
        ],
        optionsTa: [
          'உண்மையான வெற்றுக் கருதுகோள் (H₀) நிராகரிக்கப்படும்போது',
          'தவறான வெற்றுக் கருதுகோள் ஏற்றுக்கொள்ளப்படும்போது',
          'மாதிரி அளவு மிகப் பெரியதாக இருக்கும்போது',
          'மாற்றுக் கருதுகோள் தவறாக இருக்கும்போது',
        ],
        correctIndex: 0,
        explanationEn:
            'Type I Error (α) = False Positive (rejecting a true H₀). Type II Error (β) = False Negative (failing to reject a false H₀).',
        explanationTa:
            'உண்மையான H₀-ஐ நிராகரிப்பது Type I பிழை (α); தவறான H₀-ஐ ஏற்றுக்கொள்வது Type II பிழை (β).',
        difficulty: 'medium',
      ),
      Question(
        id: 'net_04',
        subject: 'People & Environment',
        category: 'Teaching & Pedagogy',
        examType: 'ugc_net_paper1',
        questionEn:
            'The Montreal Protocol (1987) is an international treaty specifically designed to protect the Earth’s:',
        questionTa:
            '1987-ஆம் ஆண்டு மாண்ட்ரீல் உடன்படிக்கை (Montreal Protocol) புவியின் எதனைப் பாதுகாக்க உருவாக்கப்பட்டது?',
        optionsEn: [
          'Stratospheric Ozone Layer (by phasing out ODS/CFCs)',
          'Deep Ocean Coral Reefs',
          'Tropical Rainforests',
          'Polar Freshwater Icebergs',
        ],
        optionsTa: [
          'அடுக்கு மண்டல ஓசோன் படலம் (CFC வாயுக்களைக் குறைத்தல்)',
          'ஆழ்கடல் பவளப்பாறைகள்',
          'வெப்பமண்டல மழைக்காடுகள்',
          'துருவப் பனிப்பாறைகள்',
        ],
        correctIndex: 0,
        explanationEn:
            'The Montreal Protocol phases out ozone-depleting substances (ODS) like CFCs and halons; the Kyoto Protocol and Paris Agreement target greenhouse gases.',
        explanationTa:
            'மாண்ட்ரீல் உடன்படிக்கை ஓசோன் படலத்தைச் சிதைக்கும் CFC போன்ற பொருட்களைத் தடை செய்ய உருவாக்கப்பட்ட சர்வதேச ஒப்பந்தமாகும்.',
        difficulty: 'easy',
      ),

      // =======================================================================
      // 9. ENTRANCE EXAMS: NEET UG, JEE MAIN, CAT MBA, CLAT LAW (18 Questions)
      // =======================================================================
      Question(
        id: 'neet_01',
        subject: 'Biology (Cell Biology)',
        category: 'NEET Medical Science',
        examType: 'neet_ug',
        questionEn:
            'Which cell organelle is known as the "Powerhouse of the Cell" because it generates ATP via aerobic respiration?',
        questionTa:
            'காற்றுச் சுவாசத்தின் மூலம் ATP ஆற்றலை உற்பத்தி செய்வதால் "செல்லின் ஆற்றல் நிலையம்" (Powerhouse of the Cell) என அழைக்கப்படும் செல் உறுப்பு எது?',
        optionsEn: ['Mitochondria', 'Golgi Apparatus', 'Lysosome', 'Ribosome'],
        optionsTa: ['மைட்டோகாண்ட்ரியா', 'கோல்கை உறுப்பு', 'லைசோசோம்', 'ரைபோசோம்'],
        correctIndex: 0,
        explanationEn:
            'Mitochondria produce cellular energy in the form of ATP through the Krebs cycle and oxidative phosphorylation.',
        explanationTa:
            'மைட்டோகாண்ட்ரியா கிரப்ஸ் சுழற்சி மற்றும் ஆக்ஸிஜனேற்ற பாஸ்போரிலேஷன் மூலம் ATP ஆற்றலை உருவாக்குகிறது.',
        difficulty: 'easy',
      ),
      Question(
        id: 'neet_02',
        subject: 'Biology (Human Physiology)',
        category: 'NEET Medical Science',
        examType: 'neet_ug',
        questionEn:
            'Which part of the human heart is called the natural "Pacemaker" because it initiates rhythmic electrical impulses?',
        questionTa:
            'மனித இதயத்தில் தாளத்துடன் கூடிய மின் தூண்டல்களைத் தொடங்கும் இயற்கையான "பேஸ்மேக்கர்" (Pacemaker) எது?',
        optionsEn: [
          'Sinoatrial (SA) Node',
          'Atrioventricular (AV) Node',
          'Bundle of His',
          'Purkinje Fibres',
        ],
        optionsTa: [
          'சைனோஏட்ரியல் கணு (SA Node)',
          'ஏட்ரியோவென்ட்ரிகுலார் கணு (AV Node)',
          'ஹிஸ் கற்றை',
          'புர்கின்ஜி இழைகள்',
        ],
        correctIndex: 0,
        explanationEn:
            'The SA node located in the right upper corner of the right atrium generates the highest number of action potentials (70–75/min), acting as the natural pacemaker.',
        explanationTa:
            'வலது ஏட்ரியத்தின் மேல் வலது மூலையில் உள்ள SA கணு நிமிடத்திற்கு 70–75 துடிப்புகளைத் தொடங்குவதால் இதயத்தின் பேஸ்மேக்கர் எனப்படுகிறது.',
        difficulty: 'easy',
      ),
      Question(
        id: 'neet_03',
        subject: 'Biology (Genetics)',
        category: 'NEET Medical Science',
        examType: 'neet_ug',
        questionEn:
            'In a classic Mendelian monohybrid cross between two heterozygous tall pea plants (Tt × Tt), what is the genotypic ratio in the F2 generation?',
        questionTa:
            'மெண்டலின் ஒரு பண்புக் கலப்பில் (Tt × Tt) F2 தலைமுறையில் கிடைக்கும் மரபணு வகை விகிதம் (Genotypic Ratio) என்ன?',
        optionsEn: ['1 : 2 : 1', '3 : 1', '9 : 3 : 3 : 1', '2 : 1'],
        optionsTa: ['1 : 2 : 1', '3 : 1', '9 : 3 : 3 : 1', '2 : 1'],
        correctIndex: 0,
        explanationEn:
            'Tt × Tt produces TT (1), Tt (2), tt (1). So the Genotypic ratio is 1:2:1 while the Phenotypic ratio is 3:1.',
        explanationTa:
            'Tt × Tt கலப்பில் TT(1) : Tt(2) : tt(1) என்ற 1:2:1 மரபணு விகிதமும், 3:1 புறத்தோற்ற விகிதமும் கிடைக்கும்.',
        difficulty: 'easy',
      ),
      Question(
        id: 'neet_04',
        subject: 'Chemistry (Organic)',
        category: 'NEET Medical Science',
        examType: 'neet_ug',
        questionEn:
            'Which vitamin is essential for synthesis of clotting factors (prothrombin) in the liver and blood coagulation?',
        questionTa:
            'கல்லீரலில் இரத்தம் உறைதல் காரணிகள் உருவாகவும் இரத்தம் உறைதலுக்கும் அத்தியாவசியமான வைட்டமின் எது?',
        optionsEn: ['Vitamin K', 'Vitamin A', 'Vitamin C', 'Vitamin B1'],
        optionsTa: ['வைட்டமின் K', 'வைட்டமின் A', 'வைட்டமின் C', 'வைட்டமின் B1'],
        correctIndex: 0,
        explanationEn:
            'Vitamin K (Phylloquinone) is required for hepatic synthesis of clotting factors II (prothrombin), VII, IX, and X.',
        explanationTa:
            'வைட்டமின் K கல்லீரலில் புரோத்ராம்பின் உள்ளிட்ட இரத்தம் உறைதல் காரணிகள் உருவாக உதவுகிறது.',
        difficulty: 'easy',
      ),
      Question(
        id: 'neet_05',
        subject: 'Physics (Optics)',
        category: 'NEET Medical Science',
        examType: 'neet_ug',
        questionEn:
            'Total Internal Reflection (TIR) occurs when light travels from:',
        questionTa:
            'முழு அக எதிரொளிப்பு (Total Internal Reflection) எப்போது நிகழ்கிறது?',
        optionsEn: [
          'Denser medium to rarer medium at an angle greater than critical angle',
          'Rarer medium to denser medium at 0°',
          'Vacuum to glass at any angle',
          'Rarer medium to denser medium at critical angle',
        ],
        optionsTa: [
          'அடர்மிகு ஊடகத்திலிருந்து அடர்குறை ஊடகத்திற்கு மாறுநிலைக் கோணத்தை விட அதிக கோணத்தில் செல்லும்போது',
          'அடர்குறை ஊடகத்திலிருந்து அடர்மிகு ஊடகத்திற்கு செல்லும்போது',
          'வெற்றிடத்திலிருந்து கண்ணாடிக்குச் செல்லும்போது',
          '90° செங்குத்துக் கோணத்தில் செல்லும்போது',
        ],
        correctIndex: 0,
        explanationEn:
            'Two mandatory conditions for TIR: (1) Light must travel from optically denser to rarer medium, and (2) Angle of incidence > Critical angle (i > ic).',
        explanationTa:
            'ஒளி அடர்மிகு ஊடகத்திலிருந்து அடர்குறை ஊடகத்திற்கு, மாறுநிலைக் கோணத்தை (Critical Angle) விட அதிக கோணத்தில் செல்லும்போது முழு அக எதிரொளிப்பு ஏற்படும்.',
        difficulty: 'easy',
      ),
      Question(
        id: 'jee_01',
        subject: 'Physics (Mechanics)',
        category: 'JEE Physics & Maths',
        examType: 'jee_main',
        questionEn:
            'For a projectile launched on level ground with fixed initial speed u, the maximum horizontal range R_max is achieved at launch angle θ =',
        questionTa:
            'சமதளத் தரையிலிருந்து மாறாத ஆரம்ப வேகம் u-உடன் எறியப்படும் எறிபொருள் (Projectile) அதிகபட்ச கிடைமட்டத் தூரத்தை அடைய எறியப்பட வேண்டிய கோணம் θ என்ன?',
        optionsEn: ['45°', '30°', '60°', '90°'],
        optionsTa: ['45°', '30°', '60°', '90°'],
        correctIndex: 0,
        explanationEn:
            'Horizontal Range R = u² sin(2θ) / g. Since maximum value of sin(2θ) is 1 at 2θ = 90°, R_max = u²/g occurs at θ = 45°.',
        explanationTa:
            'கிடைமட்டத் தூரம் R = u² sin(2θ) / g. sin(90°) = 1 என்பதால் 2θ = 90° ⇒ θ = 45° கோணத்தில் அதிகபட்ச தூரம் கிடைக்கும்.',
        difficulty: 'easy',
      ),
      Question(
        id: 'jee_02',
        subject: 'Chemistry (Chemical Bonding)',
        category: 'JEE Physics & Maths',
        examType: 'jee_main',
        questionEn:
            'What are the hybridization state of carbon and molecular geometry of Methane (CH₄)?',
        questionTa:
            'மீத்தேன் (CH₄) மூலக்கூறில் கார்பனின் இனக்கலப்பு (Hybridization) மற்றும் மூலக்கூறு வடிவம் யாவை?',
        optionsEn: [
          'sp³ hybridization, Tetrahedral (109.5°)',
          'sp² hybridization, Trigonal Planar (120°)',
          'sp hybridization, Linear (180°)',
          'sp³d hybridization, Trigonal Bipyramidal',
        ],
        optionsTa: [
          'sp³ இனக்கலப்பு, நான்முகி வடிவம் (Tetrahedral - 109.5°)',
          'sp² இனக்கலப்பு, முக்கோணத் தளம் (120°)',
          'sp இனக்கலப்பு, நேர்கோடு (180°)',
          'sp³d இனக்கலப்பு',
        ],
        correctIndex: 0,
        explanationEn:
            'In CH₄, carbon forms 4 sigma bonds with 0 lone pairs (steric number 4), giving sp³ hybridization and Tetrahedral geometry with 109.5° bond angles.',
        explanationTa:
            'CH₄-ல் கார்பன் 4 சிக்மா பிணைப்புகளைக் கொண்டுள்ளதால் sp³ இனக்கலப்பும் 109.5° நான்முகி வடிவமும் பெறுகிறது.',
        difficulty: 'easy',
      ),
      Question(
        id: 'jee_03',
        subject: 'Mathematics (Calculus)',
        category: 'JEE Physics & Maths',
        examType: 'jee_main',
        questionEn:
            'Evaluate the definite integral: ∫₀¹ (3x² + 2x) dx.',
        questionTa:
            'வரையறுத்த தொகையீடு ∫₀¹ (3x² + 2x) dx-இன் மதிப்பு என்ன?',
        optionsEn: ['2', '3', '5', '1'],
        optionsTa: ['2', '3', '5', '1'],
        correctIndex: 0,
        explanationEn:
            'Antiderivative of (3x² + 2x) is (x³ + x²). Evaluating from 0 to 1 gives (1³ + 1²) - (0 + 0) = 2.',
        explanationTa:
            'தொகையீடு (x³ + x²); எல்லைகள் 0 முதல் 1 வரை பிரதியிட்டால் (1 + 1) - 0 = 2.',
        difficulty: 'easy',
      ),
      Question(
        id: 'jee_04',
        subject: 'Physics (Electrostatics)',
        category: 'JEE Physics & Maths',
        examType: 'jee_main',
        questionEn:
            'According to Gauss’s Law in electrostatics, the total electric flux Φ through any closed Gaussian surface equals:',
        questionTa:
            'நிலைமின்னியலில் காஸ் விதியின்படி (Gauss’s Law), மூடிய பரப்பின் வழியே செல்லும் மொத்த மின் பாயம் Φ எதற்குச் சமம்?',
        optionsEn: [
          'q_enclosed / ε₀',
          'q_enclosed × ε₀',
          'ε₀ / q_enclosed',
          'Always zero regardless of enclosed charge',
        ],
        optionsTa: [
          'q_enclosed / ε₀',
          'q_enclosed × ε₀',
          'ε₀ / q_enclosed',
          'எப்போதும் பூஜ்யம்',
        ],
        correctIndex: 0,
        explanationEn:
            'Gauss’s Law states ∮ E·dA = q_in / ε₀, meaning net electric flux depends solely on total charge enclosed inside the surface.',
        explanationTa:
            'காஸ் விதிப்படி ∮ E·dA = q_in / ε₀; மின் பாயம் மூடிய பரப்பிற்குள் உள்ள மொத்த மின்னூட்டத்தை மட்டுமே சார்ந்துள்ளது.',
        difficulty: 'easy',
      ),
      Question(
        id: 'jee_05',
        subject: 'Mathematics (Vectors & Matrices)',
        category: 'JEE Physics & Maths',
        examType: 'jee_main',
        questionEn:
            'Two vectors A and B are perpendicular (orthogonal) to each other if and only if their dot product A · B equals:',
        questionTa:
            'A மற்றும் B ஆகிய இரு வெக்டர்கள் ஒன்றுக்கொன்று செங்குத்தாக (Perpendicular) இருந்தால் அவற்றின் புள்ளிப் பெருக்கல் (A · B) மதிப்பு என்ன?',
        optionsEn: ['0', '1', '|A||B|', '-1'],
        optionsTa: ['0', '1', '|A||B|', '-1'],
        correctIndex: 0,
        explanationEn:
            'A · B = |A||B| cos(θ). When θ = 90° (orthogonal), cos(90°) = 0, hence A · B = 0.',
        explanationTa:
            'A · B = |A||B| cos(90°) = 0.',
        difficulty: 'easy',
      ),
      Question(
        id: 'cat_01',
        subject: 'Quantitative Ability (CAT/MBA)',
        category: 'CAT & MBA Aptitude',
        examType: 'cat_mba',
        questionEn:
            'The difference between Compound Interest and Simple Interest on a certain sum at 10% p.a. for 2 years is ₹50. Find the principal sum.',
        questionTa:
            'ஒரு குறிப்பிட்ட அசலுக்கு ஆண்டுக்கு 10% வட்டி வீதத்தில் 2 ஆண்டுகளுக்கான கூட்டு வட்டிக்கும் தனி வட்டிக்கும் உள்ள வித்தியாசம் ₹50 எனில், அசல் தொகை எவ்வளவு?',
        optionsEn: ['₹5,000', '₹4,500', '₹6,000', '₹10,000'],
        optionsTa: ['₹5,000', '₹4,500', '₹6,000', '₹10,000'],
        correctIndex: 0,
        explanationEn:
            'For 2 years, CI - SI = P (r / 100)². Thus 50 = P (10 / 100)² = P / 100 ⇒ P = ₹5,000.',
        explanationTa:
            '2 ஆண்டுகளுக்கு CI - SI = P (r/100)². எனவே 50 = P × (1/100) ⇒ அசல் P = ₹5,000.',
        difficulty: 'medium',
      ),
      Question(
        id: 'cat_02',
        subject: 'Quantitative Ability (CAT/MBA)',
        category: 'CAT & MBA Aptitude',
        examType: 'cat_mba',
        questionEn:
            'A shopkeeper marks goods 40% above cost price and offers a 20% discount. What is his net profit percentage?',
        questionTa:
            'ஒரு வியாபாரி பொருளின் விலையை அடக்க விலையை விட 40% உயர்த்தி, 20% தள்ளுபடி அளித்தால் அவருக்குக் கிடைக்கும் நிகர இலாப சதவீதம் என்ன?',
        optionsEn: ['12% profit', '20% profit', '15% profit', '8% profit'],
        optionsTa: ['12% இலாபம்', '20% இலாபம்', '15% இலாபம்', '8% இலாபம்'],
        correctIndex: 0,
        explanationEn:
            'Let CP = 100. Marked Price = 140. Selling Price after 20% discount = 140 × 0.80 = 112. Net Profit = 12%.',
        explanationTa:
            'அடக்க விலை = 100 எனில் குறித்த விலை = 140. 20% தள்ளுபடிக்குப் பின் விற்ற விலை = 140 × 0.8 = 112. இலாபம் = 12%.',
        difficulty: 'easy',
      ),
      Question(
        id: 'cat_03',
        subject: 'DILR (Data Interpretation & Logic)',
        category: 'CAT & MBA Aptitude',
        examType: 'cat_mba',
        questionEn:
            'In a race of 1000 m, A beats B by 100 m and B beats C by 100 m. By how many meters does A beat C in the same race?',
        questionTa:
            '1000 மீட்டர் ஓட்டப்பந்தயத்தில் A, B-ஐ 100 மீட்டரிலும்; B, C-ஐ 100 மீட்டரிலும் வென்றால், A, C-ஐ எத்தனை மீட்டர் வித்தியாசத்தில் வெல்வார்?',
        optionsEn: ['190 meters', '200 meters', '180 meters', '210 meters'],
        optionsTa: ['190 மீட்டர்', '200 மீட்டர்', '180 மீட்டர்', '210 மீட்டர்'],
        correctIndex: 0,
        explanationEn:
            'When A runs 1000 m, B runs 900 m. Ratio B:C = 1000:900 = 10:9. So when B runs 900 m, C runs 900 × (9/10) = 810 m. Hence A beats C by 1000 - 810 = 190 m.',
        explanationTa:
            'A 1000 மீ ஓடும்போது B 900 மீ ஓடுவார். B 1000 மீ-க்கு C 900 மீ ஓடினால், B 900 மீ-க்கு C 810 மீ ஓடுவார். வித்தியாசம் = 190 மீ.',
        difficulty: 'hard',
      ),
      Question(
        id: 'cat_04',
        subject: 'Verbal Ability (VARC)',
        category: 'CAT & MBA Aptitude',
        examType: 'cat_mba',
        questionEn:
            'Choose the word most nearly OPPOSITE in meaning to "EPHEMERAL":',
        questionTa:
            '"EPHEMERAL" (தற்காலிகமான/குறுகிய கால) என்ற ஆங்கிலச் சொல்லின் சரியான எதிர்ச்சொல் (Antonym) எது?',
        optionsEn: ['Perpetual / Enduring', 'Fleeting', 'Transient', 'Momentary'],
        optionsTa: ['நிரந்தரமான (Perpetual / Enduring)', 'நிலையற்ற', 'கணநேர', 'மறையும்'],
        correctIndex: 0,
        explanationEn:
            '"Ephemeral" means lasting for a very short time (synonyms: fleeting, transient). Its antonym is "Perpetual" or "Enduring".',
        explanationTa:
            'Ephemeral என்றால் மிகக் குறுகிய காலம் நீடிப்பது; இதன் எதிர்ச்சொல் Perpetual / Enduring (நிரந்தரமானது).',
        difficulty: 'medium',
      ),
      Question(
        id: 'clat_01',
        subject: 'Constitutional & Legal Reasoning',
        category: 'CLAT & Legal Reasoning',
        examType: 'clat_law',
        questionEn:
            'Which Constitutional Writ literally means "To Have the Body Of" and protects a citizen against unlawful detention?',
        questionTa:
            '"உடலைக் கொண்டு வா" (To Have the Body Of) எனப் பொருள்பட்டு, சட்டவிரோதக் காவலில் இருந்து பாதுகாக்கும் அரசியலமைப்பு நீதிப்பேராணை (Writ) எது?',
        optionsEn: ['Habeas Corpus', 'Mandamus', 'Quo Warranto', 'Certiorari'],
        optionsTa: ['ஆட்கொணர்வு நீதிப்பேராணை (Habeas Corpus)', 'செயலுறுத்தும் ஆணை (Mandamus)', 'தகுதி வினவும் ஆணை', 'நெறிமுறைக் கேட்பு ஆணை'],
        correctIndex: 0,
        explanationEn:
            'Habeas Corpus can be issued by the Supreme Court (Art 32) and High Courts (Art 226) against both public authorities and private individuals for illegal detention.',
        explanationTa:
            'சட்டவிரோதமாகத் தடுத்து வைக்கப்பட்ட நபரை நீதிமன்றத்தில் ஆஜர்படுத்த ஆட்கொணர்வு நீதிப்பேராணை (Habeas Corpus) பிறப்பிக்கப்படுகிறது.',
        difficulty: 'easy',
      ),
      Question(
        id: 'clat_02',
        subject: 'Law of Torts',
        category: 'CLAT & Legal Reasoning',
        examType: 'clat_law',
        questionEn:
            'In the Law of Torts, the legal maxim "Injuria Sine Damno" means:',
        questionTa:
            'தீங்கியல் சட்டத்தில் (Law of Torts) "Injuria Sine Damno" என்ற சட்டப் பழமொழியின் பொருள் என்ன?',
        optionsEn: [
          'Infringement of a legal right without actual financial/physical loss (Actionable per se)',
          'Monetary loss without violation of any legal right',
          'No person can sue after 10 years',
          'Damage caused strictly by an Act of God',
        ],
        optionsTa: [
          'பொருள் இழப்பின்றி சட்ட உரிமை மீறப்படுதல் (வழக்குத் தொடரத் தகுதியானது)',
          'சட்ட உரிமை மீறலின்றி பண நஷ்டம் ஏற்படுதல்',
          '10 ஆண்டுகளுக்குப் பின் வழக்குத் தொடர முடியாது',
          'இயற்கைச் சீற்றத்தால் ஏற்படும் இழப்பு',
        ],
        correctIndex: 0,
        explanationEn:
            'In Ashby v. White (1703), a qualified voter was wrongfully prevented from voting. Even though his candidate won (no loss), his legal right was violated — actionable under Injuria Sine Damno.',
        explanationTa:
            'உண்மையான பண நஷ்டம் இல்லாவிட்டாலும் சட்ட உரிமை மீறப்பட்டால் (எ.கா: வாக்களிக்கத் தடுக்கப்படுதல்) வழக்குத் தொடரலாம் என்பதே Injuria Sine Damno.',
        difficulty: 'medium',
      ),
      Question(
        id: 'clat_03',
        subject: 'Law of Contracts',
        category: 'CLAT & Legal Reasoning',
        examType: 'clat_law',
        questionEn:
            'Under the Indian Contract Act, 1872 (established in Mohori Bibee v. Dharmodas Ghose), an agreement entered into with a minor is:',
        questionTa:
            'இந்திய ஒப்பந்தச் சட்டம் 1872-இன் படி (மோஹோரி பீபி வழக்கு), வயது வராத சிறாருடன் (Minor) செய்யப்படும் ஒப்பந்தம்:',
        optionsEn: [
          'Void ab initio (void from the very beginning)',
          'Valid and enforceable against minor',
          'Voidable at the option of the adult party',
          'Enforceable only after 1 year',
        ],
        optionsTa: [
          'தொடக்கத்திலிருந்தே செல்லாதது (Void ab initio)',
          'செல்லுபடியாகும் ஒப்பந்தம்',
          'பெரியவரின் விருப்பப்படி ரத்து செய்யக்கூடியது',
          '1 ஆண்டுக்குப் பிறகு செல்லும்',
        ],
        correctIndex: 0,
        explanationEn:
            'Under Section 11 of the Indian Contract Act, a minor lacks capacity to contract; the Privy Council held in Mohori Bibee (1903) that a minor’s agreement is void ab initio.',
        explanationTa:
            'இந்திய ஒப்பந்தச் சட்டம் பிரிவு 11-இன் கீழ் சிறாருக்கு ஒப்பந்தத் தகுதி இல்லாததால் அது ஆரம்பத்திலிருந்தே செல்லாததாகும் (Void ab initio).',
        difficulty: 'medium',
      ),
      Question(
        id: 'clat_04',
        subject: 'Legal Maxims',
        category: 'CLAT & Legal Reasoning',
        examType: 'clat_law',
        questionEn:
            'What does the fundamental criminal law maxim "Actus Non Facit Reum Nisi Mens Sit Rea" mean?',
        questionTa:
            'குற்றவியல் சட்டத்தின் அடிப்படைக் கோட்பாடான "Actus Non Facit Reum Nisi Mens Sit Rea" என்பதன் பொருள் என்ன?',
        optionsEn: [
          'An act alone does not make a person guilty unless accompanied by a guilty mind',
          'Ignorance of the law is a valid excuse',
          'Let the buyer beware before purchasing',
          'No one can be judge in their own cause',
        ],
        optionsTa: [
          'குற்ற எண்ணம் (Mens Rea) இல்லாத செயல் மட்டும் ஒருவரை குற்றவாளியாக்காது',
          'சட்டத்தை அறியாமை ஒரு மன்னிப்பாகும்',
          'வாங்குபவர் எச்சரிக்கையாக இருக்க வேண்டும்',
          'தனது வழக்கில் தானே நீதிபதியாக இருக்கக் கூடாது',
        ],
        correctIndex: 0,
        explanationEn:
            'Criminal liability generally requires both Actus Reus (guilty act) and Mens Rea (guilty intention).',
        explanationTa:
            'ஒரு குற்றம் நிரூபிக்கப்பட குற்றச் செயலும் (Actus Reus) குற்ற மனநிலையும் (Mens Rea) இரண்டும் அவசியம்.',
        difficulty: 'easy',
      ),
    ];
  }
}
