/// Ready-made questions, and the wrong answers to go with them.
///
/// The family filling this in should type one word per question, not four.
/// A blank page asking for forty questions, each with three plausible wrong
/// answers, is an evening nobody finishes; forty prompts each wanting a
/// single word is an evening somebody enjoys. So every template names a
/// [pool], and the game draws the wrong answers itself.
library;

/// A question the family can take as it stands, or edit, or ignore.
class LifeTemplate {
  final String id;
  final String promptHi;
  final String promptEn;
  final String noteHi;
  final String noteEn;

  /// Which pool the answer belongs to, so the wrong answers are the same kind
  /// of thing. Empty means the game falls back to other answers in the list.
  final String pool;

  const LifeTemplate({
    required this.id,
    required this.promptHi,
    required this.promptEn,
    required this.noteHi,
    required this.noteEn,
    required this.pool,
  });
}

/// Pool ids. Kept as constants because they are written in two files and a
/// typo in one of them would quietly cost a question its wrong answers.
class LifePools {
  static const String place = 'place';
  static const String nameMale = 'nameM';
  static const String nameFemale = 'nameF';
  static const String subject = 'subject';
  static const String year = 'year';
  static const String count = 'count';
  static const String grade = 'grade';
  static const String degree = 'degree';
  static const String singerMale = 'singerM';
  static const String singerFemale = 'singerF';
  static const String film = 'film';
  static const String sweet = 'sweet';
  static const String festival = 'festival';
  static const String vegetable = 'vegetable';
  static const String newspaper = 'newspaper';
  static const String vehicle = 'vehicle';
  static const String watch = 'watch';
  static const String radio = 'radio';
  static const String cycle = 'cycle';
  static const String sport = 'sport';
  static const String drink = 'drink';
}

/// The wrong answers, by pool.
///
/// The places are western Uttar Pradesh, because that is where this was
/// first needed. They are the one pool that is regional rather than general,
/// and a family somewhere else should replace the list -- though in practice
/// it matters less than it looks, because the game prefers other places the
/// family themselves typed and only tops up from here.
const Map<String, List<String>> lifeDistractorPools = <String, List<String>>{
  LifePools.place: <String>[
    'बड़ौत', 'बागपत', 'खेकड़ा', 'छपरौली', 'बिनौली', 'दोघट',
    'सरधना', 'शामली', 'कांधला', 'मेरठ', 'मुज़फ़्फ़रनगर', 'हापुड़',
    'बुलंदशहर', 'मवाना', 'किठौर', 'सिवालखास',
  ],
  LifePools.nameMale: <String>[
    'ओमप्रकाश', 'रामस्वरूप', 'जगदीश', 'हरिश्चंद्र', 'सत्यप्रकाश',
    'देवीदयाल', 'कृष्णचंद्र', 'शिवचरण', 'रघुवीर', 'मदनलाल',
    'ब्रजमोहन', 'प्रेमचंद', 'हुकुमचंद', 'चंद्रभान', 'रामकिशोर',
    'सुरेशचंद्र',
  ],
  LifePools.nameFemale: <String>[
    'शकुंतला', 'कमलेश', 'सरोज', 'विमला', 'सुशीला', 'कृष्णा',
    'प्रेमवती', 'शांति', 'राजरानी', 'सावित्री', 'कौशल्या', 'उर्मिला',
    'चंद्रकांता', 'मायादेवी', 'रामप्यारी', 'इंद्रा',
  ],
  LifePools.subject: <String>[
    'गणित', 'भौतिकी', 'रसायन', 'हिंदी', 'अंग्रेज़ी', 'इतिहास',
    'भूगोल', 'नागरिक शास्त्र', 'अर्थशास्त्र', 'संस्कृत', 'जीव विज्ञान',
    'वाणिज्य',
  ],
  LifePools.grade: <String>[
    'छठी', 'सातवीं', 'आठवीं', 'नौवीं', 'दसवीं', 'ग्यारहवीं', 'बारहवीं',
  ],
  LifePools.degree: <String>[
    'बी.ए.', 'एम.ए.', 'बी.एससी.', 'एम.एससी.', 'बी.एड.', 'एल.एल.बी.',
    'बी.कॉम.', 'एम.कॉम.',
  ],
  LifePools.singerMale: <String>[
    'मोहम्मद रफ़ी', 'मुकेश', 'किशोर कुमार', 'मन्ना डे', 'तलत महमूद',
    'हेमंत कुमार', 'महेंद्र कपूर', 'के.एल. सहगल',
  ],
  LifePools.singerFemale: <String>[
    'लता मंगेशकर', 'आशा भोसले', 'गीता दत्त', 'शमशाद बेगम',
    'सुमन कल्याणपुर', 'नूरजहाँ', 'सुरैया',
  ],
  LifePools.film: <String>[
    'मुग़ल-ए-आज़म', 'मदर इंडिया', 'आवारा', 'श्री 420', 'गाइड', 'प्यासा',
    'दो बीघा ज़मीन', 'नया दौर', 'अनाड़ी', 'संगम', 'पाकीज़ा', 'शोले',
  ],
  LifePools.sweet: <String>[
    'जलेबी', 'गुलाब जामुन', 'रसगुल्ला', 'पेड़ा', 'लड्डू', 'बर्फ़ी',
    'इमरती', 'सोहन हलवा', 'खीर', 'गाजर का हलवा',
  ],
  LifePools.festival: <String>[
    'होली', 'दिवाली', 'दशहरा', 'रक्षाबंधन', 'जन्माष्टमी',
    'मकर संक्रांति', 'नवरात्रि', 'गंगा दशहरा',
  ],
  LifePools.vegetable: <String>[
    'भिंडी', 'लौकी', 'तोरई', 'करेला', 'बैंगन', 'सरसों का साग',
    'अरबी', 'कद्दू', 'परवल', 'आलू-गोभी',
  ],
  LifePools.newspaper: <String>[
    'अमर उजाला', 'दैनिक जागरण', 'हिंदुस्तान', 'नवभारत टाइम्स', 'आज',
    'स्वतंत्र भारत', 'राष्ट्रीय सहारा',
  ],
  LifePools.vehicle: <String>[
    'लैम्ब्रेटा', 'बजाज चेतक', 'राजदूत', 'येज़दी', 'बुलेट', 'फ़िएट',
    'एम्बेसडर', 'विजय सुपर', 'हीरो होंडा',
  ],
  LifePools.watch: <String>[
    'एचएमटी', 'फ़ेवर-ल्यूबा', 'रिकोह', 'सिटिज़न', 'सेइको', 'रोमर',
    'अल्विन',
  ],
  LifePools.radio: <String>[
    'मर्फ़ी', 'फ़िलिप्स', 'बुश', 'ईसीई', 'तोशिबा', 'नेल्को', 'सोनी',
  ],
  LifePools.cycle: <String>[
    'हरक्यूलिस', 'एटलस', 'हीरो', 'रैले', 'बीएसए', 'एवन', 'रोडमास्टर',
  ],
  LifePools.sport: <String>[
    'कबड्डी', 'कुश्ती', 'हॉकी', 'क्रिकेट', 'गिल्ली-डंडा', 'शतरंज',
    'कैरम', 'ताश',
  ],
  LifePools.drink: <String>[
    'चाय', 'दूध', 'लस्सी', 'छाछ', 'गुड़ की चाय', 'काढ़ा',
  ],
};

