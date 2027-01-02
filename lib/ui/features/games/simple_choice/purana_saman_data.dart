/// पुराना सामान: the things that have left the house.
///
/// पहचानिए asks him to name whatever is in front of him -- an animal, a
/// crop, an instrument, a tool. This asks only about what was in an Indian
/// house once and is not in one now: the grinding stone, the hand mill, the
/// primus, the inkpot, the wooden sandals, the pillar box at the corner,
/// the well before there was a tap.
///
/// Sixteen of the drawings are new for this game; the rest were already in
/// the quiz. A picture doing duty in two games is reinforcement rather than
/// repetition -- there he is asked a fact about the thing, here only to
/// know it again.
///
/// Two kinds of question. Thirty ask what a thing is. Twelve ask what it
/// was for, which is a different act of memory and often the easier of the
/// two: a hand that used a silbatta remembers the grinding before it
/// remembers the word.
///
/// Three rules the bank is checked against, each of them a fault found in
/// an earlier game rather than a principle thought up in advance:
///
///   * every wrong answer is somewhere else a right one, so nothing in the
///     list can be eliminated for being unfamiliar rather than wrong;
///   * two of the three distractors come from the same family as the
///     answer, so the picture has to be looked at;
///   * the right answer is the longest of the four no more often than
///     chance, because कक्षा में shipped once where it was the longest in
///     forty-three of forty-five and could be won without reading.
library;

import 'choice_question.dart';

