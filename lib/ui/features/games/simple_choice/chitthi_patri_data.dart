/// चिट्ठी-पत्री: the post office, when it was how you reached anybody.
///
/// ये कितने का था? asks what these things cost. This asks how they worked:
/// which service you used for what, why a telegram was charged by the word
/// and a parcel by weight, what a trunk call was and why it took the
/// afternoon, what the house thought when the telegraph man -- a different
/// man from the postman -- came to the door.
///
/// The facts are from the Indian Telegraph Rules 1951 and the Department of
/// Posts' notified rates. Some are stranger than anything invented: a
/// telegram to a village with no telegraph office travelled its last leg by
/// post at no extra charge, and a reply-paid form could pay for one
/// telegram but never be split across two.
///
/// A handful of price questions are here too, kept to the ones a household
/// actually knew by heart. The rest of the prices live in ये कितने का था?.
///
/// Options are written to the same length as their answer. The right answer
/// being the longest of the four is a tell that wins a game without reading
/// it, and this bank was rewritten once because it had exactly that.
library;

import 'choice_question.dart';

const List<ChoiceQuestion> chitthiPatriQuestions = [
  ChoiceQuestion(
      prompt: 'तार का ख़र्च किस हिसाब से लगता था?',
      note: 'तार',
      options: ['समय के हिसाब से', 'हर शब्द के हिसाब से', 'वज़न के हिसाब से', 'दूरी के हिसाब से'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'ट्रंक कॉल कितने मिनट की होती थी?',
      note: 'टेलीफ़ोन',
      options: ['पाँच मिनट', 'एक मिनट', 'तीन मिनट', 'दस मिनट'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'ट्रंक कॉल से भी जल्दी बात करानी हो तो?',
      note: 'टेलीफ़ोन',
      options: ['वी.पी.पी.', 'रजिस्ट्री', 'बुक पोस्ट', 'लाइटनिंग कॉल'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'ट्रंक कॉल कैसे लगती थी?',
      note: 'टेलीफ़ोन',
      options: ['डाकख़ाने में पर्ची देकर', 'पोस्टमैन से कहकर', 'ऑपरेटर से बुक कराकर', 'सीधे नंबर घुमाकर'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'गाँव से शहर पैसे भेजने हों तो?',
      note: 'डाकख़ाना',
      options: ['रजिस्ट्री', 'तार', 'बुक पोस्ट', 'मनीऑर्डर'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'चिट्ठी पहुँची या नहीं, पक्का करना हो तो?',
      note: 'डाकख़ाना',
      options: ['रजिस्ट्री', 'पोस्टकार्ड', 'लिफ़ाफ़ा', 'अंतर्देशीय पत्र'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'सबसे ज़रूरी और जल्दी की ख़बर किससे?',
      note: 'तार',
      options: ['तार', 'पोस्टकार्ड', 'अंतर्देशीय पत्र', 'पार्सल'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'हिंदी में तार भेजना कब से शुरू हुआ?',
      note: 'तार',
      options: ['1936', '1949', '1963', '1972'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'डाक और तार विभाग अलग-अलग कब हुए?',
      note: 'डाकख़ाना',
      options: ['1968', '1985', '1991', '1947'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'मनीऑर्डर की सेवा कब से चली आ रही थी?',
      note: 'डाकख़ाना',
      options: ['1947 से', '1880 से', '1850 से', '1935 से'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'तार का जवाब भी पहले से चुका देना हो तो?',
      note: 'तार',
      options: ['रजिस्ट्री', 'लाइटनिंग कॉल', 'बुक पोस्ट', 'रिप्लाई-पेड तार'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'जहाँ तारघर न हो, वहाँ तार कैसे पहुँचता था?',
      note: 'तार',
      options: ['पड़ोस के गाँव तक ही', 'डाक से, बिना ख़र्च के', 'दुगने दाम पर', 'तार वापस हो जाता था'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'इनमें सबसे सस्ता कौन सा था?',
      note: 'डाकख़ाना',
      options: ['पोस्टकार्ड', 'रजिस्ट्री', 'पार्सल', 'अंतर्देशीय पत्र'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'अंतर्देशीय पत्र की ख़ास बात?',
      note: 'डाकख़ाना',
      options: ['काग़ज़ ही लिफ़ाफ़ा था', 'शहर के भीतर ही चलता', 'उसमें पैसे भी जाते', 'उसी दिन पहुँचता था'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'इनलैंड तार का मतलब?',
      note: 'तार',
      options: ['रेलवे के काम का तार', 'सरकारी दफ़्तर का तार', 'रात को भेजा हुआ तार', 'भारत के भीतर का तार'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'तारघर में तार किस क्रम से जाते थे?',
      note: 'तार',
      options: ['जिस क्रम में मिले', 'जिसका दाम ज़्यादा हो', 'जो छोटा हो, वह पहले', 'जो सबसे दूर जाए'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'पार्सल का दाम किस हिसाब से?',
      note: 'डाकख़ाना',
      options: ['समय के हिसाब से', 'वज़न के हिसाब से', 'दूरी के हिसाब से', 'हर शब्द के हिसाब से'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'दिल्ली में ट्रंक कॉल के लिए लोग कहाँ जाते थे?',
      note: 'टेलीफ़ोन',
      options: ['जनपथ, ईस्टर्न कोर्ट', 'लाल क़िले के पीछे', 'कनॉट प्लेस', 'इंडिया गेट'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'तार आने पर घर में पहला ख़याल?',
      note: 'तार',
      options: ['कोई मेहमान आ रहा है', 'बिजली का बिल आया', 'अख़बार की रसीद', 'कोई बुरी ख़बर'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'तार देने कौन आता था?',
      note: 'तार',
      options: ['रेलवे का आदमी', 'तार वाला, अलग से', 'थाने का सिपाही', 'रोज़ वाला पोस्टमैन'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'तार की रसीद पर क्या लिखा होता था?',
      note: 'तार',
      options: ['शब्दों की गिनती', 'तार का नंबर और दाम', 'भेजने वाले का पता', 'तार बाबू का नाम'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'चिट्ठी के साथ दाम वसूलना हो तो?',
      note: 'डाकख़ाना',
      options: ['बुक पोस्ट', 'मनीऑर्डर', 'अंतर्देशीय पत्र', 'वी.पी.पी.'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'किताब या अख़बार सस्ते में भेजने के लिए?',
      note: 'डाकख़ाना',
      options: ['तार', 'वी.पी.पी.', 'बुक पोस्ट', 'रजिस्ट्री'],
      answer: 2),
  ChoiceQuestion(
      prompt: '1947 में पोस्टकार्ड कितने का था?',
      note: 'दाम',
      options: ['पौन आना', 'दो आने', 'आधा आना', 'चार आने'],
      answer: 2),
  ChoiceQuestion(
      prompt: '1957 में पोस्टकार्ड कितने का हुआ?',
      note: 'दाम',
      options: ['25 नए पैसे', '5 नए पैसे', '13 नए पैसे', '3 नए पैसे'],
      answer: 1),
  ChoiceQuestion(
      prompt: '1968 में पोस्टकार्ड कितने का था?',
      note: 'दाम',
      options: ['25 पैसे', '20 पैसे', '15 पैसे', '10 पैसे'],
      answer: 3),
  ChoiceQuestion(
      prompt: '1957 में रजिस्ट्री कितने की थी?',
      note: 'दाम',
      options: ['95 पैसे', '10 नए पैसे', '50 नए पैसे', 'एक रुपया'],
      answer: 2),
  ChoiceQuestion(
      prompt: '1947 में मनीऑर्डर की फ़ीस?',
      note: 'दाम',
      options: ['एक आना', 'तीन आने', 'आठ आने', 'आधा आना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '1957 में लेटर कार्ड कितने का था?',
      note: 'दाम',
      options: ['5 नए पैसे', '3 नए पैसे', '25 नए पैसे', '10 नए पैसे'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'लोकल पोस्टकार्ड 1957 में कितने का था?',
      note: 'दाम',
      options: ['3 नए पैसे', '6 नए पैसे', '10 नए पैसे', '5 नए पैसे'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'तार के दाम में "XP" का क्या मतलब था?',
      note: 'तार',
      options: ['सरकारी काम का है', 'जवाब चुकाया हुआ है', 'अलग ख़र्च चुकाया है', 'अंग्रेज़ी में लिखा है'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'एक रिप्लाई फ़ॉर्म से कितने तार भेजे जा सकते थे?',
      note: 'तार',
      options: ['सिर्फ़ एक', 'जितने चाहें', 'तीन', 'दो'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'चिट्ठी पर पता किस तरफ़ लिखा जाता था?',
      note: 'डाकख़ाना',
      options: ['सबसे नीचे', 'बीच में', 'दाईं तरफ़', 'बाईं तरफ़'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'डाकख़ाना',
      figure: 'obj_letterbox',
      options: ['तराज़ू', 'संदूक', 'डाकपेटी', 'अंगीठी'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'चिट्ठी किससे लिखी जाती थी?',
      note: 'लिखाई',
      figure: 'obj_fountain_pen',
      options: ['बाट', 'फ़ाउंटेन पेन', 'बेलन', 'चिमटा'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'स्याही किसमें रखी जाती थी?',
      note: 'लिखाई',
      figure: 'obj_davat',
      options: ['घड़ा', 'तराज़ू', 'दवात', 'लोटा'],
      answer: 2),
];
