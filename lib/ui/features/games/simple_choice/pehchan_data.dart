/// पहचानिए: the things that were in the house, and in the fields.
///
/// Forty-one objects now, up from seventeen. Seventeen was a real fault
/// rather than a small bank: a round is fifteen questions, so he was shown
/// almost the entire bank every single time he played, and the fourth or
/// fifth round was the same round again. At forty-one he gets a different
/// fifteen each time.
///
/// The twenty-four added here cost nothing to draw: they are the wildlife,
/// instruments, crops and tools drawn for the quiz, already rendered and
/// already checked. The same picture now does duty in two games, which is
/// not duplication -- the quiz asks him facts about it, this asks him only
/// to name it, and seeing a thing again in a second place is reinforcement
/// rather than repetition.
///
/// Every question is now labelled with its family -- घर, जीव, वाद्य, फ़सल,
/// औज़ार -- and two of the three distractors come from that same family. A
/// tabla offered against a sickle, a lantern and a cow is not a question, it
/// is a formality; two other instruments beside it make him actually look at
/// the picture. The third distractor comes from elsewhere so that the family
/// label never gives the answer away by itself.
///
/// Every name is the answer to exactly one question, and no name is only
/// ever a wrong one.
library;

import 'choice_question.dart';

const List<ChoiceQuestion> pehchanQuestions = [
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_lantern',
      options: ['लालटेन', 'किताब', 'दवात', 'मोर'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_charkha',
      options: ['चरखा', 'ताला', 'घड़ा', 'फावड़ा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_ghada',
      options: ['घड़ा', 'चाबी', 'तराज़ू', 'हँसिया'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_tarazu',
      options: ['तराज़ू', 'लालटेन', 'किताब', 'गेहूँ'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_slate',
      options: ['स्लेट', 'चश्मा', 'कैंची', 'गाय'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_davat',
      options: ['दवात', 'दीया', 'चाबी', 'फावड़ा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_chhata',
      options: ['छाता', 'रेडियो', 'दवात', 'तबला'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_tala',
      options: ['ताला', 'लालटेन', 'चाबी', 'हँसिया'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_radio',
      options: ['रेडियो', 'चाबी', 'कैंची', 'ऊँट'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_cycle',
      options: ['साइकिल', 'तराज़ू', 'स्लेट', 'कछुआ'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_hookah',
      options: ['हुक्का', 'दीया', 'चरखा', 'ढोलक'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_chabi',
      options: ['चाबी', 'स्लेट', 'हुक्का', 'बाँसुरी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_chashma',
      options: ['चश्मा', 'साइकिल', 'तराज़ू', 'ऊँट'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_diya',
      options: ['दीया', 'चरखा', 'हुक्का', 'नाग'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_kitab',
      options: ['किताब', 'स्लेट', 'घड़ा', 'गन्ना'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_kainchi',
      options: ['कैंची', 'दवात', 'चश्मा', 'गेहूँ'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'wl_peacock',
      options: ['मोर', 'मछली', 'तोता', 'ताला'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'wl_elephant',
      options: ['हाथी', 'नाग', 'मछली', 'चाबी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'wl_camel',
      options: ['ऊँट', 'कछुआ', 'तोता', 'सितार'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'wl_cobra',
      options: ['नाग', 'तोता', 'ऊँट', 'बाँसुरी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'wl_tortoise',
      options: ['कछुआ', 'ऊँट', 'नाग', 'गेहूँ'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'wl_parrot',
      options: ['तोता', 'मोर', 'नाग', 'किताब'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'wl_fish',
      options: ['मछली', 'नाग', 'ऊँट', 'घड़ा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'wl_cow',
      options: ['गाय', 'तोता', 'ऊँट', 'हँसिया'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'वाद्य',
      figure: 'obj_tabla',
      options: ['तबला', 'बाँसुरी', 'सितार', 'तोता'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'वाद्य',
      figure: 'mu_sitar',
      options: ['सितार', 'बाँसुरी', 'मंजीरा', 'घड़ा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'वाद्य',
      figure: 'mu_harmonium',
      options: ['हारमोनियम', 'ढोलक', 'मंजीरा', 'हथौड़ा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'वाद्य',
      figure: 'mu_flute',
      options: ['बाँसुरी', 'हारमोनियम', 'मंजीरा', 'छाता'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'वाद्य',
      figure: 'mu_dholak',
      options: ['ढोलक', 'तबला', 'बाँसुरी', 'कछुआ'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'वाद्य',
      figure: 'mu_shehnai',
      options: ['शहनाई', 'ढोलक', 'बाँसुरी', 'दीया'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'वाद्य',
      figure: 'mu_manjira',
      options: ['मंजीरा', 'हारमोनियम', 'बाँसुरी', 'हाथी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'फ़सल',
      figure: 'cr_sugarcane',
      options: ['गन्ना', 'गेहूँ', 'कपास', 'ताला'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'फ़सल',
      figure: 'cr_wheat',
      options: ['गेहूँ', 'सरसों', 'कपास', 'तोता'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'फ़सल',
      figure: 'cr_maize',
      options: ['मक्का', 'कपास', 'गेहूँ', 'चरखा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'फ़सल',
      figure: 'cr_mustard',
      options: ['सरसों', 'कपास', 'गेहूँ', 'हारमोनियम'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'फ़सल',
      figure: 'cr_cotton',
      options: ['कपास', 'मक्का', 'गेहूँ', 'नाग'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'औज़ार',
      figure: 'tl_sickle',
      options: ['हँसिया', 'हथौड़ा', 'आरी', 'तोता'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'औज़ार',
      figure: 'tl_axe',
      options: ['कुल्हाड़ी', 'हँसिया', 'हथौड़ा', 'शहनाई'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'औज़ार',
      figure: 'tl_hammer',
      options: ['हथौड़ा', 'कुल्हाड़ी', 'आरी', 'हाथी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'औज़ार',
      figure: 'tl_saw',
      options: ['आरी', 'फावड़ा', 'कुल्हाड़ी', 'मक्का'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'औज़ार',
      figure: 'tl_spade',
      options: ['फावड़ा', 'हथौड़ा', 'आरी', 'मछली'],
      answer: 0),
];
