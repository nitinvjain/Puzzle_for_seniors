/// The questions asked about a monument or a piece of apparatus.
///
/// Written at the same time as the sixteen drawings they refer to, in one
/// source that produced both the painter calls and a contact sheet, so a
/// question and its picture cannot drift apart.
///
/// Why drawings and not photographs: a photograph of a monument belongs to
/// whoever took it, and an uncredited one belongs to them just as surely --
/// an unknown author means permission cannot be asked for, not that it is not
/// needed. A drawing of a four-hundred-year-old building, made here, carries
/// no such question at all. It also costs no asset bundle and stays sharp at
/// any size on an eleven-inch tablet, which a small photograph enlarged does
/// not.
///
/// Bilingual from birth, unlike the 3,649 questions that came before: these
/// carry questionHi and optionsHi, so they read in Hindi on a screen that
/// opens in Hindi. Proper nouns are given in Devanagari.
///
/// Each picture carries two or three questions and they are spread across
/// History, Geography, Science and Culture rather than piled into one topic,
/// because the round builder admits at most two questions per topic in each
/// block of five.
library;

import 'quiz_question.dart';

const List<QuizQuestion> monumentQuestions = [
  QuizQuestion(
      question: 'Which monument is this?',
      questionHi: 'यह कौन सा स्मारक है?',
      options: ['The Taj Mahal', 'The Red Fort', 'Humayun’s Tomb', 'Fatehpur Sikri'],
      optionsHi: ['ताज महल', 'लाल क़िला', 'हुमायूँ का मक़बरा', 'फ़तेहपुर सीकरी'],
      answer: 0, difficulty: 1, topic: 'History',
      figure: 'mon_taj'),
  QuizQuestion(
      question: 'In which city does this monument stand?',
      questionHi: 'यह स्मारक किस शहर में है?',
      options: ['Agra', 'Delhi', 'Jaipur', 'Lucknow'],
      optionsHi: ['आगरा', 'दिल्ली', 'जयपुर', 'लखनऊ'],
      answer: 0, difficulty: 1, topic: 'Geography',
      figure: 'mon_taj'),
  QuizQuestion(
      question: 'Which emperor had the Taj Mahal built?',
      questionHi: 'ताज महल किस बादशाह ने बनवाया था?',
      options: ['Shah Jahan', 'Akbar', 'Aurangzeb', 'Babur'],
      optionsHi: ['शाहजहाँ', 'अकबर', 'औरंगज़ेब', 'बाबर'],
      answer: 0, difficulty: 2, topic: 'History',
      figure: 'mon_taj'),
  QuizQuestion(
      question: 'Which monument is this?',
      questionHi: 'यह कौन सा स्मारक है?',
      options: ['The Qutub Minar', 'The Charminar', 'Vijay Stambh', 'The Hawa Mahal'],
      optionsHi: ['क़ुतुब मीनार', 'चारमीनार', 'विजय स्तंभ', 'हवा महल'],
      answer: 0, difficulty: 1, topic: 'History',
      figure: 'mon_qutub'),
  QuizQuestion(
      question: 'In which city does this monument stand?',
      questionHi: 'यह स्मारक किस शहर में है?',
      options: ['Delhi', 'Agra', 'Hyderabad', 'Bhopal'],
      optionsHi: ['दिल्ली', 'आगरा', 'हैदराबाद', 'भोपाल'],
      answer: 0, difficulty: 1, topic: 'Geography',
      figure: 'mon_qutub'),
  QuizQuestion(
      question: 'Which monument is this?',
      questionHi: 'यह कौन सा स्मारक है?',
      options: ['India Gate', 'The Gateway of India', 'Buland Darwaza', 'The Red Fort'],
      optionsHi: ['इंडिया गेट', 'गेटवे ऑफ़ इंडिया', 'बुलंद दरवाज़ा', 'लाल क़िला'],
      answer: 0, difficulty: 1, topic: 'History',
      figure: 'mon_indiagate'),
  QuizQuestion(
      question: 'India Gate was built in memory of whom?',
      questionHi: 'इंडिया गेट किसकी स्मृति में बनाया गया था?',
      options: ['Soldiers who died in the First World War', 'The kings of Delhi', 'The builders of the city', 'A Mughal empress'],
      optionsHi: ['प्रथम विश्वयुद्ध में शहीद सैनिकों की', 'दिल्ली के राजाओं की', 'नगर के निर्माताओं की', 'एक मुग़ल बेगम की'],
      answer: 0, difficulty: 2, topic: 'History',
      figure: 'mon_indiagate'),
  QuizQuestion(
      question: 'Which monument is this?',
      questionHi: 'यह कौन सा स्मारक है?',
      options: ['The Charminar', 'The Qutub Minar', 'The Gateway of India', 'India Gate'],
      optionsHi: ['चारमीनार', 'क़ुतुब मीनार', 'गेटवे ऑफ़ इंडिया', 'इंडिया गेट'],
      answer: 0, difficulty: 2, topic: 'History',
      figure: 'mon_charminar'),
  QuizQuestion(
      question: 'In which city does this monument stand?',
      questionHi: 'यह स्मारक किस शहर में है?',
      options: ['Hyderabad', 'Delhi', 'Mumbai', 'Chennai'],
      optionsHi: ['हैदराबाद', 'दिल्ली', 'मुंबई', 'चेन्नई'],
      answer: 0, difficulty: 2, topic: 'Geography',
      figure: 'mon_charminar'),
  QuizQuestion(
      question: 'Which monument is this?',
      questionHi: 'यह कौन सा स्मारक है?',
      options: ['The Red Fort', 'Agra Fort', 'Gwalior Fort', 'Golconda Fort'],
      optionsHi: ['लाल क़िला', 'आगरा का क़िला', 'ग्वालियर का क़िला', 'गोलकुंडा का क़िला'],
      answer: 0, difficulty: 1, topic: 'History',
      figure: 'mon_redfort'),
  QuizQuestion(
      question: 'From which fort does the Prime Minister address the nation on Independence Day?',
      questionHi: 'स्वतंत्रता दिवस पर प्रधानमंत्री किस क़िले से देश को संबोधित करते हैं?',
      options: ['The Red Fort', 'Agra Fort', 'Purana Qila', 'Golconda Fort'],
      optionsHi: ['लाल क़िला', 'आगरा का क़िला', 'पुराना क़िला', 'गोलकुंडा का क़िला'],
      answer: 0, difficulty: 1, topic: 'History',
      figure: 'mon_redfort'),
  QuizQuestion(
      question: 'Which monument is this?',
      questionHi: 'यह कौन सा स्मारक है?',
      options: ['The Gateway of India', 'India Gate', 'The Charminar', 'Buland Darwaza'],
      optionsHi: ['गेटवे ऑफ़ इंडिया', 'इंडिया गेट', 'चारमीनार', 'बुलंद दरवाज़ा'],
      answer: 0, difficulty: 2, topic: 'History',
      figure: 'mon_gateway'),
  QuizQuestion(
      question: 'In which city does this monument stand?',
      questionHi: 'यह स्मारक किस शहर में है?',
      options: ['Mumbai', 'Goa', 'Kolkata', 'Chennai'],
      optionsHi: ['मुंबई', 'गोवा', 'कोलकाता', 'चेन्नई'],
      answer: 0, difficulty: 1, topic: 'Geography',
      figure: 'mon_gateway'),
  QuizQuestion(
      question: 'This famous stone wheel belongs to which temple?',
      questionHi: 'यह प्रसिद्ध पत्थर का पहिया किस मंदिर का है?',
      options: ['The Sun Temple at Konark', 'The Jagannath Temple', 'The Lingaraj Temple', 'The Brihadeeswara Temple'],
      optionsHi: ['कोणार्क का सूर्य मंदिर', 'जगन्नाथ मंदिर', 'लिंगराज मंदिर', 'बृहदीश्वर मंदिर'],
      answer: 0, difficulty: 2, topic: 'Culture',
      figure: 'mon_konark'),
  QuizQuestion(
      question: 'The Konark Sun Temple stands in which state?',
      questionHi: 'कोणार्क का सूर्य मंदिर किस राज्य में है?',
      options: ['Odisha', 'Bengal', 'Bihar', 'Andhra Pradesh'],
      optionsHi: ['ओडिशा', 'बंगाल', 'बिहार', 'आंध्र प्रदेश'],
      answer: 0, difficulty: 2, topic: 'Geography',
      figure: 'mon_konark'),
  QuizQuestion(
      question: 'Which monument is this?',
      questionHi: 'यह कौन सा स्मारक है?',
      options: ['The Great Stupa at Sanchi', 'The Char Minar', 'The Ajanta caves', 'The Ellora caves'],
      optionsHi: ['साँची का स्तूप', 'चारमीनार', 'अजंता की गुफाएँ', 'एलोरा की गुफाएँ'],
      answer: 0, difficulty: 2, topic: 'History',
      figure: 'mon_sanchi'),
  QuizQuestion(
      question: 'The Sanchi Stupa was first built in the reign of which emperor?',
      questionHi: 'साँची का स्तूप सबसे पहले किस सम्राट के शासनकाल में बना?',
      options: ['Ashoka', 'Chandragupta II', 'Harsha', 'Kanishka'],
      optionsHi: ['अशोक', 'चंद्रगुप्त द्वितीय', 'हर्ष', 'कनिष्क'],
      answer: 0, difficulty: 3, topic: 'History',
      figure: 'mon_sanchi'),
  QuizQuestion(
      question: 'Which monument is this?',
      questionHi: 'यह कौन सा स्मारक है?',
      options: ['The Hawa Mahal', 'The City Palace', 'The Jal Mahal', 'Amer Fort'],
      optionsHi: ['हवा महल', 'सिटी पैलेस', 'जल महल', 'आमेर का क़िला'],
      answer: 0, difficulty: 2, topic: 'History',
      figure: 'mon_hawamahal'),
  QuizQuestion(
      question: 'In which city does this monument stand?',
      questionHi: 'यह स्मारक किस शहर में है?',
      options: ['Jaipur', 'Udaipur', 'Jodhpur', 'Agra'],
      optionsHi: ['जयपुर', 'उदयपुर', 'जोधपुर', 'आगरा'],
      answer: 0, difficulty: 1, topic: 'Geography',
      figure: 'mon_hawamahal'),
  QuizQuestion(
      question: 'What is this instrument?',
      questionHi: 'यह उपकरण क्या है?',
      options: ['A microscope', 'A telescope', 'A barometer', 'A periscope'],
      optionsHi: ['सूक्ष्मदर्शी', 'दूरदर्शी', 'वायुदाबमापी', 'पेरिस्कोप'],
      answer: 0, difficulty: 1, topic: 'Science',
      figure: 'app_microscope'),
  QuizQuestion(
      question: 'What is a microscope used for?',
      questionHi: 'सूक्ष्मदर्शी का उपयोग किसलिए होता है?',
      options: ['To see very small things', 'To see distant stars', 'To measure heat', 'To weigh things'],
      optionsHi: ['बहुत छोटी वस्तुएँ देखने के लिए', 'दूर के तारे देखने के लिए', 'ताप मापने के लिए', 'वज़न तौलने के लिए'],
      answer: 0, difficulty: 1, topic: 'Science',
      figure: 'app_microscope'),
  QuizQuestion(
      question: 'What is the glassware in the picture called?',
      questionHi: 'चित्र में दिखाया गया काँच का उपकरण क्या कहलाता है?',
      options: ['A test tube', 'A beaker', 'A funnel', 'A burette'],
      optionsHi: ['परखनली', 'बीकर', 'कीप', 'ब्यूरेट'],
      answer: 0, difficulty: 1, topic: 'Science',
      figure: 'app_testtube'),
  QuizQuestion(
      question: 'What is this instrument?',
      questionHi: 'यह उपकरण क्या है?',
      options: ['A thermometer', 'A barometer', 'An ammeter', 'A voltmeter'],
      optionsHi: ['तापमापी', 'वायुदाबमापी', 'अमीटर', 'वोल्टमीटर'],
      answer: 0, difficulty: 1, topic: 'Science',
      figure: 'app_thermometer'),
  QuizQuestion(
      question: 'What does a thermometer measure?',
      questionHi: 'तापमापी से क्या मापा जाता है?',
      options: ['Temperature', 'Air pressure', 'Electric current', 'Weight'],
      optionsHi: ['तापमान', 'वायुदाब', 'विद्युत धारा', 'भार'],
      answer: 0, difficulty: 1, topic: 'Science',
      figure: 'app_thermometer'),
  QuizQuestion(
      question: 'What is the object in the picture?',
      questionHi: 'चित्र में दी गई वस्तु क्या है?',
      options: ['A horseshoe magnet', 'A spring balance', 'A tuning fork', 'A pair of tongs'],
      optionsHi: ['नालाकार चुंबक', 'कमानीदार तुला', 'स्वरित्र द्विभुज', 'चिमटा'],
      answer: 0, difficulty: 1, topic: 'Science',
      figure: 'app_magnet'),
  QuizQuestion(
      question: 'What do the letters N and S on a magnet stand for?',
      questionHi: 'चुंबक पर N और S किसके लिए होते हैं?',
      options: ['The north and south poles', 'New and strong', 'The nickel and steel ends', 'North and summer'],
      optionsHi: ['उत्तरी और दक्षिणी ध्रुव', 'नया और मज़बूत', 'निकल और इस्पात के सिरे', 'उत्तर और ग्रीष्म'],
      answer: 0, difficulty: 2, topic: 'Science',
      figure: 'app_magnet'),
  QuizQuestion(
      question: 'White light passing through a prism splits into colours. What is this called?',
      questionHi: 'श्वेत प्रकाश प्रिज़्म से निकलकर रंगों में बँट जाता है। इसे क्या कहते हैं?',
      options: ['Dispersion', 'Reflection', 'Refraction', 'Diffraction'],
      optionsHi: ['वर्ण-विक्षेपण', 'परावर्तन', 'अपवर्तन', 'विवर्तन'],
      answer: 0, difficulty: 2, topic: 'Science',
      figure: 'app_prism'),
  QuizQuestion(
      question: 'What is the simple machine in the picture?',
      questionHi: 'चित्र में दी गई सरल मशीन क्या है?',
      options: ['A pulley', 'A lever', 'An inclined plane', 'A screw'],
      optionsHi: ['घिरनी', 'उत्तोलक', 'आनत तल', 'पेच'],
      answer: 0, difficulty: 2, topic: 'Science',
      figure: 'app_pulley'),
  QuizQuestion(
      question: 'What makes the bulb glow in this circuit?',
      questionHi: 'इस परिपथ में बल्ब किस कारण जलता है?',
      options: ['Electric current', 'Sound', 'Heat from the wire', 'Magnetism'],
      optionsHi: ['विद्युत धारा', 'ध्वनि', 'तार की गर्मी', 'चुंबकत्व'],
      answer: 0, difficulty: 1, topic: 'Science',
      figure: 'app_circuit'),
];
