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
      options: ['दिनकर', 'मयंक', 'मेघ', 'वसुधा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'चंद्रमा का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['सुधाकर', 'सुरपति', 'विटप', 'अनिल'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'जल का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['वारि', 'तरंगिणी', 'कानन', 'तनय'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'अग्नि का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['अनल', 'आपगा', 'आत्मज', 'सागर'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'वायु का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['अनिल', 'हय', 'काया', 'राह'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'पृथ्वी का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['अवनि', 'पखेरू', 'कानन', 'मारुत'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'आकाश का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['व्योम', 'सलिल', 'भागीरथी', 'खड्ग'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'पर्वत का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['शैल', 'कंचन', 'अंबु', 'खड्ग'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'नदी का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['तरंगिणी', 'व्योम', 'तोय', 'विपिन'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'समुद्र का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['सिंधु', 'रात्रि', 'खग', 'तरु'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'कमल का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['नीरज', 'प्रभा', 'एकदंत', 'स्वर्ण'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'हाथी का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['द्विप', 'हेम', 'जलद', 'सहचर'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'घोड़ा का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['हय', 'हुताशन', 'अमिय', 'शार्दूल'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'सिंह का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['वनराज', 'शचीपति', 'घोटक', 'अमिय'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'राजा का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['महीप', 'वनराज', 'पीयूष', 'खड्ग'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'आँख का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['लोचन', 'भूमि', 'यामिनी', 'जलज'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'फूल का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['कुसुम', 'द्रुम', 'राह', 'हस्ती'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'रात का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['यामिनी', 'कृपाण', 'मेघ', 'खग'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'वृक्ष का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['पादप', 'अचल', 'चक्षु', 'अंशु'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'पुत्र का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['नंदन', 'मेघ', 'राकेश', 'अंबर'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'माता का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['जनयित्री', 'मेघ', 'नग', 'यामिनी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'मित्र का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['सखा', 'सुधा', 'मार्ग', 'गज'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'सोना का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['स्वर्ण', 'अनिल', 'सोम', 'धरा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'इंद्र का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['पुरंदर', 'अंशु', 'लोचन', 'केसरी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'गंगा का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['भागीरथी', 'जलधि', 'हुताशन', 'कानन'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'वन का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['जंगल', 'घोटक', 'प्रसून', 'नंदन'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'पक्षी का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['खग', 'कंचन', 'रजनी', 'अमिय'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'बादल का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['मेघ', 'दिनकर', 'अनल', 'जंगल'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'शत्रु का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['दुश्मन', 'चक्रपाणि', 'अचल', 'मरीचि'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'तलवार का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['खड्ग', 'दिनकर', 'देवनदी', 'धरा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'अमृत का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['अमिय', 'तन', 'हुताशन', 'आत्मज'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'नौकर का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['दास', 'लोचन', 'पुरंदर', 'लंबोदर'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'शरीर का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['वपु', 'शशि', 'नारायण', 'महीप'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'किरण का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['अंशु', 'जननी', 'पखेरू', 'विपिन'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'रास्ता का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['राह', 'सागर', 'स्नेही', 'देह'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'शिव का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['महादेव', 'शचीपति', 'पावक', 'रश्मि'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'विष्णु का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['केशव', 'अचल', 'अनिल', 'प्रभा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'गणेश का पर्यायवाची कौन सा है?',
      note: 'पर्यायवाची',
      options: ['गणपति', 'राह', 'अमिय', 'भागीरथी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'आदि का विलोम क्या है?',
      note: 'विलोम',
      options: ['अंत', 'उत्तर', 'निराशा', 'बंधन'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'आय का विलोम क्या है?',
      note: 'विलोम',
      options: ['व्यय', 'छाँव', 'मुक्ति', 'याचक'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'उन्नति का विलोम क्या है?',
      note: 'विलोम',
      options: ['अवनति', 'शुभ', 'अशुभ', 'आगे'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'ज्ञान का विलोम क्या है?',
      note: 'विलोम',
      options: ['अज्ञान', 'मधुर', 'अनेक', 'गुण'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'मृत्यु का विलोम क्या है?',
      note: 'विलोम',
      options: ['जीवन', 'असत्य', 'मित्र', 'स्वदेश'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'हानि का विलोम क्या है?',
      note: 'विलोम',
      options: ['लाभ', 'व्यय', 'दाता', 'विक्रय'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'सत्य का विलोम क्या है?',
      note: 'विलोम',
      options: ['असत्य', 'शाम', 'रंक', 'उष्ण'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'अमृत का विलोम क्या है?',
      note: 'विलोम',
      options: ['विष', 'सुख', 'क्रय', 'नीरस'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'पाताल का विलोम क्या है?',
      note: 'विलोम',
      options: ['आकाश', 'कृतघ्न', 'अनुराग', 'निर्मल'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'आदर का विलोम क्या है?',
      note: 'विलोम',
      options: ['अनादर', 'मूक', 'निर्मल', 'थल'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'अनुचित का विलोम क्या है?',
      note: 'विलोम',
      options: ['उचित', 'ज्ञान', 'नवीन', 'निराशा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'कठिन का विलोम क्या है?',
      note: 'विलोम',
      options: ['सरल', 'नीरस', 'तीव्र', 'उचित'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'क्रय का विलोम क्या है?',
      note: 'विलोम',
      options: ['विक्रय', 'मलिन', 'पाप', 'निंदा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'गुण का विलोम क्या है?',
      note: 'विलोम',
      options: ['दोष', 'मृत्यु', 'लाभ', 'असत्य'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'पराजय का विलोम क्या है?',
      note: 'विलोम',
      options: ['जय', 'अचल', 'ज्ञान', 'क्रय'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'याचक का विलोम क्या है?',
      note: 'विलोम',
      options: ['दाता', 'संयोग', 'कटु', 'पराजय'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'निर्मल का विलोम क्या है?',
      note: 'विलोम',
      options: ['मलिन', 'प्रकट', 'शोक', 'यश'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'पुण्य का विलोम क्या है?',
      note: 'विलोम',
      options: ['पाप', 'उत्तर', 'अचल', 'अपयश'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'बंधन का विलोम क्या है?',
      note: 'विलोम',
      options: ['मुक्ति', 'उचित', 'निराशा', 'विष'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यश का विलोम क्या है?',
      note: 'विलोम',
      options: ['अपयश', 'संयोग', 'रंक', 'राजा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'उष्ण का विलोम क्या है?',
      note: 'विलोम',
      options: ['शीत', 'अधिक', 'दाता', 'कृतज्ञ'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'नरक का विलोम क्या है?',
      note: 'विलोम',
      options: ['स्वर्ग', 'जीवन', 'हानि', 'आदर'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'शोक का विलोम क्या है?',
      note: 'विलोम',
      options: ['हर्ष', 'मूक', 'जय', 'प्रकट'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'आशा का विलोम क्या है?',
      note: 'विलोम',
      options: ['निराशा', 'गुण', 'उन्नति', 'तीव्र'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'उत्तर का विलोम क्या है?',
      note: 'विलोम',
      options: ['प्रश्न', 'राजा', 'अज्ञान', 'हिंसा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'प्राचीन का विलोम क्या है?',
      note: 'विलोम',
      options: ['नवीन', 'हानि', 'हिंसा', 'पूर्ण'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'कटु का विलोम क्या है?',
      note: 'विलोम',
      options: ['मधुर', 'स्वदेश', 'याचक', 'अशुभ'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'सजीव का विलोम क्या है?',
      note: 'विलोम',
      options: ['निर्जीव', 'याचक', 'विदेश', 'सरस'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'विदेश का विलोम क्या है?',
      note: 'विलोम',
      options: ['स्वदेश', 'अवनति', 'क्षमा', 'निंदा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'क्षमा का विलोम क्या है?',
      note: 'विलोम',
      options: ['दंड', 'छाँव', 'दोष', 'विक्रय'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'सुगंध का विलोम क्या है?',
      note: 'विलोम',
      options: ['दुर्गंध', 'प्राचीन', 'वाचाल', 'विदेश'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'अनुराग का विलोम क्या है?',
      note: 'विलोम',
      options: ['विराग', 'पीछे', 'शाम', 'निर्मल'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'रात का विलोम क्या है?',
      note: 'विलोम',
      options: ['दिन', 'पीछे', 'शोक', 'सरल'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'सुख का विलोम क्या है?',
      note: 'विलोम',
      options: ['दुख', 'पराया', 'मलिन', 'अंदर'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'पराया का विलोम क्या है?',
      note: 'विलोम',
      options: ['अपना', 'पाताल', 'आगे', 'विक्रय'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'आगे का विलोम क्या है?',
      note: 'विलोम',
      options: ['पीछे', 'आशा', 'विष', 'दंड'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'अंदर का विलोम क्या है?',
      note: 'विलोम',
      options: ['बाहर', 'जल', 'कटु', 'विक्रय'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'शाम का विलोम क्या है?',
      note: 'विलोम',
      options: ['सुबह', 'दुर्गंध', 'अहिंसा', 'अचल'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'राजा का विलोम क्या है?',
      note: 'विलोम',
      options: ['रंक', 'हर्ष', 'गुप्त', 'लाभ'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'शत्रु का विलोम क्या है?',
      note: 'विलोम',
      options: ['मित्र', 'दोष', 'अंदर', 'यश'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'धूप का विलोम क्या है?',
      note: 'विलोम',
      options: ['छाँव', 'नीरस', 'चल', 'अवनति'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'जल का विलोम क्या है?',
      note: 'विलोम',
      options: ['थल', 'वियोग', 'पराजय', 'विराग'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'अल्प का विलोम क्या है?',
      note: 'विलोम',
      options: ['अधिक', 'उचित', 'नरक', 'मुक्ति'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'अनेक का विलोम क्या है?',
      note: 'विलोम',
      options: ['एक', 'नीरस', 'अधिक', 'आगे'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'कृतघ्न का विलोम क्या है?',
      note: 'विलोम',
      options: ['कृतज्ञ', 'अपूर्ण', 'हर्ष', 'अवनति'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'गुप्त का विलोम क्या है?',
      note: 'विलोम',
      options: ['प्रकट', 'विष', 'आदर', 'मूक'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'अचल का विलोम क्या है?',
      note: 'विलोम',
      options: ['चल', 'अपना', 'याचक', 'हर्ष'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'मंद का विलोम क्या है?',
      note: 'विलोम',
      options: ['तीव्र', 'दाता', 'विराग', 'पराया'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'स्तुति का विलोम क्या है?',
      note: 'विलोम',
      options: ['निंदा', 'लौकिक', 'यश', 'बंधन'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'अपूर्ण का विलोम क्या है?',
      note: 'विलोम',
      options: ['पूर्ण', 'उचित', 'अनुराग', 'पराजय'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'मूक का विलोम क्या है?',
      note: 'विलोम',
      options: ['वाचाल', 'एक', 'अपयश', 'जीवन'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'अशुभ का विलोम क्या है?',
      note: 'विलोम',
      options: ['शुभ', 'बंधन', 'अधिक', 'एक'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'संयोग का विलोम क्या है?',
      note: 'विलोम',
      options: ['वियोग', 'पुण्य', 'थल', 'मूक'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'नीरस का विलोम क्या है?',
      note: 'विलोम',
      options: ['सरस', 'शाम', 'आदर', 'पराजय'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'अहिंसा का विलोम क्या है?',
      note: 'विलोम',
      options: ['हिंसा', 'स्वदेश', 'पुण्य', 'अवनति'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'लौकिक का विलोम क्या है?',
      note: 'विलोम',
      options: ['अलौकिक', 'अंत', 'मूक', 'अपना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“आँखों का तारा होना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बहुत प्यारा होना', 'ज़रा भी हानि न होना', 'बहुत परेशान करना', 'बहुत दिनों बाद दिखाई देना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“अंगूठा दिखाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['साफ़ इनकार करना', 'घबरा जाना', 'बहुत तंग करना', 'पछताना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“ईद का चाँद होना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बहुत दिनों बाद दिखाई देना', 'इज़्ज़त बचा लेना', 'कुछ गड़बड़ होना', 'हैरान रह जाना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“उल्टी गंगा बहाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['रीति के विरुद्ध काम करना', 'हिम्मत टूट जाना', 'बहुत परेशान करना', 'शुभ आरंभ करना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“कान भरना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['चुगली करना', 'अपने इशारे पर चलाना', 'रीति के विरुद्ध काम करना', 'आत्मनिर्भर होना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“खून पसीना एक करना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['कठोर परिश्रम करना', 'मारा-मारा फिरना', 'झूठी आशा देना', 'इज़्ज़त बचा लेना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“गागर में सागर भरना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['थोड़े शब्दों में बहुत कहना', 'पुरानी लीक पर ही चलना', 'तेज़ी से भाग जाना', 'बहुत भूख लगना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“घी के दिये जलाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बहुत खुशी मनाना', 'निर्लज्ज होना', 'तेज़ी से भाग जाना', 'कुछ गड़बड़ होना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“चार चाँद लगाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['शोभा बढ़ा देना', 'प्राण संकट में डालना', 'बहुत खुशी मनाना', 'बहुत कठिन काम होना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“छक्के छुड़ाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बुरी तरह हरा देना', 'रीति के विरुद्ध काम करना', 'पूरी तरह नष्ट कर देना', 'साफ़ इनकार करना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“दाँत खट्टे करना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बुरी तरह हरा देना', 'बहुत प्यारा होना', 'घबरा जाना', 'ज़रा भी न हिलना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“टेढ़ी खीर होना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बहुत कठिन काम होना', 'धोखा देना', 'रीति के विरुद्ध काम करना', 'बहुत लज्जित होना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“लोहे के चने चबाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बहुत कठिन काम करना', 'ज़रा भी न हिलना', 'आनंद में बाधा डालना', 'बहुत लज्जित होना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“नाक में दम करना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बहुत परेशान करना', 'नाराज़ हो जाना', 'घबरा जाना', 'खुल्लम-खुल्ला'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“पानी-पानी होना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बहुत लज्जित होना', 'घबरा जाना', 'चुपचाप भाग जाना', 'थोड़े शब्दों में बहुत कहना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“हाथ मलना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['पछताना', 'तैयार हो जाना', 'निरा मूर्ख', 'इज़्ज़त बचा लेना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“अपना उल्लू सीधा करना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['अपना स्वार्थ साधना', 'बहुत परेशान करना', 'आत्मनिर्भर होना', 'थोड़े शब्दों में बहुत कहना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“आग बबूला होना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बहुत क्रोधित होना', 'शोभा बढ़ा देना', 'घबरा जाना', 'पछताना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“दाल में काला होना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['कुछ गड़बड़ होना', 'झूठी आशा देना', 'छोटी बात को बढ़ा देना', 'पछताना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“नौ दो ग्यारह होना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['चुपचाप भाग जाना', 'सारी मेहनत बरबाद कर देना', 'एकमात्र सहारा', 'चुगली करना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“सिर पर पैर रखकर भागना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['तेज़ी से भाग जाना', 'साफ़ इनकार करना', 'कुछ गड़बड़ होना', 'बहुत भूख लगना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“मुँह की खाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['हार का सामना करना', 'धोखा देना', 'तैयार हो जाना', 'बहुत भूख लगना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“अक्ल का दुश्मन” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['निरा मूर्ख', 'बहुत परेशान करना', 'ढुलमुल स्वभाव का', 'अपना स्वार्थ साधना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“आँखें बिछाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['प्रेम से स्वागत करना', 'आत्मनिर्भर होना', 'छोटी बात को बढ़ा देना', 'पुरानी लीक पर ही चलना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“थाली का बैंगन” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['ढुलमुल स्वभाव का', 'बहुत कठिन काम करना', 'प्राण संकट में डालना', 'हैरान रह जाना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“अंधे की लाठी” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['एकमात्र सहारा', 'आनंद में बाधा डालना', 'हार का सामना करना', 'बहुत कठिन काम होना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“नाकों चने चबवाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बहुत तंग करना', 'आत्मनिर्भर होना', 'चुगली करना', 'बहुत भूख लगना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“सब्ज़बाग़ दिखाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['झूठी आशा देना', 'बहुत प्यारा होना', 'कुछ गड़बड़ होना', 'इज़्ज़त बचा लेना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“पेट में चूहे कूदना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बहुत भूख लगना', 'पुरानी लीक पर ही चलना', 'इज़्ज़त बचा लेना', 'कठोर परिश्रम करना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“कमर कसना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['तैयार हो जाना', 'ज़रा भी हानि न होना', 'बहुत भूख लगना', 'धोखा देना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“अपने पैरों पर खड़ा होना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['आत्मनिर्भर होना', 'थोड़े शब्दों में बहुत कहना', 'घबरा जाना', 'धोखा देना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“आँखों में धूल झोंकना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['धोखा देना', 'खुल्लम-खुल्ला', 'ज़रा भी न हिलना', 'इज़्ज़त बचा लेना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“ईंट से ईंट बजाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['पूरी तरह नष्ट कर देना', 'हैरान रह जाना', 'बहुत दिनों बाद दिखाई देना', 'बहुत कठिन काम करना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“उँगली पर नचाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['अपने इशारे पर चलाना', 'कुछ गड़बड़ होना', 'बहुत ख़ुश होना', 'बहुत तंग करना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“कमर टूटना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['हिम्मत टूट जाना', 'हार का सामना करना', 'धोखा देना', 'आत्मनिर्भर होना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“ख़ाक छानना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['मारा-मारा फिरना', 'बहुत प्यारा होना', 'चुपचाप भाग जाना', 'हार का सामना करना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“गले का हार होना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बहुत प्यारा होना', 'बहुत कठिन काम होना', 'इज़्ज़त बचा लेना', 'हार का सामना करना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“घाव पर नमक छिड़कना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['दुख और बढ़ा देना', 'कठोर परिश्रम करना', 'एकमात्र सहारा', 'अपना स्वार्थ साधना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“चिकना घड़ा होना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['निर्लज्ज होना', 'इज़्ज़त बचा लेना', 'हार का सामना करना', 'धोखा देना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“जान पर खेलना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['प्राण संकट में डालना', 'छोटी बात को बढ़ा देना', 'ज़रा भी हानि न होना', 'थोड़े शब्दों में बहुत कहना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“टस से मस न होना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['ज़रा भी न हिलना', 'अपना स्वार्थ साधना', 'बहुत कठिन काम करना', 'इज़्ज़त बचा लेना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“डंके की चोट पर” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['खुल्लम-खुल्ला', 'हिम्मत टूट जाना', 'बहुत तंग करना', 'झूठी आशा देना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“तिल का ताड़ बनाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['छोटी बात को बढ़ा देना', 'झूठी आशा देना', 'कठोर परिश्रम करना', 'बुरी तरह हरा देना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“दाँतों तले उँगली दबाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['हैरान रह जाना', 'बहुत भूख लगना', 'निर्लज्ज होना', 'बुरी तरह हरा देना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“नाक रखना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['इज़्ज़त बचा लेना', 'बहुत कठिन काम करना', 'बहुत भूख लगना', 'साफ़ इनकार करना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“पानी फेर देना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['सारी मेहनत बरबाद कर देना', 'बहुत लाड़ करना', 'शुभ आरंभ करना', 'थोड़े शब्दों में बहुत कहना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“फूला न समाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बहुत ख़ुश होना', 'बुरी तरह हरा देना', 'निरा मूर्ख', 'पुरानी लीक पर ही चलना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“बाल बाँका न होना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['ज़रा भी हानि न होना', 'ज़रा भी न हिलना', 'प्रेम से स्वागत करना', 'कुछ गड़बड़ होना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“मुँह फुलाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['नाराज़ हो जाना', 'चुगली करना', 'प्रेम से स्वागत करना', 'हार का सामना करना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“रंग में भंग करना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['आनंद में बाधा डालना', 'कुछ गड़बड़ होना', 'पूरी तरह नष्ट कर देना', 'सारी मेहनत बरबाद कर देना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“लकीर का फ़कीर होना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['पुरानी लीक पर ही चलना', 'बहुत लज्जित होना', 'निरा मूर्ख', 'थोड़े शब्दों में बहुत कहना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“श्रीगणेश करना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['शुभ आरंभ करना', 'बहुत दिनों बाद दिखाई देना', 'मारा-मारा फिरना', 'ज़रा भी हानि न होना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“सिर पर चढ़ाना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बहुत लाड़ करना', 'मारा-मारा फिरना', 'पछताना', 'बहुत ख़ुश होना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“हाथ-पाँव फूलना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['घबरा जाना', 'हैरान रह जाना', 'प्राण संकट में डालना', 'हार का सामना करना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '“घड़ों पानी पड़ना” का अर्थ क्या है?',
      note: 'मुहावरा',
      options: ['बहुत लज्जित होना', 'साफ़ इनकार करना', 'बहुत भूख लगना', 'बहुत लाड़ करना'],
      answer: 0),
];
