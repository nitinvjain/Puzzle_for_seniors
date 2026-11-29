/// Questions about the house, the kitchen, the road and his childhood.
///
/// The third batch of drawings for the quiz, written in the same source that
/// produced them so a question and its figure cannot drift apart. Bilingual
/// from birth, like the monuments and the wildlife.
///
/// The kite, the top and the doll are not general knowledge: they are what a
/// boy in Baoli had to play with in the nineteen-forties, and the thali, the
/// lota and the charpai are what stood in that house.
library;

import 'quiz_question.dart';

const List<QuizQuestion> gharQuestions = [
  QuizQuestion(
      question: 'Which bird is this?',
      questionHi: 'यह कौन सा पक्षी है?',
      options: ['Owl', 'Crow', 'Kite', 'Hawk'],
      optionsHi: ['उल्लू', 'कौआ', 'चील', 'बाज़'],
      answer: 0, difficulty: 1, topic: 'Science',
      figure: 'bd_ullu'),
  QuizQuestion(
      question: 'When is the owl awake?',
      questionHi: 'उल्लू कब सक्रिय रहता है?',
      options: ['At night', 'At noon', 'At dawn only', 'All day'],
      optionsHi: ['रात में', 'दोपहर में', 'केवल भोर में', 'पूरे दिन'],
      answer: 0, difficulty: 1, topic: 'Science',
      figure: 'bd_ullu'),
  QuizQuestion(
      question: 'Which bird is this?',
      questionHi: 'यह कौन सा पक्षी है?',
      options: ['Pigeon', 'Sparrow', 'Parrot', 'Myna'],
      optionsHi: ['कबूतर', 'गौरैया', 'तोता', 'मैना'],
      answer: 0, difficulty: 1, topic: 'Science',
      figure: 'bd_kabootar'),
  QuizQuestion(
      question: 'Which bird is this?',
      questionHi: 'यह कौन सा पक्षी है?',
      options: ['Cock', 'Peacock', 'Duck', 'Crane'],
      optionsHi: ['मुर्गा', 'मोर', 'बत्तख़', 'सारस'],
      answer: 0, difficulty: 1, topic: 'Science',
      figure: 'bd_murga'),
  QuizQuestion(
      question: 'At what hour does the cock crow?',
      questionHi: 'मुर्गा किस समय बाँग देता है?',
      options: ['At dawn', 'At midnight', 'At noon', 'At dusk'],
      optionsHi: ['भोर में', 'आधी रात को', 'दोपहर में', 'साँझ को'],
      answer: 0, difficulty: 1, topic: 'General',
      figure: 'bd_murga'),
  QuizQuestion(
      question: 'Which bird is this?',
      questionHi: 'यह कौन सा पक्षी है?',
      options: ['Duck', 'Hen', 'Pigeon', 'Owl'],
      optionsHi: ['बत्तख़', 'मुर्गी', 'कबूतर', 'उल्लू'],
      answer: 0, difficulty: 1, topic: 'Science',
      figure: 'bd_batakh'),
  QuizQuestion(
      question: 'What are a duck’s feet like?',
      questionHi: 'बत्तख़ के पैर कैसे होते हैं?',
      options: ['Webbed, for swimming', 'Clawed, for gripping', 'Hoofed', 'Long, for wading'],
      optionsHi: ['जाल वाले, तैरने के लिए', 'पंजों वाले, पकड़ने के लिए', 'खुर वाले', 'लंबे, चलने के लिए'],
      answer: 0, difficulty: 2, topic: 'Science',
      figure: 'bd_batakh'),
  QuizQuestion(
      question: 'What is this?',
      questionHi: 'यह क्या है?',
      options: ['Kite', 'Umbrella', 'Flag', 'Fan'],
      optionsHi: ['पतंग', 'छाता', 'झंडा', 'पंखा'],
      answer: 0, difficulty: 1, topic: 'General',
      figure: 'ch_patang'),
  QuizQuestion(
      question: 'On which festival are kites flown?',
      questionHi: 'पतंग किस त्योहार पर उड़ाई जाती है?',
      options: ['Makar Sankranti', 'Diwali', 'Holi', 'Dussehra'],
      optionsHi: ['मकर संक्रांति', 'दीवाली', 'होली', 'दशहरा'],
      answer: 0, difficulty: 2, topic: 'Culture',
      figure: 'ch_patang'),
  QuizQuestion(
      question: 'What is this toy?',
      questionHi: 'यह खिलौना क्या है?',
      options: ['Spinning top', 'Marble', 'Doll', 'Kite'],
      optionsHi: ['लट्टू', 'कंचा', 'गुड़िया', 'पतंग'],
      answer: 0, difficulty: 1, topic: 'Culture',
      figure: 'ch_lattu'),
  QuizQuestion(
      question: 'What is this toy?',
      questionHi: 'यह खिलौना क्या है?',
      options: ['Doll', 'Spinning top', 'Kite', 'Ball'],
      optionsHi: ['गुड़िया', 'लट्टू', 'पतंग', 'गेंद'],
      answer: 0, difficulty: 1, topic: 'Culture',
      figure: 'ch_gudiya'),
  QuizQuestion(
      question: 'What is this kitchen vessel?',
      questionHi: 'रसोई का यह बर्तन क्या है?',
      options: ['Thali', 'Kadhai', 'Tawa', 'Lota'],
      optionsHi: ['थाली', 'कड़ाही', 'तवा', 'लोटा'],
      answer: 0, difficulty: 1, topic: 'Culture',
      figure: 'kt_thali'),
  QuizQuestion(
      question: 'What is this kitchen vessel?',
      questionHi: 'रसोई का यह बर्तन क्या है?',
      options: ['Lota', 'Thali', 'Tawa', 'Belan'],
      optionsHi: ['लोटा', 'थाली', 'तवा', 'बेलन'],
      answer: 0, difficulty: 1, topic: 'Culture',
      figure: 'kt_lota'),
  QuizQuestion(
      question: 'What is this kitchen vessel?',
      questionHi: 'रसोई का यह बर्तन क्या है?',
      options: ['Kadhai', 'Thali', 'Lota', 'Tawa'],
      optionsHi: ['कड़ाही', 'थाली', 'लोटा', 'तवा'],
      answer: 0, difficulty: 1, topic: 'Culture',
      figure: 'kt_kadhai'),
  QuizQuestion(
      question: 'What is this kitchen vessel?',
      questionHi: 'रसोई का यह बर्तन क्या है?',
      options: ['Tawa', 'Kadhai', 'Thali', 'Chimta'],
      optionsHi: ['तवा', 'कड़ाही', 'थाली', 'चिमटा'],
      answer: 0, difficulty: 1, topic: 'Culture',
      figure: 'kt_tawa'),
  QuizQuestion(
      question: 'What is a tawa used for?',
      questionHi: 'तवा किसलिए प्रयोग होता है?',
      options: ['Baking rotis', 'Boiling water', 'Storing grain', 'Grinding spices'],
      optionsHi: ['रोटी सेंकने के लिए', 'पानी उबालने के लिए', 'अनाज रखने के लिए', 'मसाला पीसने के लिए'],
      answer: 0, difficulty: 1, topic: 'General',
      figure: 'kt_tawa'),
  QuizQuestion(
      question: 'What is this kitchen vessel?',
      questionHi: 'रसोई का यह बर्तन क्या है?',
      options: ['Chimta', 'Belan', 'Karchhi', 'Chakla'],
      optionsHi: ['चिमटा', 'बेलन', 'कड़छी', 'चकला'],
      answer: 0, difficulty: 1, topic: 'Culture',
      figure: 'kt_chimta'),
  QuizQuestion(
      question: 'What is a chimta used for?',
      questionHi: 'चिमटा किसलिए प्रयोग होता है?',
      options: ['Holding something hot', 'Rolling out rotis', 'Measuring grain', 'Stirring daal'],
      optionsHi: ['गरम चीज़ पकड़ने के लिए', 'रोटी बेलने के लिए', 'अनाज नापने के लिए', 'दाल चलाने के लिए'],
      answer: 0, difficulty: 1, topic: 'General',
      figure: 'kt_chimta'),
  QuizQuestion(
      question: 'What is this kitchen vessel?',
      questionHi: 'रसोई का यह बर्तन क्या है?',
      options: ['Belan', 'Chimta', 'Tawa', 'Lota'],
      optionsHi: ['बेलन', 'चिमटा', 'तवा', 'लोटा'],
      answer: 0, difficulty: 1, topic: 'Culture',
      figure: 'kt_belan'),
  QuizQuestion(
      question: 'What is this?',
      questionHi: 'यह सवारी क्या है?',
      options: ['Boat', 'Raft', 'Ship', 'Bridge'],
      optionsHi: ['नाव', 'बेड़ा', 'जहाज़', 'पुल'],
      answer: 0, difficulty: 1, topic: 'General',
      figure: 'vh_naav'),
  QuizQuestion(
      question: 'What is this?',
      questionHi: 'यह सवारी क्या है?',
      options: ['Railway train', 'Bus', 'Lorry', 'Tram'],
      optionsHi: ['रेलगाड़ी', 'बस', 'लॉरी', 'ट्राम'],
      answer: 0, difficulty: 1, topic: 'General',
      figure: 'vh_railgadi'),
  QuizQuestion(
      question: 'What did a steam engine burn?',
      questionHi: 'भाप का इंजन किससे चलता था?',
      options: ['Coal', 'Diesel', 'Petrol', 'Electricity'],
      optionsHi: ['कोयले से', 'डीज़ल से', 'पेट्रोल से', 'बिजली से'],
      answer: 0, difficulty: 2, topic: 'Science',
      figure: 'vh_railgadi'),
  QuizQuestion(
      question: 'What is this?',
      questionHi: 'यह सवारी क्या है?',
      options: ['Bus', 'Railway train', 'Lorry', 'Tonga'],
      optionsHi: ['बस', 'रेलगाड़ी', 'लॉरी', 'ताँगा'],
      answer: 0, difficulty: 1, topic: 'General',
      figure: 'vh_bus'),
  QuizQuestion(
      question: 'What is this?',
      questionHi: 'यह सवारी क्या है?',
      options: ['Cycle rickshaw', 'Tonga', 'Bullock cart', 'Scooter'],
      optionsHi: ['रिक्शा', 'ताँगा', 'बैलगाड़ी', 'स्कूटर'],
      answer: 0, difficulty: 1, topic: 'General',
      figure: 'vh_riksha'),
  QuizQuestion(
      question: 'What is this?',
      questionHi: 'यह क्या है?',
      options: ['Charpai', 'Table', 'Bench', 'Almirah'],
      optionsHi: ['चारपाई', 'मेज़', 'बेंच', 'अलमारी'],
      answer: 0, difficulty: 1, topic: 'Culture',
      figure: 'hm_charpai'),
  QuizQuestion(
      question: 'What is the top of a charpai woven from?',
      questionHi: 'चारपाई का ऊपरी भाग किससे बुना जाता है?',
      options: ['Tape or rope', 'Iron wire', 'Bamboo sheet', 'Cloth'],
      optionsHi: ['निवाड़ या रस्सी से', 'लोहे के तार से', 'बाँस की चटाई से', 'कपड़े से'],
      answer: 0, difficulty: 2, topic: 'Culture',
      figure: 'hm_charpai'),
  QuizQuestion(
      question: 'What is this?',
      questionHi: 'यह क्या है?',
      options: ['Hand fan', 'Umbrella', 'Winnow', 'Tray'],
      optionsHi: ['हाथ का पंखा', 'छाता', 'सूप', 'थाली'],
      answer: 0, difficulty: 1, topic: 'Culture',
      figure: 'hm_pankha'),
  QuizQuestion(
      question: 'What is this?',
      questionHi: 'यह क्या है?',
      options: ['Chair', 'Stool', 'Charpai', 'Table'],
      optionsHi: ['कुर्सी', 'स्टूल', 'चारपाई', 'मेज़'],
      answer: 0, difficulty: 1, topic: 'Culture',
      figure: 'hm_kursi'),
  QuizQuestion(
      question: 'What is this?',
      questionHi: 'यह क्या है?',
      options: ['Trunk', 'Almirah', 'Box bed', 'Suitcase'],
      optionsHi: ['संदूक', 'अलमारी', 'पेटी', 'सूटकेस'],
      answer: 0, difficulty: 1, topic: 'Culture',
      figure: 'hm_sandook'),
];