const List<ChoiceQuestion> puranaSamanQuestions = [
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रसोई',
      figure: 'obj_silbatta',
      options: ['बेलन', 'चक्की', 'सिल-बट्टा', 'खड़ाऊँ'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रसोई',
      figure: 'obj_kharal',
      options: ['हमामदस्ता', 'चिमटा', 'हुक्का', 'सिल-बट्टा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रसोई',
      figure: 'obj_primus',
      options: ['सिल-बट्टा', 'चिमटा', 'प्राइमस स्टोव', 'कुल्हड़'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'पहनावा',
      figure: 'obj_khadau',
      options: ['दीया', 'हैंडपंप', 'खड़ाऊँ', 'हमामदस्ता'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रसोई',
      figure: 'obj_kulhad',
      options: ['चक्की', 'कुल्हड़', 'दीया', 'प्राइमस स्टोव'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_bijna',
      options: ['बिजना', 'हुक्का', 'अंगीठी', 'हमामदस्ता'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रसोई',
      figure: 'obj_chakki',
      options: ['हमामदस्ता', 'लोटा', 'चक्की', 'तराज़ू'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_sewing',
      options: ['सिलाई मशीन', 'दीया', 'हैंडपंप', 'चारपाई'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'लिखाई',
      figure: 'obj_typewriter',
      options: ['लोटा', 'तख़्ती', 'दवात', 'टाइपराइटर'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'गाना',
      figure: 'obj_gramophone',
      options: ['फ़ाउंटेन पेन', 'चक्की', 'हँसिया', 'ग्रामोफ़ोन'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_angithi',
      options: ['चरखा', 'चारपाई', 'अंगीठी', 'लोटा'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'लिखाई',
      figure: 'obj_fountain_pen',
      options: ['टाइपराइटर', 'तख़्ती', 'हुक्का', 'फ़ाउंटेन पेन'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'चिट्ठी',
      figure: 'obj_letterbox',
      options: ['चक्की', 'डाकपेटी', 'ग्रामोफ़ोन', 'चरखा'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'पानी',
      figure: 'obj_kuan',
      options: ['कुआँ', 'बिजना', 'हैंडपंप', 'घड़ा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'पानी',
      figure: 'obj_handpump',
      options: ['हैंडपंप', 'घड़ा', 'प्राइमस स्टोव', 'कुआँ'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'तौल',
      figure: 'obj_baat',
      options: ['ग्रामोफ़ोन', 'डाकपेटी', 'बाट', 'तराज़ू'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_lantern',
      options: ['चरखा', 'तख़्ती', 'सिलाई मशीन', 'लालटेन'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_charkha',
      options: ['अंगीठी', 'चरखा', 'प्राइमस स्टोव', 'लालटेन'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'पानी',
      figure: 'obj_ghada',
      options: ['घड़ा', 'अंगीठी', 'हैंडपंप', 'कुआँ'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'तौल',
      figure: 'obj_tarazu',
      options: ['तराज़ू', 'बाट', 'हमामदस्ता', 'हँसिया'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'लिखाई',
      figure: 'obj_slate',
      options: ['टाइपराइटर', 'दवात', 'कुल्हड़', 'तख़्ती'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'लिखाई',
      figure: 'obj_davat',
      options: ['तख़्ती', 'दवात', 'तराज़ू', 'फ़ाउंटेन पेन'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_hookah',
      options: ['हुक्का', 'अंगीठी', 'बिजना', 'सिल-बट्टा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_diya',
      options: ['बाट', 'दीया', 'हुक्का', 'चारपाई'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'hm_sandook',
      options: ['लालटेन', 'संदूक', 'सिल-बट्टा', 'हुक्का'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'hm_charpai',
      options: ['चारपाई', 'दीया', 'लोटा', 'अंगीठी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रसोई',
      figure: 'kt_lota',
      options: ['तख़्ती', 'चिमटा', 'लोटा', 'कुल्हड़'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रसोई',
      figure: 'kt_chimta',
      options: ['चक्की', 'कुल्हड़', 'बेलन', 'चिमटा'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रसोई',
      figure: 'kt_belan',
      options: ['हँसिया', 'लोटा', 'बेलन', 'हमामदस्ता'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'औज़ार',
      figure: 'tl_sickle',
      options: ['बाट', 'हँसिया', 'लोटा', 'चक्की'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'यह किस काम आता था?',
      note: 'पुराना सामान',
      figure: 'obj_silbatta',
      options: ['अनाज भूनने के लिए', 'सूत कातने के लिए', 'कपड़े सुखाने के लिए', 'मसाला पीसने के लिए'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'यह किस काम आता था?',
      note: 'पुराना सामान',
      figure: 'obj_chakki',
      options: ['अनाज पीसने के लिए', 'मसाला भूनने के लिए', 'पानी निकालने के लिए', 'कपड़े सिलने के लिए'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह किस काम आता था?',
      note: 'पुराना सामान',
      figure: 'obj_bijna',
      options: ['पानी भरने के लिए', 'हवा झलने के लिए', 'आग जलाने के लिए', 'धूप रोकने के लिए'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'यह किस काम आता था?',
      note: 'पुराना सामान',
      figure: 'obj_angithi',
      options: ['पानी भरने के लिए', 'अनाज पीसने के लिए', 'कपड़े सिलने के लिए', 'आग सेंकने के लिए'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'यह किस काम आता था?',
      note: 'पुराना सामान',
      figure: 'obj_kulhad',
      options: ['आटा गूँथने के लिए', 'हवा झलने के लिए', 'चाय पीने के लिए', 'सूत कातने के लिए'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'यह किस काम आता था?',
      note: 'पुराना सामान',
      figure: 'obj_khadau',
      options: ['गले में डालने के लिए', 'हाथ में लेने के लिए', 'सिर पर रखने के लिए', 'पैर में पहनने के लिए'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'यह किस काम आता था?',
      note: 'पुराना सामान',
      figure: 'obj_baat',
      options: ['पीसने के लिए', 'नापने के लिए', 'तौलने के लिए', 'गिनने के लिए'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'यह किस काम आता था?',
      note: 'पुराना सामान',
      figure: 'obj_handpump',
      options: ['अनाज पीसने के लिए', 'कपड़े सिलने के लिए', 'हवा भरने के लिए', 'पानी निकालने के लिए'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'यह किस काम आता था?',
      note: 'पुराना सामान',
      figure: 'obj_typewriter',
      options: ['आटा गूँथने के लिए', 'गाना सुनने के लिए', 'छापकर लिखने के लिए', 'कपड़े सिलने के लिए'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'यह किस काम आता था?',
      note: 'पुराना सामान',
      figure: 'obj_gramophone',
      options: ['अनाज पीसने के लिए', 'गाना सुनने के लिए', 'कपड़े सिलने के लिए', 'ख़बर पढ़ने के लिए'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'यह किस काम आता था?',
      note: 'पुराना सामान',
      figure: 'obj_sewing',
      options: ['कपड़े सिलने के लिए', 'सूत कातने के लिए', 'अनाज पीसने के लिए', 'गाना सुनने के लिए'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह किस काम आता था?',
      note: 'पुराना सामान',
      figure: 'obj_davat',
      options: ['तौलने के लिए', 'लिखने के लिए', 'झलने के लिए', 'पीसने के लिए'],
      answer: 1),
];
