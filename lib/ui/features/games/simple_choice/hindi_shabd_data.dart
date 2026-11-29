/// Hindi, the way it was taught: पर्यायवाची, विलोम, मुहावरे.
///
/// This is the vocabulary half of a UP Board Hindi lesson, and it is the
/// material he and every pupil in that building learnt by heart. Synonyms,
/// opposites and idioms are the three things a Hindi paper has always asked
/// for, and they are learnt young, drilled hard, and held long -- which is
/// exactly the profile of memory this illness leaves alone the longest.
///
/// The prompt always states which of the three is being asked, so he is
/// never guessing at the question as well as the answer. The quieter line
/// underneath names it again.
///
/// The thing that would quietly ruin this game is a question with two right
/// answers, and in this material it is very easy to write one: सूर्य has
/// seven good synonyms, and छक्के छुड़ाना and दाँत खट्टे करना mean the same
/// thing. So nothing here is hand-picked. Every word belongs to a group --
/// a synonym set, an antonym pair, or a meaning -- and the three distractors
/// are always drawn from other groups. A generator then checked all 87
/// questions against the groups: no distractor is a synonym of its own
/// headword, no distractor is an opposite of its own headword, and no
/// distractor carries the same meaning as the idiom it sits under.
library;

import 'choice_question.dart';

