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
/// Where sources disagree the question is not asked, and three candidates
/// were dropped on exactly that ground. Who suggested the name Akashvani
/// is claimed for both Tagore's 1938 Calcutta poem and the Mysore station
/// that was already using it in 1935. The year AIR adopted the name is
/// given as 1956 and as 1957. And the signature tune is credited to
/// Walter Kaufmann by most accounts and to V. G. Jog by some, so the
/// question here asks the raga it is built on, which nobody disputes, as
/// well as the composer Wikipedia and Quartz both name. Shaktimaan's first
/// year is 1997 or 1998 depending who you read, so it appears only as a
/// wrong answer, which needs no date to be wrong.
library;

import 'choice_question.dart';

const List<ChoiceQuestion> radioKeDinQuestions = [
  ChoiceQuestion(
      prompt: 'विविध भारती कब शुरू हुई?',
      note: 'रेडियो',
      options: ['3 अक्टूबर 1957', '15 अगस्त 1947', '1 अप्रैल 1930', '8 जून 1936'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'बिनाका गीतमाला किस रेडियो से आती थी?',
      note: 'रेडियो',
      options: ['आकाशवाणी दिल्ली', 'रेडियो सीलोन', 'विविध भारती', 'बीबीसी लंदन'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'बिनाका गीतमाला किस दिन आती थी?',
      note: 'रेडियो',
      options: ['शनिवार', 'रविवार', 'सोमवार', 'बुधवार'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'बिनाका गीतमाला किस वक़्त आती थी?',
      note: 'रेडियो',
      options: ['सुबह सात से आठ', 'शाम छह से सात', 'रात आठ से नौ', 'रात दस से ग्यारह'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'बिनाका गीतमाला कौन पेश करते थे?',
      note: 'रेडियो',
      options: ['हरीश भिमानी', 'मेलविल डी मेलो', 'देवकीनंदन पांडे', 'अमीन सयानी'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'बिनाका किस चीज़ का नाम था?',
      note: 'रेडियो',
      options: ['एक साबुन', 'एक रेडियो सेट', 'एक टूथपेस्ट', 'एक अख़बार'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'बिनाका गीतमाला पहली बार कब आई?',
      note: 'रेडियो',
      options: ['1962', '1969', '1952', '1957'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'रेडियो सीलोन पर गीतमाला कब तक चली?',
      note: 'रेडियो',
      options: ['2001 तक', '1988 तक', '1971 तक', '1994 तक'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'सीलोन के बाद गीतमाला कहाँ चली गई?',
      note: 'रेडियो',
      options: ['आकाशवाणी लखनऊ', 'दूरदर्शन', 'रेडियो नेपाल', 'विविध भारती'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'बाद में बिनाका का नाम बदलकर क्या हुआ?',
      note: 'रेडियो',
      options: ['सीलोन', 'विविध', 'सिबाका', 'नया गीत'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'रेडियो सीलोन भारत भर में क्यों सुनाई देता था?',
      note: 'रेडियो',
      options: ['हर शहर में स्टेशन थे', 'ताक़तवर ट्रांसमीटर थे', 'भारत सरकार का था', 'आवाज़ धीमी पर साफ़'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'आकाशवाणी (ऑल इंडिया रेडियो) कब बनी?',
      note: 'रेडियो',
      options: ['1930', '1961', '1947', '1936'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'अमीन सयानी को गीतमाला के कितने मिलते थे?',
      note: 'रेडियो',
      options: ['पाँच रुपए हफ़्ते', 'सौ रुपए हफ़्ते', 'कुछ भी नहीं', 'पच्चीस रुपए हफ़्ते'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'गीतमाला में सुनने वालों का इनाम कितने का था?',
      note: 'रेडियो',
      options: ['पाँच सौ रुपए', 'सौ रुपए', 'पचास रुपए', 'दस रुपए'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'सुनने वाले गीतमाला को चिट्ठी किस पर भेजते थे?',
      note: 'रेडियो',
      options: ['मनीऑर्डर', 'ट्रंक कॉल', 'पोस्टकार्ड', 'रजिस्ट्री'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'गीतमाला की पायदान में सबसे ऊपर क्या?',
      note: 'रेडियो',
      options: ['सबसे लंबा गीत', 'सबसे मशहूर गीत', 'सबसे नया गीत', 'सबसे पुराना गीत'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'सालाना पायदान में सबसे ज़्यादा बार कौन?',
      note: 'रेडियो',
      options: ['तलत महमूद', 'किशोर कुमार', 'मोहम्मद रफ़ी', 'मुकेश'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'विविध भारती क्यों शुरू की गई?',
      note: 'रेडियो',
      options: ['अंग्रेज़ी सिखाने', 'सरकारी ख़बरें बढ़ाने', 'फ़िल्मों के प्रचार को', 'सीलोन के मुक़ाबले'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'विविध भारती पर विज्ञापन कब से?',
      note: 'रेडियो',
      options: ['1967 से', '1947 से', '1957 से ही', '1985 से'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'इनमें विविध भारती का कार्यक्रम कौन सा?',
      note: 'रेडियो',
      options: ['रंगोली', 'बिनाका गीतमाला', 'भूले-बिसरे गीत', 'हम लोग'],
      answer: 2),
  ChoiceQuestion(
      prompt: '"संगीत सरिता" क्या था?',
      note: 'रेडियो',
      options: ['उस ज़माने का अख़बार', 'एक मशहूर गायिका', 'रेडियो बनाने वाली', 'रेडियो का कार्यक्रम'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'रेडियो रखने के लिए पहले क्या ज़रूरी था?',
      note: 'रेडियो',
      options: ['डाकख़ाने में नाम', 'लाइसेंस', 'बिजली का कनेक्शन', 'कुछ भी नहीं'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'अमीन सयानी का मशहूर संबोधन?',
      note: 'रेडियो',
      options: ['सुनिए मेरे दोस्तो', 'प्यारे बच्चो सुनो', 'आदाब अर्ज़ है जी', 'बहनो और भाइयो'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'इंडियन स्टेट ब्रॉडकास्टिंग सर्विस कब शुरू हुई?',
      note: 'रेडियो',
      options: ['1947', '1936', '1920', '1930'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'अमीन सयानी ने कुल कितने कार्यक्रम किए?',
      note: 'रेडियो',
      options: ['एक लाख से ऊपर', 'पाँच हज़ार के आसपास', 'पचास हज़ार से ऊपर', 'दस हज़ार के आसपास'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'गीतमाला के शुरू में कितनी चिट्ठियाँ आने की उम्मीद थी?',
      note: 'रेडियो',
      options: ['चार-पाँच हज़ार', 'चालीस-पचास', 'पचास हज़ार', 'दस-बीस'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'गीतमाला में हर हफ़्ते कितने गीत बजते थे?',
      note: 'रेडियो',
      options: ['तीन', 'पाँच', 'सात', 'दस'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'सिबाका वाली गीतमाला कब तक चली?',
      note: 'रेडियो',
      options: ['1988 तक', '2001 तक', '1994 तक', '1971 तक'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'अमीन सयानी का जन्म कहाँ हुआ?',
      note: 'रेडियो',
      options: ['मद्रास', 'बंबई', 'दिल्ली', 'लाहौर'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'विविध भारती का मतलब क्या है?',
      note: 'रेडियो',
      options: ['तरह-तरह की आवाज़ें', 'रात की आवाज़ें', 'भारत की अकेली आवाज़', 'गाँव-गाँव की आवाज़'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रेडियो',
      figure: 'obj_radio',
      options: ['ग्रामोफ़ोन', 'संदूक', 'टाइपराइटर', 'रेडियो'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'गीतमाला से पहले गाने किस पर सुने जाते थे?',
      note: 'गाना',
      figure: 'obj_gramophone',
      options: ['ग्रामोफ़ोन', 'टाइपराइटर', 'चरखा', 'तराज़ू'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'दूरदर्शन कब शुरू हुआ?',
      note: 'दूरदर्शन',
      options: ['15 अगस्त 1947', '26 जनवरी 1950', '15 अगस्त 1982', '15 सितंबर 1959'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'दूरदर्शन का पहला प्रसारण किसने किया?',
      note: 'दूरदर्शन',
      options: ['राष्ट्रपति राजेंद्र प्रसाद', 'पंडित नेहरू', 'डॉ. राधाकृष्णन', 'लाल बहादुर शास्त्री'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'शुरू में दूरदर्शन किसका हिस्सा था?',
      note: 'दूरदर्शन',
      options: ['आकाशवाणी', 'रेलवे', 'रेडियो सीलोन', 'डाक विभाग'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'रोज़ का नियमित प्रसारण कब से?',
      note: 'दूरदर्शन',
      options: ['1959', '1976', '1965', '1982'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'शुरुआती समाचार बुलेटिन कितने मिनट का?',
      note: 'दूरदर्शन',
      options: ['दो मिनट', 'पाँच मिनट', 'दस मिनट', 'पंद्रह मिनट'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'दूरदर्शन की पहली समाचार वाचिका?',
      note: 'दूरदर्शन',
      options: ['प्रतिमा पुरी', 'नीति रविंद्रन', 'सलमा सुल्तान', 'गीतांजलि अय्यर'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'सलमा सुल्तान दूरदर्शन में कब आईं?',
      note: 'दूरदर्शन',
      options: ['1975', '1982', '1967', '1984'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'दूरदर्शन आकाशवाणी से अलग कब हुआ?',
      note: 'दूरदर्शन',
      options: ['1965 में', '1976 में', '1982 में', '1984 में'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'रंगीन प्रसारण कब शुरू हुआ?',
      note: 'दूरदर्शन',
      options: ['15 सितंबर 1959', '1 अप्रैल 1976', '26 जनवरी 1967', '15 अगस्त 1982'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'रंगीन टीवी किस आयोजन के लिए आया?',
      note: 'दूरदर्शन',
      options: ['राष्ट्रमंडल खेल', 'गणतंत्र दिवस', 'एशियाई खेल', 'ओलंपिक खेल'],
      answer: 2),
  ChoiceQuestion(
      prompt: '1982 के एशियाई खेल कहाँ हुए?',
      note: 'दूरदर्शन',
      options: ['बंबई', 'बंगलौर', 'दिल्ली', 'मद्रास'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'सबसे लंबे समय चलने वाला कार्यक्रम?',
      note: 'दूरदर्शन',
      options: ['चित्रहार', 'हम लोग', 'समाचार', 'कृषि दर्शन'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'कृषि दर्शन कब शुरू हुआ?',
      note: 'दूरदर्शन',
      options: ['1988 में', '1967 में', '1959 में', '1982 में'],
      answer: 1),
  ChoiceQuestion(
      prompt: '"हम लोग" कब शुरू हुआ?',
      note: 'दूरदर्शन',
      options: ['1990 में', '1982 में', '1987 में', '1984 में'],
      answer: 3),
  ChoiceQuestion(
      prompt: '"हम लोग" की ख़ास बात क्या थी?',
      note: 'दूरदर्शन',
      options: ['पहला खेल प्रसारण', 'पहला बच्चों का शो', 'पहला लंबा धारावाहिक', 'पहला रंगीन कार्यक्रम'],
      answer: 2),
  ChoiceQuestion(
      prompt: '"बुनियाद" कब आया?',
      note: 'दूरदर्शन',
      options: ['1990-91', '1982-83', '1994-95', '1986-87'],
      answer: 3),
  ChoiceQuestion(
      prompt: '"रामायण" कब आया?',
      note: 'दूरदर्शन',
      options: ['1982-83', '1990-91', '1984-85', '1987-88'],
      answer: 3),
  ChoiceQuestion(
      prompt: '"रामायण" किस दिन आता था?',
      note: 'दूरदर्शन',
      options: ['बुधवार रात', 'रविवार सुबह', 'शुक्रवार शाम', 'सोमवार रात'],
      answer: 1),
  ChoiceQuestion(
      prompt: '"मालगुडी डेज़" कब शुरू हुआ?',
      note: 'दूरदर्शन',
      options: ['1980 में', '1990 में', '1986 में', '1994 में'],
      answer: 2),
  ChoiceQuestion(
      prompt: '"मालगुडी डेज़" किसकी किताब पर?',
      note: 'दूरदर्शन',
      options: ['आर. के. नारायण', 'मुंशी प्रेमचंद', 'शरतचंद्र', 'रवींद्रनाथ टैगोर'],
      answer: 0),
  ChoiceQuestion(
      prompt: '"मालगुडी डेज़" के निर्देशक?',
      note: 'दूरदर्शन',
      options: ['बी. आर. चोपड़ा', 'श्याम बेनेगल', 'शंकर नाग', 'रामानंद सागर'],
      answer: 2),
  ChoiceQuestion(
      prompt: '"चित्रहार" में क्या आता था?',
      note: 'दूरदर्शन',
      options: ['ख़बरें', 'फ़िल्मी गानों के टुकड़े', 'पूरी फ़िल्में', 'खेल का हाल'],
      answer: 1),
  ChoiceQuestion(
      prompt: '"चित्रहार" कब शुरू हुआ?',
      note: 'दूरदर्शन',
      options: ['1993 में', '1988 में', '1982 में', '1986 में'],
      answer: 2),
  ChoiceQuestion(
      prompt: '"चित्रहार" का मतलब क्या है?',
      note: 'दूरदर्शन',
      options: ['तस्वीरों की माला', 'सुरों का हार', 'रंगों की माला', 'फ़िल्मों का घर'],
      answer: 0),
  ChoiceQuestion(
      prompt: '"रंगोली" कब शुरू हुई?',
      note: 'दूरदर्शन',
      options: ['1984 में', '1997 में', '1988 में', '1992 में'],
      answer: 2),
  ChoiceQuestion(
      prompt: '"करमचंद" में जासूस कौन बने?',
      note: 'दूरदर्शन',
      options: ['ओम पुरी', 'शेखर सुमन', 'नसीरुद्दीन शाह', 'पंकज कपूर'],
      answer: 3),
  ChoiceQuestion(
      prompt: '"ब्योमकेश बक्शी" में कौन थे?',
      note: 'दूरदर्शन',
      options: ['रजित कपूर', 'पंकज कपूर', 'इरफ़ान ख़ान', 'अनंत नाग'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'दूसरा चैनल डीडी-2 कब शुरू हुआ?',
      note: 'दूरदर्शन',
      options: ['1982 में', '1976 में', '1984 में', '1988 में'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'डीडी-1 का नाम बदलकर क्या हुआ?',
      note: 'दूरदर्शन',
      options: ['डीडी उर्दू', 'डीडी भारती', 'डीडी नेशनल', 'डीडी मेट्रो'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'बंबई और अमृतसर में टीवी कब पहुँचा?',
      note: 'दूरदर्शन',
      options: ['1984 में', '1965 में', '1972 में', '1959 में'],
      answer: 2),
  ChoiceQuestion(
      prompt: '"ये जो है ज़िंदगी" क्या था?',
      note: 'दूरदर्शन',
      options: ['हास्य धारावाहिक', 'खेती का कार्यक्रम', 'बच्चों का शो', 'जासूसी धारावाहिक'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'दिल्ली के बाद टीवी सबसे पहले कहाँ?',
      note: 'दूरदर्शन',
      options: ['बंबई', 'श्रीनगर', 'लखनऊ', 'कलकत्ता'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'भारत में पहला संगठित रेडियो प्रसारण कब?',
      note: 'रेडियो',
      options: ['1936', '1927', '1947', '1957'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'पहले रेडियो स्टेशन किन दो शहरों में?',
      note: 'रेडियो',
      options: ['बंबई और कलकत्ता', 'मद्रास और बंबई', 'दिल्ली और कलकत्ता', 'लखनऊ और इलाहाबाद'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'सरकार ने प्रसारण कब अपने हाथ में लिया?',
      note: 'रेडियो',
      options: ['1936', '1927', '1930', '1947'],
      answer: 2),
  ChoiceQuestion(
      prompt: '"आकाशवाणी" का मतलब क्या है?',
      note: 'रेडियो',
      options: ['आसमान से आती आवाज़', 'दूर तक जाती आवाज़', 'भारत की आवाज़', 'रात की आवाज़'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'आकाशवाणी की धुन किस राग पर है?',
      note: 'रेडियो',
      options: ['शिवरंजनी', 'दरबारी', 'यमन', 'भैरवी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'आकाशवाणी की धुन किसने बनाई?',
      note: 'रेडियो',
      options: ['वाल्टर काउफ़मैन', 'नौशाद', 'पंडित रविशंकर', 'मेहली मेहता'],
      answer: 0),
  ChoiceQuestion(
      prompt: '"हवा महल" में क्या आता था?',
      note: 'रेडियो',
      options: ['ख़बरें', 'खेल का हाल', 'छोटे नाटक', 'खेती की बातें'],
      answer: 2),
  ChoiceQuestion(
      prompt: '"आप की फ़रमाइश" क्या था?',
      note: 'रेडियो',
      options: ['नए फ़िल्मी गाने', 'सुनने वालों के चुने गीत', 'सुबह का भजन', 'पुराने गीतों की माला'],
      answer: 1),
  ChoiceQuestion(
      prompt: '"जयमाला" किनके लिए था?',
      note: 'रेडियो',
      options: ['बच्चों के लिए', 'फ़ौजियों के लिए', 'नौजवानों के लिए', 'किसानों के लिए'],
      answer: 1),
  ChoiceQuestion(
      prompt: '"युववाणी" किनके लिए था?',
      note: 'रेडियो',
      options: ['किसानों के लिए', 'फ़ौजियों के लिए', 'बुज़ुर्गों के लिए', 'नौजवानों के लिए'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'विविध भारती सबसे पहले कहाँ से चली?',
      note: 'रेडियो',
      options: ['लखनऊ', 'बंबई', 'कलकत्ता', 'दिल्ली'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'प्रसार भारती कब बना?',
      note: 'रेडियो',
      options: ['2001', '1982', '1987', '1997'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'आकाशवाणी की बाहरी सेवा किनके लिए?',
      note: 'रेडियो',
      options: ['शहर वालों के लिए', 'बच्चों के लिए', 'विदेश के लिए', 'फ़ौजियों के लिए'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'टीवी से पहले क्रिकेट कैसे सुनते थे?',
      note: 'रेडियो',
      options: ['तार से', 'सिनेमा में', 'रेडियो कमेंट्री', 'अख़बार से'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'आकाशवाणी का प्रसारण कैसे शुरू होता था?',
      note: 'रेडियो',
      options: ['"नमस्कार भारत"', '"सुनिए आकाशवाणी"', '"आकाशवाणी बोल रही है"', '"ये आकाशवाणी है"'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'शॉर्टवेव की ख़ास बात क्या थी?',
      note: 'रेडियो',
      options: ['दिन में ही चलती थी', 'उसमें विज्ञापन न थे', 'आवाज़ सबसे साफ़ थी', 'बहुत दूर तक पहुँचती थी'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'मीडियम वेव रात को कैसी हो जाती थी?',
      note: 'रेडियो',
      options: ['बिलकुल बंद हो जाती थी', 'और दूर तक जाती थी', 'आवाज़ साफ़ हो जाती थी', 'सिर्फ़ पास तक जाती थी'],
      answer: 1),
  ChoiceQuestion(
      prompt: '"रामायण" के निर्देशक कौन थे?',
      note: 'रामायण',
      options: ['रवि चोपड़ा', 'बी. आर. चोपड़ा', 'बासु चटर्जी', 'रामानंद सागर'],
      answer: 3),
  ChoiceQuestion(
      prompt: '"रामायण" में राम कौन बने?',
      note: 'रामायण',
      options: ['नितीश भारद्वाज', 'मुकेश खन्ना', 'पंकज धीर', 'अरुण गोविल'],
      answer: 3),
  ChoiceQuestion(
      prompt: '"रामायण" में सीता कौन बनीं?',
      note: 'रामायण',
      options: ['अनीता कंवर', 'दीपिका चिखलिया', 'मंदिरा बेदी', 'सुष्मिता मुखर्जी'],
      answer: 1),
  ChoiceQuestion(
      prompt: '"रामायण" में लक्ष्मण कौन बने?',
      note: 'रामायण',
      options: ['सुनील लहरी', 'आलोक नाथ', 'अरुण गोविल', 'दारा सिंह'],
      answer: 0),
  ChoiceQuestion(
      prompt: '"रामायण" में हनुमान कौन बने?',
      note: 'रामायण',
      options: ['दारा सिंह', 'अरविंद त्रिवेदी', 'प्रवीण कुमार', 'पुनीत इस्सर'],
      answer: 0),
  ChoiceQuestion(
      prompt: '"रामायण" में रावण कौन बने?',
      note: 'रामायण',
      options: ['मुकेश खन्ना', 'अरविंद त्रिवेदी', 'गिरिजा शंकर', 'पुनीत इस्सर'],
      answer: 1),
  ChoiceQuestion(
      prompt: '"रामायण" का संगीत किसने दिया?',
      note: 'रामायण',
      options: ['एल. वैद्यनाथन', 'रविंद्र जैन', 'नौशाद', 'वाल्टर काउफ़मैन'],
      answer: 1),
  ChoiceQuestion(
      prompt: '"रामायण" कितने एपिसोड का था?',
      note: 'रामायण',
      options: ['94', '78', '39', '52'],
      answer: 1),
  ChoiceQuestion(
      prompt: '"रामायण" के बाद कौन सी कड़ी आई?',
      note: 'रामायण',
      options: ['चाणक्य', 'महाभारत', 'विष्णु पुराण', 'उत्तर रामायण'],
      answer: 3),
  ChoiceQuestion(
      prompt: '"महाभारत" किसने बनाया?',
      note: 'महाभारत',
      options: ['श्याम बेनेगल', 'रामानंद सागर', 'बी. आर. चोपड़ा', 'बासु चटर्जी'],
      answer: 2),
  ChoiceQuestion(
      prompt: '"महाभारत" का निर्देशन किसने किया?',
      note: 'महाभारत',
      options: ['रवि चोपड़ा', 'रमेश सिप्पी', 'बासु चटर्जी', 'बी. आर. चोपड़ा'],
      answer: 0),
  ChoiceQuestion(
      prompt: '"महाभारत" में कृष्ण कौन बने?',
      note: 'महाभारत',
      options: ['गजेंद्र चौहान', 'अरुण गोविल', 'नितीश भारद्वाज', 'पंकज धीर'],
      answer: 2),
  ChoiceQuestion(
      prompt: '"महाभारत" में भीष्म कौन बने?',
      note: 'महाभारत',
      options: ['सुरेंद्र पाल', 'गिरिजा शंकर', 'पुनीत इस्सर', 'मुकेश खन्ना'],
      answer: 3),
  ChoiceQuestion(
      prompt: '"महाभारत" में द्रौपदी कौन बनीं?',
      note: 'महाभारत',
      options: ['रूपा गांगुली', 'रेणुका इसरानी', 'दीपिका चिखलिया', 'अनीता कंवर'],
      answer: 0),
  ChoiceQuestion(
      prompt: '"महाभारत" में दुर्योधन कौन बने?',
      note: 'महाभारत',
      options: ['पुनीत इस्सर', 'मुकेश खन्ना', 'गजेंद्र चौहान', 'पंकज धीर'],
      answer: 0),
  ChoiceQuestion(
      prompt: '"महाभारत" में युधिष्ठिर कौन बने?',
      note: 'महाभारत',
      options: ['गजेंद्र चौहान', 'नितीश भारद्वाज', 'पंकज धीर', 'पुनीत इस्सर'],
      answer: 0),
  ChoiceQuestion(
      prompt: '"महाभारत" में कर्ण कौन बने?',
      note: 'महाभारत',
      options: ['पुनीत इस्सर', 'मुकेश खन्ना', 'पंकज धीर', 'गजेंद्र चौहान'],
      answer: 2),
  ChoiceQuestion(
      prompt: '"महाभारत" में "समय" की आवाज़ किसकी?',
      note: 'महाभारत',
      options: ['अशोक कुमार', 'हरीश भीमानी', 'रवि चोपड़ा', 'नितीश भारद्वाज'],
      answer: 1),
  ChoiceQuestion(
      prompt: '"महाभारत" का संवाद किसने लिखा?',
      note: 'महाभारत',
      options: ['राही मासूम रज़ा', 'मनोहर श्याम जोशी', 'रामानंद सागर', 'रवि चोपड़ा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'रामायण और महाभारत, दोनों में हनुमान कौन?',
      note: 'दूरदर्शन',
      options: ['प्रवीण कुमार', 'दारा सिंह', 'मुकेश खन्ना', 'सुरेंद्र पाल'],
      answer: 1),
  ChoiceQuestion(
      prompt: '"महाभारत" कब शुरू हुआ?',
      note: 'महाभारत',
      options: ['1988 में', '1993 में', '1984 में', '1990 में'],
      answer: 0),
  ChoiceQuestion(
      prompt: '"हम लोग" किसने लिखा था?',
      note: 'दूरदर्शन',
      options: ['मनोहर श्याम जोशी', 'राही मासूम रज़ा', 'रामानंद सागर', 'भीष्म साहनी'],
      answer: 0),
  ChoiceQuestion(
      prompt: '"हम लोग" में बसेसर राम कौन बने?',
      note: 'दूरदर्शन',
      options: ['विनोद नागपाल', 'रजित कपूर', 'आलोक नाथ', 'पंकज कपूर'],
      answer: 0),
  ChoiceQuestion(
      prompt: '"बुनियाद" के निर्देशक कौन थे?',
      note: 'दूरदर्शन',
      options: ['रमेश सिप्पी', 'रामानंद सागर', 'बासु चटर्जी', 'बी. आर. चोपड़ा'],
      answer: 0),
  ChoiceQuestion(
      prompt: '"बुनियाद" में मास्टर हवेलीराम?',
      note: 'दूरदर्शन',
      options: ['पंकज कपूर', 'शफ़ी इनामदार', 'विनोद नागपाल', 'आलोक नाथ'],
      answer: 3),
  ChoiceQuestion(
      prompt: '"बुनियाद" में लाजोजी कौन बनीं?',
      note: 'दूरदर्शन',
      options: ['अनीता कंवर', 'दीपिका चिखलिया', 'स्वरूप संपत', 'रूपा गांगुली'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'करमचंद की सहायक का नाम?',
      note: 'दूरदर्शन',
      options: ['तारा', 'किट्टी', 'बबली', 'शांति'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'किट्टी का किरदार किसने निभाया?',
      note: 'दूरदर्शन',
      options: ['अनीता कंवर', 'सुष्मिता मुखर्जी', 'नवनी परिहार', 'मंदिरा बेदी'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'करमचंद हमेशा क्या खाते रहते थे?',
      note: 'दूरदर्शन',
      options: ['गाजर', 'सौंफ़', 'मूँगफली', 'पान'],
      answer: 0),
  ChoiceQuestion(
      prompt: '"ये जो है ज़िंदगी" में मुख्य कौन थे?',
      note: 'दूरदर्शन',
      options: ['आलोक नाथ', 'विनोद नागपाल', 'शफ़ी इनामदार', 'रजित कपूर'],
      answer: 2),
  ChoiceQuestion(
      prompt: '"चाणक्य" में चाणक्य कौन बने?',
      note: 'दूरदर्शन',
      options: ['नसीरुद्दीन शाह', 'मुकेश खन्ना', 'ओम पुरी', 'चंद्रप्रकाश द्विवेदी'],
      answer: 3),
  ChoiceQuestion(
      prompt: '"फ़्लॉप शो" किसका कार्यक्रम था?',
      note: 'दूरदर्शन',
      options: ['रकेश बेदी', 'जसपाल भट्टी', 'सतीश शाह', 'राजू श्रीवास्तव'],
      answer: 1),
  ChoiceQuestion(
      prompt: '"उल्टा पुल्टा" किसका कार्यक्रम था?',
      note: 'दूरदर्शन',
      options: ['शेखर सुमन', 'सतीश शाह', 'जसपाल भट्टी', 'सिद्धार्थ काक'],
      answer: 2),
  ChoiceQuestion(
      prompt: '"ब्योमकेश बक्शी" के निर्देशक?',
      note: 'दूरदर्शन',
      options: ['रामानंद सागर', 'बासु चटर्जी', 'रमेश सिप्पी', 'रवि चोपड़ा'],
      answer: 1),
  ChoiceQuestion(
      prompt: '"टर्निंग पॉइंट" कौन पेश करते थे?',
      note: 'दूरदर्शन',
      options: ['सिद्धार्थ बसु', 'अमीन सयानी', 'सिद्धार्थ काक', 'हरीश भीमानी'],
      answer: 2),
  ChoiceQuestion(
      prompt: '"टर्निंग पॉइंट" कब शुरू हुआ?',
      note: 'दूरदर्शन',
      options: ['1991 में', '1986 में', '1982 में', '1999 में'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'SITE क्या था?',
      note: 'दूरदर्शन',
      options: ['उपग्रह से गाँवों तक पढ़ाई', 'रंगीन टीवी की शुरुआत', 'नया समाचार कार्यक्रम', 'टीवी बनाने का कारख़ाना'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'SITE में किस देश का उपग्रह था?',
      note: 'दूरदर्शन',
      options: ['जापान', 'इंग्लैंड', 'रूस', 'अमेरिका'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'SITE कब हुआ था?',
      note: 'दूरदर्शन',
      options: ['1965-66', '1991-92', '1982-83', '1975-76'],
      answer: 3),
  ChoiceQuestion(
      prompt: '"ज़ी टीवी" कब शुरू हुआ?',
      note: 'दूरदर्शन',
      options: ['1988 में', '1992 में', '1996 में', '2000 में'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'भारत में एमटीवी कब आया?',
      note: 'दूरदर्शन',
      options: ['2000 में', '1996 में', '2003 में', '1988 में'],
      answer: 1),
  ChoiceQuestion(
      prompt: '15 अगस्त को दूरदर्शन पर क्या आता था?',
      note: 'दूरदर्शन',
      options: ['गणतंत्र दिवस परेड', 'लाल क़िले से भाषण', 'खेल का सीधा प्रसारण', 'फ़िल्मी गानों का शो'],
      answer: 1),
  ChoiceQuestion(
      prompt: '26 जनवरी को क्या आता था?',
      note: 'दूरदर्शन',
      options: ['हम लोग', 'चित्रहार', 'कृषि दर्शन', 'गणतंत्र दिवस परेड'],
      answer: 3),
  ChoiceQuestion(
      prompt: '"सुपरहिट मुक़ाबला" क्या था?',
      note: 'दूरदर्शन',
      options: ['हास्य कार्यक्रम', 'जासूसी धारावाहिक', 'खेती का कार्यक्रम', 'गानों की पायदान'],
      answer: 3),
  ChoiceQuestion(
      prompt: '"शांति" में मुख्य भूमिका किसकी?',
      note: 'दूरदर्शन',
      options: ['अनीता कंवर', 'नवनी परिहार', 'मंदिरा बेदी', 'रूपा गांगुली'],
      answer: 2),
  ChoiceQuestion(
      prompt: '"तारा" कब शुरू हुआ?',
      note: 'दूरदर्शन',
      options: ['1984 में', '1987 में', '2000 में', '1993 में'],
      answer: 3),
];
