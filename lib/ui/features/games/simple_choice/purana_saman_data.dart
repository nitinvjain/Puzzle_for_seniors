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
      options: ['चक्की', 'सिल-बट्टा', 'बेलन', 'खड़ाऊँ'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रसोई',
      figure: 'obj_kharal',
      options: ['सिल-बट्टा', 'हुक्का', 'चिमटा', 'हमामदस्ता'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रसोई',
      figure: 'obj_primus',
      options: ['प्राइमस स्टोव', 'सिल-बट्टा', 'कुल्हड़', 'चिमटा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'पहनावा',
      figure: 'obj_khadau',
      options: ['दीया', 'खड़ाऊँ', 'हमामदस्ता', 'हैंडपंप'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रसोई',
      figure: 'obj_kulhad',
      options: ['चक्की', 'कुल्हड़', 'प्राइमस स्टोव', 'दीया'],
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
      options: ['लोटा', 'तराज़ू', 'चक्की', 'हमामदस्ता'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_sewing',
      options: ['हैंडपंप', 'दीया', 'सिलाई मशीन', 'चारपाई'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'लिखाई',
      figure: 'obj_typewriter',
      options: ['दवात', 'टाइपराइटर', 'लोटा', 'तख़्ती'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'गाना',
      figure: 'obj_gramophone',
      options: ['चक्की', 'फ़ाउंटेन पेन', 'ग्रामोफ़ोन', 'हँसिया'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_angithi',
      options: ['चारपाई', 'लोटा', 'चरखा', 'अंगीठी'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'लिखाई',
      figure: 'obj_fountain_pen',
      options: ['हुक्का', 'टाइपराइटर', 'फ़ाउंटेन पेन', 'तख़्ती'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'चिट्ठी',
      figure: 'obj_letterbox',
      options: ['ग्रामोफ़ोन', 'चक्की', 'डाकपेटी', 'चरखा'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'पानी',
      figure: 'obj_kuan',
      options: ['बिजना', 'हैंडपंप', 'कुआँ', 'घड़ा'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'पानी',
      figure: 'obj_handpump',
      options: ['हैंडपंप', 'प्राइमस स्टोव', 'कुआँ', 'घड़ा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'तौल',
      figure: 'obj_baat',
      options: ['ग्रामोफ़ोन', 'बाट', 'डाकपेटी', 'तराज़ू'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_lantern',
      options: ['चरखा', 'लालटेन', 'तख़्ती', 'सिलाई मशीन'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_charkha',
      options: ['अंगीठी', 'लालटेन', 'प्राइमस स्टोव', 'चरखा'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'पानी',
      figure: 'obj_ghada',
      options: ['कुआँ', 'घड़ा', 'अंगीठी', 'हैंडपंप'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'तौल',
      figure: 'obj_tarazu',
      options: ['बाट', 'तराज़ू', 'हँसिया', 'हमामदस्ता'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'लिखाई',
      figure: 'obj_slate',
      options: ['दवात', 'तख़्ती', 'टाइपराइटर', 'कुल्हड़'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'लिखाई',
      figure: 'obj_davat',
      options: ['तराज़ू', 'तख़्ती', 'फ़ाउंटेन पेन', 'दवात'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_hookah',
      options: ['अंगीठी', 'हुक्का', 'सिल-बट्टा', 'बिजना'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_diya',
      options: ['दीया', 'चारपाई', 'बाट', 'हुक्का'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'hm_sandook',
      options: ['संदूक', 'लालटेन', 'सिल-बट्टा', 'हुक्का'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'hm_charpai',
      options: ['दीया', 'अंगीठी', 'लोटा', 'चारपाई'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रसोई',
      figure: 'kt_lota',
      options: ['लोटा', 'तख़्ती', 'चिमटा', 'कुल्हड़'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रसोई',
      figure: 'kt_chimta',
      options: ['बेलन', 'कुल्हड़', 'चक्की', 'चिमटा'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रसोई',
      figure: 'kt_belan',
      options: ['बेलन', 'हमामदस्ता', 'हँसिया', 'लोटा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'औज़ार',
      figure: 'tl_sickle',
      options: ['हँसिया', 'बाट', 'चक्की', 'लोटा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह किस काम आता था?',
      note: 'पुराना सामान',
      figure: 'obj_silbatta',
      options: ['मसाला पीसने के लिए', 'कपड़े सुखाने के लिए', 'अनाज भूनने के लिए', 'सूत कातने के लिए'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह किस काम आता था?',
      note: 'पुराना सामान',
      figure: 'obj_chakki',
      options: ['मसाला भूनने के लिए', 'पानी निकालने के लिए', 'कपड़े सिलने के लिए', 'अनाज पीसने के लिए'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'यह किस काम आता था?',
      note: 'पुराना सामान',
      figure: 'obj_bijna',
      options: ['आग जलाने के लिए', 'पानी भरने के लिए', 'हवा झलने के लिए', 'धूप रोकने के लिए'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'यह किस काम आता था?',
      note: 'पुराना सामान',
      figure: 'obj_angithi',
      options: ['अनाज पीसने के लिए', 'पानी भरने के लिए', 'आग सेंकने के लिए', 'कपड़े सिलने के लिए'],
      answer: 2),
  ChoiceQuestion(
      prompt: 'यह किस काम आता था?',
      note: 'पुराना सामान',
      figure: 'obj_kulhad',
      options: ['चाय पीने के लिए', 'आटा गूँथने के लिए', 'हवा झलने के लिए', 'सूत कातने के लिए'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह किस काम आता था?',
      note: 'पुराना सामान',
      figure: 'obj_khadau',
      options: ['पैर में पहनने के लिए', 'हाथ में लेने के लिए', 'सिर पर रखने के लिए', 'गले में डालने के लिए'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह किस काम आता था?',
      note: 'पुराना सामान',
      figure: 'obj_baat',
      options: ['नापने के लिए', 'तौलने के लिए', 'पीसने के लिए', 'गिनने के लिए'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'यह किस काम आता था?',
      note: 'पुराना सामान',
      figure: 'obj_handpump',
      options: ['अनाज पीसने के लिए', 'हवा भरने के लिए', 'कपड़े सिलने के लिए', 'पानी निकालने के लिए'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'यह किस काम आता था?',
      note: 'पुराना सामान',
      figure: 'obj_typewriter',
      options: ['आटा गूँथने के लिए', 'छापकर लिखने के लिए', 'गाना सुनने के लिए', 'कपड़े सिलने के लिए'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'यह किस काम आता था?',
      note: 'पुराना सामान',
      figure: 'obj_gramophone',
      options: ['कपड़े सिलने के लिए', 'ख़बर पढ़ने के लिए', 'अनाज पीसने के लिए', 'गाना सुनने के लिए'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'यह किस काम आता था?',
      note: 'पुराना सामान',
      figure: 'obj_sewing',
      options: ['गाना सुनने के लिए', 'सूत कातने के लिए', 'अनाज पीसने के लिए', 'कपड़े सिलने के लिए'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'यह किस काम आता था?',
      note: 'पुराना सामान',
      figure: 'obj_davat',
      options: ['झलने के लिए', 'तौलने के लिए', 'पीसने के लिए', 'लिखने के लिए'],
      answer: 3),
];