/// The questions offered to the family, in the order they are offered.
///
/// Ordered so that the easiest and warmest come first: a family that fills in
/// only the first ten has still made a playable game, and the ten they filled
/// are the ten he is most certain to know.
const List<LifeTemplate> lifeTemplates = <LifeTemplate>[
  // --- the village and the people in it ------------------------------------
  LifeTemplate(
    id: 'village',
    promptHi: 'आप किस गाँव से हैं?',
    promptEn: 'Which village are you from?',
    noteHi: 'गाँव',
    noteEn: 'Village',
    pool: LifePools.place,
  ),
  LifeTemplate(
    id: 'wife',
    promptHi: 'आपकी पत्नी का नाम क्या है?',
    promptEn: "Your wife's name?",
    noteHi: 'परिवार',
    noteEn: 'Family',
    pool: LifePools.nameFemale,
  ),
  LifeTemplate(
    id: 'father',
    promptHi: 'आपके पिताजी का नाम क्या था?',
    promptEn: "Your father's name?",
    noteHi: 'परिवार',
    noteEn: 'Family',
    pool: LifePools.nameMale,
  ),
  LifeTemplate(
    id: 'mother',
    promptHi: 'आपकी माताजी का नाम क्या था?',
    promptEn: "Your mother's name?",
    noteHi: 'परिवार',
    noteEn: 'Family',
    pool: LifePools.nameFemale,
  ),
  LifeTemplate(
    id: 'subject_taught',
    promptHi: 'आप कौन सा विषय पढ़ाते थे?',
    promptEn: 'Which subject did you teach?',
    noteHi: 'काम',
    noteEn: 'Work',
    pool: LifePools.subject,
  ),
  LifeTemplate(
    id: 'work_town',
    promptHi: 'आपने किस शहर में पढ़ाया?',
    promptEn: 'Which town did you teach in?',
    noteHi: 'काम',
    noteEn: 'Work',
    pool: LifePools.place,
  ),
  LifeTemplate(
    id: 'childhood',
    promptHi: 'आपका बचपन कहाँ बीता?',
    promptEn: 'Where did you spend your childhood?',
    noteHi: 'गाँव',
    noteEn: 'Village',
    pool: LifePools.place,
  ),
  LifeTemplate(
    id: 'son',
    promptHi: 'आपके बेटे का नाम क्या है?',
    promptEn: "Your son's name?",
    noteHi: 'परिवार',
    noteEn: 'Family',
    pool: LifePools.nameMale,
  ),
  LifeTemplate(
    id: 'daughter',
    promptHi: 'आपकी बेटी का नाम क्या है?',
    promptEn: "Your daughter's name?",
    noteHi: 'परिवार',
    noteEn: 'Family',
    pool: LifePools.nameFemale,
  ),
  LifeTemplate(
    id: 'brother',
    promptHi: 'आपके भाई का नाम क्या है?',
    promptEn: "Your brother's name?",
    noteHi: 'परिवार',
    noteEn: 'Family',
    pool: LifePools.nameMale,
  ),

  // --- the rest of the family ----------------------------------------------
  LifeTemplate(
    id: 'sister',
    promptHi: 'आपकी बहन का नाम क्या है?',
    promptEn: "Your sister's name?",
    noteHi: 'परिवार',
    noteEn: 'Family',
    pool: LifePools.nameFemale,
  ),
  LifeTemplate(
    id: 'grandson',
    promptHi: 'आपके पोते का नाम क्या है?',
    promptEn: "Your grandson's name?",
    noteHi: 'परिवार',
    noteEn: 'Family',
    pool: LifePools.nameMale,
  ),
  LifeTemplate(
    id: 'granddaughter',
    promptHi: 'आपकी पोती का नाम क्या है?',
    promptEn: "Your granddaughter's name?",
    noteHi: 'परिवार',
    noteEn: 'Family',
    pool: LifePools.nameFemale,
  ),
  LifeTemplate(
    id: 'friend',
    promptHi: 'आपके सबसे पक्के दोस्त का नाम?',
    promptEn: "Your closest friend's name?",
    noteHi: 'दोस्त',
    noteEn: 'Friends',
    pool: LifePools.nameMale,
  ),
  LifeTemplate(
    id: 'nanihal',
    promptHi: 'आपका ननिहाल कहाँ है?',
    promptEn: "Where is your mother's village?",
    noteHi: 'गाँव',
    noteEn: 'Village',
    pool: LifePools.place,
  ),

  // --- work and study -------------------------------------------------------
  LifeTemplate(
    id: 'college',
    promptHi: 'आप किस कॉलेज में पढ़ाते थे?',
    promptEn: 'Which college did you teach at?',
    noteHi: 'काम',
    noteEn: 'Work',
    pool: '',
  ),
  LifeTemplate(
    id: 'classes',
    promptHi: 'आप कौन सी कक्षा पढ़ाते थे?',
    promptEn: 'Which class did you teach?',
    noteHi: 'काम',
    noteEn: 'Work',
    pool: LifePools.grade,
  ),
  LifeTemplate(
    id: 'years_taught',
    promptHi: 'आपने कितने साल पढ़ाया?',
    promptEn: 'How many years did you teach?',
    noteHi: 'काम',
    noteEn: 'Work',
    pool: LifePools.count,
  ),
  LifeTemplate(
    id: 'degree',
    promptHi: 'आपने कौन सी डिग्री ली?',
    promptEn: 'Which degree did you take?',
    noteHi: 'पढ़ाई',
    noteEn: 'Study',
    pool: LifePools.degree,
  ),
  LifeTemplate(
    id: 'school',
    promptHi: 'आपने किस स्कूल में पढ़ा?',
    promptEn: 'Which school did you study at?',
    noteHi: 'पढ़ाई',
    noteEn: 'Study',
    pool: '',
  ),
  LifeTemplate(
    id: 'first_job',
    promptHi: 'आपकी पहली नौकरी कहाँ लगी?',
    promptEn: 'Where was your first job?',
    noteHi: 'काम',
    noteEn: 'Work',
    pool: LifePools.place,
  ),

  // --- the dates ------------------------------------------------------------
  LifeTemplate(
    id: 'birth_year',
    promptHi: 'आपका जन्म किस साल हुआ?',
    promptEn: 'Which year were you born?',
    noteHi: 'साल',
    noteEn: 'Year',
    pool: LifePools.year,
  ),
  LifeTemplate(
    id: 'marriage_year',
    promptHi: 'आपकी शादी किस साल हुई?',
    promptEn: 'Which year were you married?',
    noteHi: 'साल',
    noteEn: 'Year',
    pool: LifePools.year,
  ),
  LifeTemplate(
    id: 'marriage_place',
    promptHi: 'आपकी शादी कहाँ हुई थी?',
    promptEn: 'Where were you married?',
    noteHi: 'परिवार',
    noteEn: 'Family',
    pool: LifePools.place,
  ),
  LifeTemplate(
    id: 'retire_year',
    promptHi: 'आप किस साल रिटायर हुए?',
    promptEn: 'Which year did you retire?',
    noteHi: 'साल',
    noteEn: 'Year',
    pool: LifePools.year,
  ),

  // --- what he liked --------------------------------------------------------
  LifeTemplate(
    id: 'singer_male',
    promptHi: 'आपका पसंदीदा गायक कौन है?',
    promptEn: 'Your favourite singer?',
    noteHi: 'पसंद',
    noteEn: 'Likes',
    pool: LifePools.singerMale,
  ),
  LifeTemplate(
    id: 'singer_female',
    promptHi: 'आपकी पसंदीदा गायिका कौन है?',
    promptEn: 'Your favourite female singer?',
    noteHi: 'पसंद',
    noteEn: 'Likes',
    pool: LifePools.singerFemale,
  ),
  LifeTemplate(
    id: 'film',
    promptHi: 'आपकी पसंदीदा फ़िल्म कौन सी है?',
    promptEn: 'Your favourite film?',
    noteHi: 'पसंद',
    noteEn: 'Likes',
    pool: LifePools.film,
  ),
  LifeTemplate(
    id: 'sweet',
    promptHi: 'आपको कौन सी मिठाई पसंद है?',
    promptEn: 'Which sweet do you like?',
    noteHi: 'पसंद',
    noteEn: 'Likes',
    pool: LifePools.sweet,
  ),
  LifeTemplate(
    id: 'festival',
    promptHi: 'आपका पसंदीदा त्योहार कौन सा है?',
    promptEn: 'Your favourite festival?',
    noteHi: 'पसंद',
    noteEn: 'Likes',
    pool: LifePools.festival,
  ),
  LifeTemplate(
    id: 'vegetable',
    promptHi: 'आपको कौन सी सब्ज़ी पसंद है?',
    promptEn: 'Which vegetable do you like?',
    noteHi: 'पसंद',
    noteEn: 'Likes',
    pool: LifePools.vegetable,
  ),
  LifeTemplate(
    id: 'newspaper',
    promptHi: 'आप कौन सा अख़बार पढ़ते थे?',
    promptEn: 'Which newspaper did you read?',
    noteHi: 'पसंद',
    noteEn: 'Likes',
    pool: LifePools.newspaper,
  ),
  LifeTemplate(
    id: 'sport',
    promptHi: 'आपका पसंदीदा खेल कौन सा है?',
    promptEn: 'Your favourite game?',
    noteHi: 'पसंद',
    noteEn: 'Likes',
    pool: LifePools.sport,
  ),
  LifeTemplate(
    id: 'drink',
    promptHi: 'आप सुबह क्या पीते हैं?',
    promptEn: 'What do you drink in the morning?',
    noteHi: 'रोज़ की बात',
    noteEn: 'Everyday',
    pool: LifePools.drink,
  ),

  // --- the things he owned --------------------------------------------------
  LifeTemplate(
    id: 'vehicle',
    promptHi: 'आपकी पहली गाड़ी कौन सी थी?',
    promptEn: 'Your first vehicle?',
    noteHi: 'सामान',
    noteEn: 'Things',
    pool: LifePools.vehicle,
  ),
  LifeTemplate(
    id: 'cycle',
    promptHi: 'आप कौन सी साइकिल चलाते थे?',
    promptEn: 'Which cycle did you ride?',
    noteHi: 'सामान',
    noteEn: 'Things',
    pool: LifePools.cycle,
  ),
  LifeTemplate(
    id: 'watch',
    promptHi: 'आपकी पहली घड़ी कौन सी थी?',
    promptEn: 'Your first watch?',
    noteHi: 'सामान',
    noteEn: 'Things',
    pool: LifePools.watch,
  ),
  LifeTemplate(
    id: 'radio',
    promptHi: 'आपके पास कौन सा रेडियो था?',
    promptEn: 'Which radio did you have?',
    noteHi: 'सामान',
    noteEn: 'Things',
    pool: LifePools.radio,
  ),
];
