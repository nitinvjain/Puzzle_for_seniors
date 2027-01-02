/// रेडियो और दूरदर्शन: the two boxes the whole street gathered round.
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
/// The second half is Doordarshan, and it reaches a different person. A
/// man of eighty-four heard Radio Ceylon in his own youth; the Sunday
/// mornings of रामायण were his forties, watched with his children. Both are
/// his, at different distances.
///
/// No lyric, no jingle, no dialogue, no recording, no logo: those belong to
/// whoever made them. Titles are not copyrightable and dates are public
/// record, so this asks only what someone in the room would have known --
/// when colour arrived, which day the street went quiet, who played the
/// detective.
///
/// Where sources disagree the question is not asked. Shaktimaan's first
/// year is given as 1997 by some and 1998 by others, so it appears here
/// only as a wrong answer, which needs no date to be wrong.
library;

import 'choice_question.dart';

const List<ChoiceQuestion> radioKeDinQuestions = [
  ChoiceQuestion(
      prompt: 'विविध भारती कब शुरू हुई?',
      note: 'रेडियो',
      options: ['8 जून 1936', '3 अक्टूबर 1957', '15 अगस्त 1947', '1 अप्रैल 1930'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'बिनाका गीतमाला किस रेडियो से आती थी?',
      note: 'रेडियो',
      options: ['विविध भारती', 'रेडियो सीलोन', 'बीबीसी लंदन', 'आकाशवाणी दिल्ली'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'बिनाका गीतमाला किस दिन आती थी?',
      note: 'रेडियो',
      options: ['शनिवार', 'सोमवार', 'रविवार', 'बुधवार'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'बिनाका गीतमाला किस वक़्त आती थी?',
      note: 'रेडियो',
      options: ['रात आठ से नौ', 'शाम छह से सात', 'रात दस से ग्यारह', 'सुबह सात से आठ'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'बिनाका गीतमाला कौन पेश करते थे?',
      note: 'रेडियो',
      options: ['हरीश भिमानी', 'मेलविल डी मेलो', 'अमीन सयानी', 'देवकीनंदन पांडे'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'बिनाका किस चीज़ का नाम था?',
      note: 'रेडियो',
      options: ['एक साबुन', 'एक अख़बार', 'एक टूथपेस्ट', 'एक रेडियो सेट'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'बिनाका गीतमाला पहली बार कब आई?',
      note: 'रेडियो',
      options: ['1962', '1952', '1957', '1969'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'रेडियो सीलोन पर गीतमाला कब तक चली?',
      note: 'रेडियो',
      options: ['1994 तक', '1988 तक', '1971 तक', '2001 तक'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'सीलोन के बाद गीतमाला कहाँ चली गई?',
      note: 'रेडियो',
      options: ['रेडियो नेपाल', 'आकाशवाणी लखनऊ', 'दूरदर्शन', 'विविध भारती'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'बाद में बिनाका का नाम बदलकर क्या हुआ?',
      note: 'रेडियो',
      options: ['सिबाका', 'विविध', 'नया गीत', 'सीलोन'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'रेडियो सीलोन भारत भर में क्यों सुनाई देता था?',
      note: 'रेडियो',
      options: ['हर शहर में स्टेशन थे', 'ताक़तवर ट्रांसमीटर थे', 'आवाज़ धीमी पर साफ़', 'भारत सरकार का था'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'आकाशवाणी (ऑल इंडिया रेडियो) कब बनी?',
      note: 'रेडियो',
      options: ['1947', '1930', '1961', '1936'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'अमीन सयानी को गीतमाला के कितने मिलते थे?',
      note: 'रेडियो',
      options: ['पच्चीस रुपए हफ़्ते', 'सौ रुपए हफ़्ते', 'पाँच रुपए हफ़्ते', 'कुछ भी नहीं'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'गीतमाला में सुनने वालों का इनाम कितने का था?',
      note: 'रेडियो',
      options: ['पाँच सौ रुपए', 'दस रुपए', 'पचास रुपए', 'सौ रुपए'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'सुनने वाले गीतमाला को चिट्ठी किस पर भेजते थे?',
      note: 'रेडियो',
      options: ['ट्रंक कॉल', 'पोस्टकार्ड', 'मनीऑर्डर', 'रजिस्ट्री'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'गीतमाला की पायदान में सबसे ऊपर क्या?',
      note: 'रेडियो',
      options: ['सबसे नया गीत', 'सबसे मशहूर गीत', 'सबसे लंबा गीत', 'सबसे पुराना गीत'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'सालाना पायदान में सबसे ज़्यादा बार कौन?',
      note: 'रेडियो',
      options: ['मुकेश', 'किशोर कुमार', 'तलत महमूद', 'मोहम्मद रफ़ी'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'विविध भारती क्यों शुरू की गई?',
      note: 'रेडियो',
      options: ['अंग्रेज़ी सिखाने', 'सीलोन के मुक़ाबले', 'सरकारी ख़बरें बढ़ाने', 'फ़िल्मों के प्रचार को'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'विविध भारती पर विज्ञापन कब से?',
      note: 'रेडियो',
      options: ['1985 से', '1967 से', '1947 से', '1957 से ही'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'इनमें विविध भारती का कार्यक्रम कौन सा?',
      note: 'रेडियो',
      options: ['बिनाका गीतमाला', 'हम लोग', 'भूले-बिसरे गीत', 'रंगोली'],
      answer: 2),
  ChoiceQuestion(
      prompt: '"संगीत सरिता" क्या था?',
      note: 'रेडियो',
      options: ['रेडियो बनाने वाली', 'एक मशहूर गायिका', 'उस ज़माने का अख़बार', 'रेडियो का कार्यक्रम'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'रेडियो रखने के लिए पहले क्या ज़रूरी था?',
      note: 'रेडियो',
      options: ['बिजली का कनेक्शन', 'कुछ भी नहीं', 'लाइसेंस', 'डाकख़ाने में नाम'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'अमीन सयानी का मशहूर संबोधन?',
      note: 'रेडियो',
      options: ['सुनिए मेरे दोस्तो', 'प्यारे बच्चो सुनो', 'आदाब अर्ज़ है जी', 'बहनो और भाइयो'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'इंडियन स्टेट ब्रॉडकास्टिंग सर्विस कब शुरू हुई?',
      note: 'रेडियो',
      options: ['1947', '1936', '1930', '1920'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'अमीन सयानी ने कुल कितने कार्यक्रम किए?',
      note: 'रेडियो',
      options: ['दस हज़ार के आसपास', 'पचास हज़ार से ऊपर', 'पाँच हज़ार के आसपास', 'एक लाख से ऊपर'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'गीतमाला के शुरू में कितनी चिट्ठियाँ आने की उम्मीद थी?',
      note: 'रेडियो',
      options: ['चालीस-पचास', 'दस-बीस', 'चार-पाँच हज़ार', 'पचास हज़ार'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'गीतमाला में हर हफ़्ते कितने गीत बजते थे?',
      note: 'रेडियो',
      options: ['दस', 'तीन', 'सात', 'पाँच'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'सिबाका वाली गीतमाला कब तक चली?',
      note: 'रेडियो',
      options: ['1988 तक', '2001 तक', '1994 तक', '1971 तक'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'अमीन सयानी का जन्म कहाँ हुआ?',
      note: 'रेडियो',
      options: ['दिल्ली', 'लाहौर', 'मद्रास', 'बंबई'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'विविध भारती का मतलब क्या है?',
      note: 'रेडियो',
      options: ['तरह-तरह की आवाज़ें', 'भारत की अकेली आवाज़', 'रात की आवाज़ें', 'गाँव-गाँव की आवाज़'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रेडियो',
      figure: 'obj_radio',
      options: ['ग्रामोफ़ोन', 'टाइपराइटर', 'संदूक', 'रेडियो'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'गीतमाला से पहले गाने किस पर सुने जाते थे?',
      note: 'गाना',
      figure: 'obj_gramophone',
      options: ['ग्रामोफ़ोन', 'तराज़ू', 'चरखा', 'टाइपराइटर'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'दूरदर्शन कब शुरू हुआ?',
      note: 'दूरदर्शन',
      options: ['15 सितंबर 1959', '26 जनवरी 1950', '15 अगस्त 1947', '15 अगस्त 1982'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'दूरदर्शन का पहला प्रसारण किसने किया?',
      note: 'दूरदर्शन',
      options: ['लाल बहादुर शास्त्री', 'पंडित नेहरू', 'डॉ. राधाकृष्णन', 'राष्ट्रपति राजेंद्र प्रसाद'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'शुरू में दूरदर्शन किसका हिस्सा था?',
      note: 'दूरदर्शन',
      options: ['आकाशवाणी', 'डाक विभाग', 'रेडियो सीलोन', 'रेलवे'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'रोज़ का नियमित प्रसारण कब से?',
      note: 'दूरदर्शन',
      options: ['1959', '1976', '1965', '1982'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'शुरुआती समाचार बुलेटिन कितने मिनट का?',
      note: 'दूरदर्शन',
      options: ['पाँच मिनट', 'दस मिनट', 'दो मिनट', 'पंद्रह मिनट'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'दूरदर्शन की पहली समाचार वाचिका?',
      note: 'दूरदर्शन',
      options: ['प्रतिमा पुरी', 'सलमा सुल्तान', 'नीति रविंद्रन', 'गीतांजलि अय्यर'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'सलमा सुल्तान दूरदर्शन में कब आईं?',
      note: 'दूरदर्शन',
      options: ['1967', '1975', '1982', '1984'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'दूरदर्शन आकाशवाणी से अलग कब हुआ?',
      note: 'दूरदर्शन',
      options: ['1976 में', '1984 में', '1982 में', '1965 में'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'रंगीन प्रसारण कब शुरू हुआ?',
      note: 'दूरदर्शन',
      options: ['1 अप्रैल 1976', '15 सितंबर 1959', '15 अगस्त 1982', '26 जनवरी 1967'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'रंगीन टीवी किस आयोजन के लिए आया?',
      note: 'दूरदर्शन',
      options: ['गणतंत्र दिवस', 'ओलंपिक खेल', 'एशियाई खेल', 'राष्ट्रमंडल खेल'],
      answer: 2),
  ChoiceQuestion(
      prompt: '1982 के एशियाई खेल कहाँ हुए?',
      note: 'दूरदर्शन',
      options: ['दिल्ली', 'मद्रास', 'बंबई', 'बंगलौर'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'सबसे लंबे समय चलने वाला कार्यक्रम?',
      note: 'दूरदर्शन',
      options: ['समाचार', 'कृषि दर्शन', 'चित्रहार', 'हम लोग'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'कृषि दर्शन कब शुरू हुआ?',
      note: 'दूरदर्शन',
      options: ['1988 में', '1967 में', '1982 में', '1959 में'],
      answer: 1),
  ChoiceQuestion(
      prompt: '"हम लोग" कब शुरू हुआ?',
      note: 'दूरदर्शन',
      options: ['1990 में', '1987 में', '1982 में', '1984 में'],
      answer: 3),
  ChoiceQuestion(
      prompt: '"हम लोग" की ख़ास बात क्या थी?',
      note: 'दूरदर्शन',
      options: ['पहला रंगीन कार्यक्रम', 'पहला खेल प्रसारण', 'पहला लंबा धारावाहिक', 'पहला बच्चों का शो'],
      answer: 2),
  ChoiceQuestion(
      prompt: '"बुनियाद" कब आया?',
      note: 'दूरदर्शन',
      options: ['1986-87', '1982-83', '1994-95', '1990-91'],
      answer: 0),
  ChoiceQuestion(
      prompt: '"रामायण" कब आया?',
      note: 'दूरदर्शन',
      options: ['1982-83', '1987-88', '1984-85', '1990-91'],
      answer: 1),
  ChoiceQuestion(
      prompt: '"रामायण" किस दिन आता था?',
      note: 'दूरदर्शन',
      options: ['बुधवार रात', 'सोमवार रात', 'शुक्रवार शाम', 'रविवार सुबह'],
      answer: 3),
  ChoiceQuestion(
      prompt: '"मालगुडी डेज़" कब शुरू हुआ?',
      note: 'दूरदर्शन',
      options: ['1990 में', '1980 में', '1986 में', '1994 में'],
      answer: 2),
  ChoiceQuestion(
      prompt: '"मालगुडी डेज़" किसकी किताब पर?',
      note: 'दूरदर्शन',
      options: ['आर. के. नारायण', 'रवींद्रनाथ टैगोर', 'शरतचंद्र', 'मुंशी प्रेमचंद'],
      answer: 0),
  ChoiceQuestion(
      prompt: '"मालगुडी डेज़" के निर्देशक?',
      note: 'दूरदर्शन',
      options: ['शंकर नाग', 'बी. आर. चोपड़ा', 'रामानंद सागर', 'श्याम बेनेगल'],
      answer: 0),
  ChoiceQuestion(
      prompt: '"चित्रहार" में क्या आता था?',
      note: 'दूरदर्शन',
      options: ['खेल का हाल', 'ख़बरें', 'पूरी फ़िल्में', 'फ़िल्मी गानों के टुकड़े'],
      answer: 3),
  ChoiceQuestion(
      prompt: '"चित्रहार" कब शुरू हुआ?',
      note: 'दूरदर्शन',
      options: ['1993 में', '1988 में', '1982 में', '1986 में'],
      answer: 2),
  ChoiceQuestion(
      prompt: '"चित्रहार" का मतलब क्या है?',
      note: 'दूरदर्शन',
      options: ['सुरों का हार', 'फ़िल्मों का घर', 'तस्वीरों की माला', 'रंगों की माला'],
      answer: 2),
  ChoiceQuestion(
      prompt: '"रंगोली" कब शुरू हुई?',
      note: 'दूरदर्शन',
      options: ['1997 में', '1984 में', '1992 में', '1988 में'],
      answer: 3),
  ChoiceQuestion(
      prompt: '"करमचंद" में जासूस कौन बने?',
      note: 'दूरदर्शन',
      options: ['नसीरुद्दीन शाह', 'पंकज कपूर', 'ओम पुरी', 'शेखर सुमन'],
      answer: 1),
  ChoiceQuestion(
      prompt: '"ब्योमकेश बक्शी" में कौन थे?',
      note: 'दूरदर्शन',
      options: ['इरफ़ान ख़ान', 'पंकज कपूर', 'रजित कपूर', 'अनंत नाग'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'दूसरा चैनल डीडी-2 कब शुरू हुआ?',
      note: 'दूरदर्शन',
      options: ['1976 में', '1982 में', '1988 में', '1984 में'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'डीडी-1 का नाम बदलकर क्या हुआ?',
      note: 'दूरदर्शन',
      options: ['डीडी मेट्रो', 'डीडी नेशनल', 'डीडी उर्दू', 'डीडी भारती'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'बंबई और अमृतसर में टीवी कब पहुँचा?',
      note: 'दूरदर्शन',
      options: ['1965 में', '1972 में', '1984 में', '1959 में'],
      answer: 1),
  ChoiceQuestion(
      prompt: '"ये जो है ज़िंदगी" क्या था?',
      note: 'दूरदर्शन',
      options: ['बच्चों का शो', 'खेती का कार्यक्रम', 'जासूसी धारावाहिक', 'हास्य धारावाहिक'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'दिल्ली के बाद टीवी सबसे पहले कहाँ?',
      note: 'दूरदर्शन',
      options: ['लखनऊ', 'बंबई', 'कलकत्ता', 'श्रीनगर'],
      answer: 1),
];
