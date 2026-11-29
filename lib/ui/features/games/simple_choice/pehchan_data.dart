/// पहचानिए: the things that were in the house, and in the fields.
///
/// Sixty-two objects now, up from seventeen. Seventeen was a real fault
/// rather than a small bank: a round is fifteen questions, so he was shown
/// almost the entire bank every single time he played, and the fourth or
/// fifth round was the same round again. At forty-one he gets a different
/// fifteen each time.
///
/// They cost nothing to draw: every one is a figure drawn for the quiz,
/// already rendered and already looked at. The newest are his own childhood
/// and his own kitchen -- the kite, the top, the doll, the thali, the lota,
/// the tongs, the rolling pin, the charpai. The same picture now does duty in two games, which is
/// not duplication -- the quiz asks him facts about it, this asks him only
/// to name it, and seeing a thing again in a second place is reinforcement
/// rather than repetition.
///
/// Every question is labelled with its family -- घर, जीव, वाद्य, फ़सल,
/// औज़ार, रसोई, सवारी, खिलौना -- and two of the three distractors come from that same family. A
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
      options: ['लालटेन', 'चाबी', 'चरखा', 'तबला'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_charkha',
      options: ['चरखा', 'तराज़ू', 'दवात', 'हथौड़ा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_ghada',
      options: ['घड़ा', 'लालटेन', 'कुर्सी', 'तवा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_tarazu',
      options: ['तराज़ू', 'चारपाई', 'दीया', 'बेलन'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_slate',
      options: ['स्लेट', 'चरखा', 'घड़ा', 'थाली'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_davat',
      options: ['दवात', 'हुक्का', 'स्लेट', 'गाय'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_chhata',
      options: ['छाता', 'किताब', 'चाबी', 'रिक्शा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_tala',
      options: ['ताला', 'छाता', 'घड़ा', 'मछली'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_radio',
      options: ['रेडियो', 'तराज़ू', 'चाबी', 'उल्लू'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_hookah',
      options: ['हुक्का', 'पंखा', 'दीया', 'मंजीरा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_chabi',
      options: ['चाबी', 'संदूक', 'तराज़ू', 'रेलगाड़ी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_chashma',
      options: ['चश्मा', 'दवात', 'पंखा', 'गन्ना'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_diya',
      options: ['दीया', 'रेडियो', 'चाबी', 'सरसों'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_kitab',
      options: ['किताब', 'संदूक', 'हुक्का', 'बस'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_kainchi',
      options: ['कैंची', 'दीया', 'संदूक', 'कछुआ'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'hm_charpai',
      options: ['चारपाई', 'दीया', 'ताला', 'तबला'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'hm_pankha',
      options: ['पंखा', 'रेडियो', 'चरखा', 'पतंग'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'hm_kursi',
      options: ['कुर्सी', 'कैंची', 'हुक्का', 'मोर'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'hm_sandook',
      options: ['संदूक', 'चाबी', 'रेडियो', 'बस'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'wl_peacock',
      options: ['मोर', 'हाथी', 'उल्लू', 'नाव'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'wl_elephant',
      options: ['हाथी', 'उल्लू', 'मछली', 'थाली'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'wl_camel',
      options: ['ऊँट', 'हाथी', 'मोर', 'हँसिया'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'wl_cobra',
      options: ['नाग', 'गाय', 'मछली', 'ढोलक'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'wl_tortoise',
      options: ['कछुआ', 'उल्लू', 'नाग', 'पंखा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'wl_parrot',
      options: ['तोता', 'गाय', 'कछुआ', 'स्लेट'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'wl_fish',
      options: ['मछली', 'हाथी', 'बत्तख़', 'पंखा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'wl_cow',
      options: ['गाय', 'कबूतर', 'मुर्गा', 'कड़ाही'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'bd_ullu',
      options: ['उल्लू', 'मुर्गा', 'गाय', 'बेलन'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'bd_kabootar',
      options: ['कबूतर', 'मोर', 'उल्लू', 'पतंग'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'bd_murga',
      options: ['मुर्गा', 'तोता', 'मछली', 'लोटा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'bd_batakh',
      options: ['बत्तख़', 'तोता', 'कछुआ', 'चारपाई'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रसोई',
      figure: 'kt_thali',
      options: ['थाली', 'तवा', 'लोटा', 'मुर्गा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रसोई',
      figure: 'kt_lota',
      options: ['लोटा', 'चिमटा', 'कड़ाही', 'हारमोनियम'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रसोई',
      figure: 'kt_kadhai',
      options: ['कड़ाही', 'तवा', 'चिमटा', 'हथौड़ा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रसोई',
      figure: 'kt_tawa',
      options: ['तवा', 'चिमटा', 'कड़ाही', 'सितार'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रसोई',
      figure: 'kt_chimta',
      options: ['चिमटा', 'कड़ाही', 'लोटा', 'मुर्गा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रसोई',
      figure: 'kt_belan',
      options: ['बेलन', 'कड़ाही', 'तवा', 'मुर्गा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'सवारी',
      figure: 'obj_cycle',
      options: ['साइकिल', 'रिक्शा', 'नाव', 'मुर्गा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'सवारी',
      figure: 'vh_naav',
      options: ['नाव', 'रिक्शा', 'बस', 'संदूक'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'सवारी',
      figure: 'vh_railgadi',
      options: ['रेलगाड़ी', 'नाव', 'बस', 'हाथी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'सवारी',
      figure: 'vh_bus',
      options: ['बस', 'रेलगाड़ी', 'साइकिल', 'बाँसुरी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'सवारी',
      figure: 'vh_riksha',
      options: ['रिक्शा', 'रेलगाड़ी', 'साइकिल', 'बाँसुरी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'खिलौना',
      figure: 'ch_patang',
      options: ['पतंग', 'गुड़िया', 'लट्टू', 'हुक्का'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'खिलौना',
      figure: 'ch_lattu',
      options: ['लट्टू', 'गुड़िया', 'पतंग', 'तबला'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'खिलौना',
      figure: 'ch_gudiya',
      options: ['गुड़िया', 'पतंग', 'लट्टू', 'कछुआ'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'वाद्य',
      figure: 'obj_tabla',
      options: ['तबला', 'हारमोनियम', 'शहनाई', 'उल्लू'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'वाद्य',
      figure: 'mu_sitar',
      options: ['सितार', 'ढोलक', 'मंजीरा', 'मछली'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'वाद्य',
      figure: 'mu_harmonium',
      options: ['हारमोनियम', 'शहनाई', 'सितार', 'घड़ा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'वाद्य',
      figure: 'mu_flute',
      options: ['बाँसुरी', 'तबला', 'ढोलक', 'कपास'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'वाद्य',
      figure: 'mu_dholak',
      options: ['ढोलक', 'तबला', 'सितार', 'लोटा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'वाद्य',
      figure: 'mu_shehnai',
      options: ['शहनाई', 'ढोलक', 'सितार', 'दीया'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'वाद्य',
      figure: 'mu_manjira',
      options: ['मंजीरा', 'हारमोनियम', 'ढोलक', 'मुर्गा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'फ़सल',
      figure: 'cr_sugarcane',
      options: ['गन्ना', 'कपास', 'गेहूँ', 'छाता'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'फ़सल',
      figure: 'cr_wheat',
      options: ['गेहूँ', 'गन्ना', 'मक्का', 'गाय'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'फ़सल',
      figure: 'cr_maize',
      options: ['मक्का', 'कपास', 'गेहूँ', 'ताला'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'फ़सल',
      figure: 'cr_mustard',
      options: ['सरसों', 'मक्का', 'गन्ना', 'मुर्गा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'फ़सल',
      figure: 'cr_cotton',
      options: ['कपास', 'सरसों', 'गन्ना', 'शहनाई'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'औज़ार',
      figure: 'tl_sickle',
      options: ['हँसिया', 'फावड़ा', 'आरी', 'चश्मा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'औज़ार',
      figure: 'tl_axe',
      options: ['कुल्हाड़ी', 'हँसिया', 'फावड़ा', 'चरखा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'औज़ार',
      figure: 'tl_hammer',
      options: ['हथौड़ा', 'हँसिया', 'फावड़ा', 'मुर्गा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'औज़ार',
      figure: 'tl_saw',
      options: ['आरी', 'हँसिया', 'कुल्हाड़ी', 'पंखा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'औज़ार',
      figure: 'tl_spade',
      options: ['फावड़ा', 'हँसिया', 'कुल्हाड़ी', 'लोटा'],
      answer: 0),
];