const List<ChoiceQuestion> hindiShabdQuestions = [
  ChoiceQuestion(
      prompt: 'सूर्य का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['दिनकर', 'मयंक', 'नृप', 'पावक'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'चंद्रमा का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['सुधाकर', 'अश्व', 'सिंधु', 'सलिल'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'जल का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['वारि', 'अनिल', 'मृगराज', 'पंकज'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'अग्नि का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['अनल', 'सहचर', 'मारुत', 'नीरज'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'वायु का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['पवन', 'द्विप', 'स्नेही', 'व्योम'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'पृथ्वी का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['अवनि', 'द्विप', 'मृगराज', 'अंबु'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'आकाश का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['व्योम', 'सुधाकर', 'हेम', 'अश्व'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'पर्वत का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['शैल', 'सागर', 'द्विप', 'देवनदी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'नदी का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['आपगा', 'अश्व', 'पंकज', 'देवनदी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'समुद्र का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['जलधि', 'सुत', 'सुरसरि', 'प्रसून'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'कमल का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['नीरज', 'तोय', 'हुताशन', 'आपगा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'हाथी का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['द्विप', 'दिनकर', 'पादप', 'कुसुम'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'घोड़ा का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['हय', 'जलधि', 'गिरि', 'कंचन'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'सिंह का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['शार्दूल', 'अंबर', 'बंधु', 'तरंगिणी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'राजा का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['नरेश', 'हेम', 'अंबर', 'नयन'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'आँख का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['नयन', 'अंबर', 'नरेश', 'सहचर'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'फूल का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['कुसुम', 'नीरज', 'वारि', 'कंचन'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'रात का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['यामिनी', 'अनिल', 'अंबा', 'तरंगिणी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'वृक्ष का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['द्रुम', 'नग', 'यामिनी', 'शार्दूल'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'पुत्र का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['सुत', 'शशि', 'पावक', 'मृगराज'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'माता का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['अंबा', 'आपगा', 'तरु', 'नृप'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'मित्र का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['सखा', 'कुंजर', 'केसरी', 'वह्नि'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'सोना का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['कंचन', 'निशाकर', 'अंबा', 'नृप'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'इंद्र का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['सुरपति', 'दिवाकर', 'शशि', 'सलिल'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'गंगा का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['सुरसरि', 'भानु', 'तुरंग', 'कुसुम'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'आदि का विलोम क्या है?',
      note: 'विलोम',
      options: ['अंत', 'स्वदेश', 'ज्ञान', 'अवनति'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'व्यय का विलोम क्या है?',
      note: 'विलोम',
      options: ['आय', 'प्रश्न', 'अवनति', 'सुगंध'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'उन्नति का विलोम क्या है?',
      note: 'विलोम',
      options: ['अवनति', 'क्षमा', 'नरक', 'मधुर'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'अज्ञान का विलोम क्या है?',
      note: 'विलोम',
      options: ['ज्ञान', 'दंड', 'बंधन', 'सजीव'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'मृत्यु का विलोम क्या है?',
      note: 'विलोम',
      options: ['जीवन', 'उचित', 'शोक', 'प्रश्न'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'लाभ का विलोम क्या है?',
      note: 'विलोम',
      options: ['हानि', 'अंत', 'क्षमा', 'निराशा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'सत्य का विलोम क्या है?',
      note: 'विलोम',
      options: ['असत्य', 'नवीन', 'अनुचित', 'पराजय'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'विष का विलोम क्या है?',
      note: 'विलोम',
      options: ['अमृत', 'प्रश्न', 'अनुराग', 'आशा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'पाताल का विलोम क्या है?',
      note: 'विलोम',
      options: ['आकाश', 'दुर्गंध', 'दाता', 'उन्नति'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'आदर का विलोम क्या है?',
      note: 'विलोम',
      options: ['अनादर', 'निराशा', 'याचक', 'सुगंध'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'उचित का विलोम क्या है?',
      note: 'विलोम',
      options: ['अनुचित', 'पाप', 'सजीव', 'आशा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'सरल का विलोम क्या है?',
      note: 'विलोम',
      options: ['कठिन', 'प्रश्न', 'जय', 'निर्जीव'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'क्रय का विलोम क्या है?',
      note: 'विलोम',
      options: ['विक्रय', 'व्यय', 'दोष', 'आकाश'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'दोष का विलोम क्या है?',
      note: 'विलोम',
      options: ['गुण', 'दुर्गंध', 'निर्जीव', 'आदि'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'जय का विलोम क्या है?',
      note: 'विलोम',
      options: ['पराजय', 'मुक्ति', 'अज्ञान', 'स्वर्ग'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'याचक का विलोम क्या है?',
      note: 'विलोम',
      options: ['दाता', 'निर्जीव', 'उत्तर', 'पराजय'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'मलिन का विलोम क्या है?',
      note: 'विलोम',
      options: ['निर्मल', 'लाभ', 'मधुर', 'पाताल'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'पाप का विलोम क्या है?',
      note: 'विलोम',
      options: ['पुण्य', 'क्रय', 'विराग', 'अवनति'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'मुक्ति का विलोम क्या है?',
      note: 'विलोम',
      options: ['बंधन', 'विक्रय', 'प्रश्न', 'आदि'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यश का विलोम क्या है?',
      note: 'विलोम',
      options: ['अपयश', 'उत्तर', 'शोक', 'शीत'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'उष्ण का विलोम क्या है?',
      note: 'विलोम',
      options: ['शीत', 'याचक', 'व्यय', 'अनादर'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'स्वर्ग का विलोम क्या है?',
      note: 'विलोम',
      options: ['नरक', 'सुगंध', 'अनुराग', 'कठिन'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'हर्ष का विलोम क्या है?',
      note: 'विलोम',
      options: ['शोक', 'विष', 'सरल', 'बंधन'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'आशा का विलोम क्या है?',
      note: 'विलोम',
      options: ['निराशा', 'प्राचीन', 'दाता', 'स्वर्ग'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'प्रश्न का विलोम क्या है?',
      note: 'विलोम',
      options: ['उत्तर', 'दंड', 'दोष', 'अंत'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'नवीन का विलोम क्या है?',
      note: 'विलोम',
      options: ['प्राचीन', 'अमृत', 'शोक', 'अवनति'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'कटु का विलोम क्या है?',
      note: 'विलोम',
      options: ['मधुर', 'निर्जीव', 'अपयश', 'शीत'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'निर्जीव का विलोम क्या है?',
      note: 'विलोम',
      options: ['सजीव', 'विराग', 'पराजय', 'आकाश'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'विदेश का विलोम क्या है?',
      note: 'विलोम',
      options: ['स्वदेश', 'गुण', 'विक्रय', 'उन्नति'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'क्षमा का विलोम क्या है?',
      note: 'विलोम',
      options: ['दंड', 'आकाश', 'शोक', 'स्वदेश'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'दुर्गंध का विलोम क्या है?',
      note: 'विलोम',
      options: ['सुगंध', 'हर्ष', 'मृत्यु', 'अनुचित'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'विराग का विलोम क्या है?',
      note: 'विलोम',
      options: ['अनुराग', 'निर्मल', 'व्यय', 'आकाश'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“आँखों का तारा होना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बहुत प्यारा होना', 'अपना स्वार्थ साधना', 'झूठी आशा देना', 'रीति के विरुद्ध काम करना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“अंगूठा दिखाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['साफ़ इनकार करना', 'निरा मूर्ख', 'एकमात्र सहारा', 'बहुत क्रोधित होना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“ईद का चाँद होना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बहुत दिनों बाद दिखाई देना', 'रीति के विरुद्ध काम करना', 'तेज़ी से भाग जाना', 'शोभा बढ़ा देना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“उल्टी गंगा बहाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['रीति के विरुद्ध काम करना', 'चुगली करना', 'एकमात्र सहारा', 'झूठी आशा देना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“कान भरना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['चुगली करना', 'कुछ गड़बड़ होना', 'कठोर परिश्रम करना', 'रीति के विरुद्ध काम करना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“खून पसीना एक करना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['कठोर परिश्रम करना', 'हार का सामना करना', 'साफ़ इनकार करना', 'बहुत खुशी मनाना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“गागर में सागर भरना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['थोड़े शब्दों में बहुत कहना', 'हार का सामना करना', 'ढुलमुल स्वभाव का', 'बहुत खुशी मनाना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“घी के दिये जलाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बहुत खुशी मनाना', 'तैयार हो जाना', 'बहुत भूख लगना', 'बहुत परेशान करना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“चार चाँद लगाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['शोभा बढ़ा देना', 'प्रेम से स्वागत करना', 'एकमात्र सहारा', 'बहुत खुशी मनाना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“छक्के छुड़ाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बुरी तरह हरा देना', 'बहुत परेशान करना', 'साफ़ इनकार करना', 'बहुत कठिन काम होना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“दाँत खट्टे करना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बुरी तरह हरा देना', 'पछताना', 'निरा मूर्ख', 'बहुत लज्जित होना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“टेढ़ी खीर होना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बहुत कठिन काम होना', 'बहुत क्रोधित होना', 'कठोर परिश्रम करना', 'ढुलमुल स्वभाव का'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“लोहे के चने चबाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बहुत कठिन काम करना', 'बहुत खुशी मनाना', 'निरा मूर्ख', 'तेज़ी से भाग जाना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“नाक में दम करना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बहुत परेशान करना', 'ढुलमुल स्वभाव का', 'बहुत प्यारा होना', 'तेज़ी से भाग जाना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“पानी-पानी होना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बहुत लज्जित होना', 'ढुलमुल स्वभाव का', 'कुछ गड़बड़ होना', 'शोभा बढ़ा देना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“हाथ मलना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['पछताना', 'शोभा बढ़ा देना', 'बहुत तंग करना', 'ढुलमुल स्वभाव का'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“अपना उल्लू सीधा करना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['अपना स्वार्थ साधना', 'थोड़े शब्दों में बहुत कहना', 'प्रेम से स्वागत करना', 'बहुत भूख लगना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“आग बबूला होना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बहुत क्रोधित होना', 'झूठी आशा देना', 'बहुत परेशान करना', 'बहुत खुशी मनाना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“दाल में काला होना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['कुछ गड़बड़ होना', 'कठोर परिश्रम करना', 'बहुत परेशान करना', 'बहुत कठिन काम करना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“नौ दो ग्यारह होना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['चुपचाप भाग जाना', 'बहुत खुशी मनाना', 'अपना स्वार्थ साधना', 'तैयार हो जाना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“सिर पर पैर रखकर भागना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['तेज़ी से भाग जाना', 'झूठी आशा देना', 'ढुलमुल स्वभाव का', 'कठोर परिश्रम करना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“मुँह की खाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['हार का सामना करना', 'बहुत तंग करना', 'तैयार हो जाना', 'प्रेम से स्वागत करना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“अक्ल का दुश्मन” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['निरा मूर्ख', 'बहुत तंग करना', 'बहुत खुशी मनाना', 'चुपचाप भाग जाना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“आँखें बिछाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['प्रेम से स्वागत करना', 'साफ़ इनकार करना', 'बहुत तंग करना', 'बहुत खुशी मनाना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“थाली का बैंगन” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['ढुलमुल स्वभाव का', 'बहुत भूख लगना', 'बहुत क्रोधित होना', 'तेज़ी से भाग जाना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“अंधे की लाठी” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['एकमात्र सहारा', 'तेज़ी से भाग जाना', 'बहुत लज्जित होना', 'रीति के विरुद्ध काम करना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“नाकों चने चबवाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बहुत तंग करना', 'ढुलमुल स्वभाव का', 'बहुत भूख लगना', 'बहुत लज्जित होना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“सब्ज़बाग़ दिखाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['झूठी आशा देना', 'एकमात्र सहारा', 'प्रेम से स्वागत करना', 'पछताना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“पेट में चूहे कूदना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बहुत भूख लगना', 'एकमात्र सहारा', 'शोभा बढ़ा देना', 'साफ़ इनकार करना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“कमर कसना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['तैयार हो जाना', 'बुरी तरह हरा देना', 'चुपचाप भाग जाना', 'बहुत कठिन काम करना'],
      answer: 0),
];
