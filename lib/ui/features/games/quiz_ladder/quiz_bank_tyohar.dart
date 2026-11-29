/// Questions about the festivals, the garden and the money box.
///
/// The fourth batch of drawings for the quiz, written in the source that
/// produced them so a question and its figure cannot drift apart, and
/// bilingual from birth like the three before it.
///
/// Spread across Culture, Science, General and Geography from the start.
/// The first draft of the previous batch put twenty of twenty-nine questions
/// into General, and the round builder admits at most two per topic in a
/// block of five -- a heap in one topic is a heap that is rarely drawn.
library;

import 'quiz_question.dart';

const List<QuizQuestion> tyoharQuestions = [
  QuizQuestion(
      question: 'What is this?',
      questionHi: 'यह क्या है?',
      options: ['Rakhi', 'Garland', 'Bangle', 'Sacred thread'],
      optionsHi: ['राखी', 'माला', 'चूड़ी', 'जनेऊ'],
      answer: 0, difficulty: 1, topic: 'Culture',
      figure: 'fs_rakhi'),
  QuizQuestion(
      question: 'On which festival is a rakhi tied?',
      questionHi: 'राखी किस त्योहार पर बाँधी जाती है?',
      options: ['Raksha Bandhan', 'Diwali', 'Holi', 'Janmashtami'],
      optionsHi: ['रक्षाबंधन', 'दीवाली', 'होली', 'जन्माष्टमी'],
      answer: 0, difficulty: 1, topic: 'Culture',
      figure: 'fs_rakhi'),
  QuizQuestion(
      question: 'What is this?',
      questionHi: 'यह क्या है?',
      options: ['Pichkari', 'Bicycle pump', 'Syringe', 'Torch'],
      optionsHi: ['पिचकारी', 'पंप', 'सुई', 'टॉर्च'],
      answer: 0, difficulty: 1, topic: 'Culture',
      figure: 'fs_pichkari'),
  QuizQuestion(
      question: 'On which festival is a pichkari used?',
      questionHi: 'पिचकारी किस त्योहार पर चलती है?',
      options: ['Holi', 'Diwali', 'Dussehra', 'Eid'],
      optionsHi: ['होली', 'दीवाली', 'दशहरा', 'ईद'],
      answer: 0, difficulty: 1, topic: 'Culture',
      figure: 'fs_pichkari'),
  QuizQuestion(
      question: 'What is this?',
      questionHi: 'यह क्या है?',
      options: ['Toran', 'Garland', 'Curtain', 'Flag'],
      optionsHi: ['तोरण', 'माला', 'परदा', 'झंडा'],
      answer: 0, difficulty: 2, topic: 'Culture',
      figure: 'fs_toran'),
  QuizQuestion(
      question: 'A toran is hung where?',
      questionHi: 'तोरण कहाँ लगाया जाता है?',
      options: ['Over the doorway', 'On the roof', 'Around the neck', 'On the floor'],
      optionsHi: ['दरवाज़े पर', 'छत पर', 'गले में', 'ज़मीन पर'],
      answer: 0, difficulty: 2, topic: 'Culture',
      figure: 'fs_toran'),
  QuizQuestion(
      question: 'What is this?',
      questionHi: 'यह क्या है?',
      options: ['Kalash', 'Lota', 'Matka', 'Gullak'],
      optionsHi: ['कलश', 'लोटा', 'मटका', 'गुल्लक'],
      answer: 0, difficulty: 2, topic: 'Culture',
      figure: 'fs_kalash'),
  QuizQuestion(
      question: 'What is placed on top of a kalash?',
      questionHi: 'कलश के ऊपर क्या रखा जाता है?',
      options: ['A coconut', 'A lamp', 'A coin', 'A flower'],
      optionsHi: ['नारियल', 'दीपक', 'सिक्का', 'फूल'],
      answer: 0, difficulty: 2, topic: 'Culture',
      figure: 'fs_kalash'),
  QuizQuestion(
      question: 'What is this?',
      questionHi: 'यह क्या है?',
      options: ['Firecracker', 'Candle', 'Incense stick', 'Lamp'],
      optionsHi: ['पटाखा', 'मोमबत्ती', 'अगरबत्ती', 'दीपक'],
      answer: 0, difficulty: 1, topic: 'Culture',
      figure: 'fs_pataka'),
  QuizQuestion(
      question: 'Which bird is this?',
      questionHi: 'यह कौन सा पक्षी है?',
      options: ['Crow', 'Myna', 'Sparrow', 'Koel'],
      optionsHi: ['कौआ', 'मैना', 'गौरैया', 'कोयल'],
      answer: 0, difficulty: 1, topic: 'Science',
      figure: 'an_kauwa'),
  QuizQuestion(
      question: 'Which animal is this?',
      questionHi: 'यह कौन सा जानवर है?',
      options: ['Rabbit', 'Squirrel', 'Rat', 'Cat'],
      optionsHi: ['खरगोश', 'गिलहरी', 'चूहा', 'बिल्ली'],
      answer: 0, difficulty: 1, topic: 'Science',
      figure: 'an_khargosh'),
  QuizQuestion(
      question: 'Which animal is this?',
      questionHi: 'यह कौन सा जानवर है?',
      options: ['Cat', 'Dog', 'Rabbit', 'Mongoose'],
      optionsHi: ['बिल्ली', 'कुत्ता', 'खरगोश', 'नेवला'],
      answer: 0, difficulty: 1, topic: 'Science',
      figure: 'an_billi'),
  QuizQuestion(
      question: 'What is this?',
      questionHi: 'यह क्या है?',
      options: ['Butterfly', 'Dragonfly', 'Moth', 'Bee'],
      optionsHi: ['तितली', 'ड्रैगनफ़्लाई', 'पतंगा', 'मधुमक्खी'],
      answer: 0, difficulty: 1, topic: 'Science',
      figure: 'an_titli'),
  QuizQuestion(
      question: 'What does a butterfly come from?',
      questionHi: 'तितली किससे बनती है?',
      options: ['A caterpillar', 'An egg laid in water', 'A seed', 'A cocoon of a spider'],
      optionsHi: ['इल्ली से', 'पानी में दिए अंडे से', 'बीज से', 'मकड़ी के जाले से'],
      answer: 0, difficulty: 2, topic: 'Science',
      figure: 'an_titli'),
  QuizQuestion(
      question: 'What is this?',
      questionHi: 'यह क्या है?',
      options: ['Money box', 'Water pot', 'Lamp', 'Drum'],
      optionsHi: ['गुल्लक', 'घड़ा', 'दीपक', 'ढोल'],
      answer: 0, difficulty: 1, topic: 'General',
      figure: 'mn_gullak'),
  QuizQuestion(
      question: 'What is this?',
      questionHi: 'यह क्या है?',
      options: ['Banknote', 'Letter', 'Ticket', 'Postcard'],
      optionsHi: ['नोट', 'चिट्ठी', 'टिकट', 'पोस्टकार्ड'],
      answer: 0, difficulty: 1, topic: 'General',
      figure: 'mn_note'),
  QuizQuestion(
      question: 'Which flower is this?',
      questionHi: 'यह कौन सा फूल है?',
      options: ['Rose', 'Marigold', 'Lotus', 'Sunflower'],
      optionsHi: ['गुलाब', 'गेंदा', 'कमल', 'सूरजमुखी'],
      answer: 0, difficulty: 1, topic: 'Science',
      figure: 'fl_gulab'),
  QuizQuestion(
      question: 'Which flower is this?',
      questionHi: 'यह कौन सा फूल है?',
      options: ['Marigold', 'Rose', 'Jasmine', 'Lotus'],
      optionsHi: ['गेंदा', 'गुलाब', 'चमेली', 'कमल'],
      answer: 0, difficulty: 1, topic: 'Science',
      figure: 'fl_genda'),
  QuizQuestion(
      question: 'Which flower is this?',
      questionHi: 'यह कौन सा फूल है?',
      options: ['Lotus', 'Rose', 'Marigold', 'Sunflower'],
      optionsHi: ['कमल', 'गुलाब', 'गेंदा', 'सूरजमुखी'],
      answer: 0, difficulty: 1, topic: 'Science',
      figure: 'fl_kamal'),
  QuizQuestion(
      question: 'Which is the national flower of India?',
      questionHi: 'भारत का राष्ट्रीय फूल कौन सा है?',
      options: ['The lotus', 'The rose', 'The marigold', 'The jasmine'],
      optionsHi: ['कमल', 'गुलाब', 'गेंदा', 'चमेली'],
      answer: 0, difficulty: 1, topic: 'General',
      figure: 'fl_kamal'),
  QuizQuestion(
      question: 'Which flower is this?',
      questionHi: 'यह कौन सा फूल है?',
      options: ['Sunflower', 'Marigold', 'Lotus', 'Rose'],
      optionsHi: ['सूरजमुखी', 'गेंदा', 'कमल', 'गुलाब'],
      answer: 0, difficulty: 1, topic: 'Science',
      figure: 'fl_surajmukhi'),
  QuizQuestion(
      question: 'What is taken from sunflower seed?',
      questionHi: 'सूरजमुखी के बीज से क्या निकलता है?',
      options: ['Oil', 'Sugar', 'Flour', 'Gum'],
      optionsHi: ['तेल', 'चीनी', 'आटा', 'गोंद'],
      answer: 0, difficulty: 2, topic: 'Geography',
      figure: 'fl_surajmukhi'),
  QuizQuestion(
      question: 'Which tree is this?',
      questionHi: 'यह कौन सा पेड़ है?',
      options: ['Coconut palm', 'Banyan', 'Neem', 'Peepal'],
      optionsHi: ['नारियल का पेड़', 'बरगद', 'नीम', 'पीपल'],
      answer: 0, difficulty: 1, topic: 'Science',
      figure: 'tr_nariyal'),
  QuizQuestion(
      question: 'Which tree is this?',
      questionHi: 'यह कौन सा पेड़ है?',
      options: ['Banyan', 'Coconut palm', 'Mango tree', 'Palm'],
      optionsHi: ['बरगद', 'नारियल का पेड़', 'आम का पेड़', 'ताड़'],
      answer: 0, difficulty: 2, topic: 'Science',
      figure: 'tr_bargad'),
  QuizQuestion(
      question: 'What hangs down from the branches of a banyan?',
      questionHi: 'बरगद की शाखाओं से नीचे क्या लटकता है?',
      options: ['Aerial roots', 'Creepers', 'Fruit on long stalks', 'Nothing at all'],
      optionsHi: ['जटाएँ', 'बेलें', 'लंबे डंठलों पर फल', 'कुछ नहीं'],
      answer: 0, difficulty: 2, topic: 'Science',
      figure: 'tr_bargad'),
  QuizQuestion(
      question: 'Which is the national tree of India?',
      questionHi: 'भारत का राष्ट्रीय वृक्ष कौन सा है?',
      options: ['The banyan', 'The neem', 'The peepal', 'The mango'],
      optionsHi: ['बरगद', 'नीम', 'पीपल', 'आम'],
      answer: 0, difficulty: 2, topic: 'General',
      figure: 'tr_bargad'),
  QuizQuestion(
      question: 'Which plant is this?',
      questionHi: 'यह कौन सा पौधा है?',
      options: ['Tulsi', 'Aloe', 'Mint', 'Coriander'],
      optionsHi: ['तुलसी', 'घृतकुमारी', 'पुदीना', 'धनिया'],
      answer: 0, difficulty: 2, topic: 'Science',
      figure: 'tr_tulsi'),
];
