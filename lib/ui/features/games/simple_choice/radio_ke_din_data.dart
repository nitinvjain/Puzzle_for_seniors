/// रेडियो के दिन: when the whole street listened to one box.
///
/// Not about the songs -- गीत पूरा कीजिए and किसने गाया? already ask those.
/// This is about the listening. Radio Ceylon and the Wednesday countdown;
/// Binaca, which was a toothpaste, and the Swiss company that paid for it;
/// Ameen Sayani on twenty-five rupees a week, writing the script, choosing
/// the songs and answering the post himself; the hundred-rupee prize; the
/// forty or fifty letters they expected and the sacks that came instead;
/// and All India Radio giving in after five years and starting Vividh
/// Bharati in October 1957.
///
/// Dates and figures are from published accounts rather than memory,
/// because a man who listened every Wednesday will know if they are wrong.
/// Where sources disagree the question is not asked.
///
/// No lyric, no jingle, no recording: those belong to whoever made them.
/// This asks only what a listener would have known.
library;

import 'choice_question.dart';

const List<ChoiceQuestion> radioKeDinQuestions = [
  ChoiceQuestion(
      prompt: 'विविध भारती कब शुरू हुई?',
      note: 'रेडियो',
      options: ['1 अप्रैल 1930', '8 जून 1936', '3 अक्टूबर 1957', '15 अगस्त 1947'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'बिनाका गीतमाला किस रेडियो से आती थी?',
      note: 'रेडियो',
      options: ['विविध भारती', 'रेडियो सीलोन', 'बीबीसी लंदन', 'आकाशवाणी दिल्ली'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'बिनाका गीतमाला किस दिन आती थी?',
      note: 'रेडियो',
      options: ['सोमवार', 'बुधवार', 'रविवार', 'शनिवार'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'बिनाका गीतमाला किस वक़्त आती थी?',
      note: 'रेडियो',
      options: ['रात दस से ग्यारह', 'शाम छह से सात', 'रात आठ से नौ', 'सुबह सात से आठ'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'बिनाका गीतमाला कौन पेश करते थे?',
      note: 'रेडियो',
      options: ['मेलविल डी मेलो', 'हरीश भिमानी', 'देवकीनंदन पांडे', 'अमीन सयानी'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'बिनाका किस चीज़ का नाम था?',
      note: 'रेडियो',
      options: ['एक टूथपेस्ट', 'एक रेडियो सेट', 'एक अख़बार', 'एक साबुन'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'बिनाका गीतमाला पहली बार कब आई?',
      note: 'रेडियो',
      options: ['1962', '1952', '1969', '1957'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'रेडियो सीलोन पर गीतमाला कब तक चली?',
      note: 'रेडियो',
      options: ['2001 तक', '1994 तक', '1988 तक', '1971 तक'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'सीलोन के बाद गीतमाला कहाँ चली गई?',
      note: 'रेडियो',
      options: ['आकाशवाणी लखनऊ', 'रेडियो नेपाल', 'विविध भारती', 'दूरदर्शन'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'बाद में बिनाका का नाम बदलकर क्या हुआ?',
      note: 'रेडियो',
      options: ['सिबाका', 'विविध', 'नया गीत', 'सीलोन'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'रेडियो सीलोन भारत भर में क्यों सुनाई देता था?',
      note: 'रेडियो',
      options: ['हर शहर में स्टेशन थे', 'भारत सरकार का था', 'आवाज़ धीमी पर साफ़', 'ताक़तवर ट्रांसमीटर थे'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'आकाशवाणी (ऑल इंडिया रेडियो) कब बनी?',
      note: 'रेडियो',
      options: ['1961', '1936', '1947', '1930'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'अमीन सयानी को गीतमाला के कितने मिलते थे?',
      note: 'रेडियो',
      options: ['पाँच रुपए हफ़्ते', 'सौ रुपए हफ़्ते', 'पच्चीस रुपए हफ़्ते', 'कुछ भी नहीं'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'गीतमाला में सुनने वालों का इनाम कितने का था?',
      note: 'रेडियो',
      options: ['पाँच सौ रुपए', 'पचास रुपए', 'सौ रुपए', 'दस रुपए'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'सुनने वाले गीतमाला को चिट्ठी किस पर भेजते थे?',
      note: 'रेडियो',
      options: ['पोस्टकार्ड', 'मनीऑर्डर', 'रजिस्ट्री', 'ट्रंक कॉल'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'गीतमाला की पायदान में सबसे ऊपर क्या?',
      note: 'रेडियो',
      options: ['सबसे मशहूर गीत', 'सबसे पुराना गीत', 'सबसे नया गीत', 'सबसे लंबा गीत'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'सालाना पायदान में सबसे ज़्यादा बार कौन?',
      note: 'रेडियो',
      options: ['किशोर कुमार', 'तलत महमूद', 'मुकेश', 'मोहम्मद रफ़ी'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'विविध भारती क्यों शुरू की गई?',
      note: 'रेडियो',
      options: ['सीलोन के मुक़ाबले', 'अंग्रेज़ी सिखाने', 'फ़िल्मों के प्रचार को', 'सरकारी ख़बरें बढ़ाने'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'विविध भारती पर विज्ञापन कब से?',
      note: 'रेडियो',
      options: ['1967 से', '1947 से', '1985 से', '1957 से ही'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'इनमें विविध भारती का कार्यक्रम कौन सा?',
      note: 'रेडियो',
      options: ['हम लोग', 'बिनाका गीतमाला', 'रंगोली', 'भूले-बिसरे गीत'],
      answer: 3),
  ChoiceQuestion(
      prompt: '"संगीत सरिता" क्या था?',
      note: 'रेडियो',
      options: ['एक मशहूर गायिका', 'रेडियो का कार्यक्रम', 'रेडियो बनाने वाली', 'उस ज़माने का अख़बार'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'रेडियो रखने के लिए पहले क्या ज़रूरी था?',
      note: 'रेडियो',
      options: ['डाकख़ाने में नाम', 'कुछ भी नहीं', 'बिजली का कनेक्शन', 'लाइसेंस'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'अमीन सयानी का मशहूर संबोधन?',
      note: 'रेडियो',
      options: ['सुनिए मेरे दोस्तो', 'प्यारे बच्चो सुनो', 'बहनो और भाइयो', 'आदाब अर्ज़ है जी'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'इंडियन स्टेट ब्रॉडकास्टिंग सर्विस कब शुरू हुई?',
      note: 'रेडियो',
      options: ['1947', '1930', '1920', '1936'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'अमीन सयानी ने कुल कितने कार्यक्रम किए?',
      note: 'रेडियो',
      options: ['पाँच हज़ार के आसपास', 'एक लाख से ऊपर', 'दस हज़ार के आसपास', 'पचास हज़ार से ऊपर'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'गीतमाला के शुरू में कितनी चिट्ठियाँ आने की उम्मीद थी?',
      note: 'रेडियो',
      options: ['दस-बीस', 'चालीस-पचास', 'पचास हज़ार', 'चार-पाँच हज़ार'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'गीतमाला में हर हफ़्ते कितने गीत बजते थे?',
      note: 'रेडियो',
      options: ['सात', 'तीन', 'दस', 'पाँच'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'सिबाका वाली गीतमाला कब तक चली?',
      note: 'रेडियो',
      options: ['2001 तक', '1994 तक', '1988 तक', '1971 तक'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'अमीन सयानी का जन्म कहाँ हुआ?',
      note: 'रेडियो',
      options: ['मद्रास', 'लाहौर', 'दिल्ली', 'बंबई'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'विविध भारती का मतलब क्या है?',
      note: 'रेडियो',
      options: ['तरह-तरह की आवाज़ें', 'रात की आवाज़ें', 'गाँव-गाँव की आवाज़', 'भारत की अकेली आवाज़'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रेडियो',
      figure: 'obj_radio',
      options: ['ग्रामोफ़ोन', 'संदूक', 'रेडियो', 'टाइपराइटर'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'गीतमाला से पहले गाने किस पर सुने जाते थे?',
      note: 'गाना',
      figure: 'obj_gramophone',
      options: ['ग्रामोफ़ोन', 'टाइपराइटर', 'चरखा', 'तराज़ू'],
      answer: 0),
];
