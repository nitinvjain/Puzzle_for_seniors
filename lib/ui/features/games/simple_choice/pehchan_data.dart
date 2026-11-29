/// पहचानिए: the things that were in the house, and in the fields.
///
/// Eighty objects now, up from seventeen. Seventeen was a real fault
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
/// औज़ार, रसोई, सवारी, खिलौना, त्योहार, पैसा, पेड़-पौधा -- and two of the three distractors come from that same family. A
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
      options: ['लालटेन', 'चाबी', 'चरखा', 'सूरजमुखी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_charkha',
      options: ['चरखा', 'तराज़ू', 'दवात', 'रिक्शा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_ghada',
      options: ['घड़ा', 'लालटेन', 'कुर्सी', 'बाँसुरी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_tarazu',
      options: ['तराज़ू', 'रेडियो', 'चारपाई', 'नोट'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_slate',
      options: ['स्लेट', 'हुक्का', 'चरखा', 'पतंग'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_davat',
      options: ['दवात', 'घड़ा', 'ताला', 'पिचकारी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_chhata',
      options: ['छाता', 'स्लेट', 'तराज़ू', 'गेंदा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_tala',
      options: ['ताला', 'चाबी', 'दीया', 'नाव'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_radio',
      options: ['रेडियो', 'छाता', 'घड़ा', 'मछली'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_hookah',
      options: ['हुक्का', 'तराज़ू', 'चाबी', 'उल्लू'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_chabi',
      options: ['चाबी', 'पंखा', 'दीया', 'गन्ना'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_chashma',
      options: ['चश्मा', 'कुर्सी', 'तराज़ू', 'पटाखा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_diya',
      options: ['दीया', 'दवात', 'पंखा', 'तवा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_kitab',
      options: ['किताब', 'रेडियो', 'चाबी', 'साइकिल'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'obj_kainchi',
      options: ['कैंची', 'संदूक', 'हुक्का', 'गुल्लक'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'hm_charpai',
      options: ['चारपाई', 'दीया', 'संदूक', 'कछुआ'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'hm_pankha',
      options: ['पंखा', 'दीया', 'ताला', 'सूरजमुखी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'hm_kursi',
      options: ['कुर्सी', 'रेडियो', 'चरखा', 'गुड़िया'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'घर',
      figure: 'hm_sandook',
      options: ['संदूक', 'चश्मा', 'कैंची', 'हथौड़ा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'wl_peacock',
      options: ['मोर', 'तोता', 'बत्तख़', 'चरखा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'wl_elephant',
      options: ['हाथी', 'मछली', 'तोता', 'रिक्शा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'wl_camel',
      options: ['ऊँट', 'कौआ', 'मोर', 'सरसों'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'wl_cobra',
      options: ['नाग', 'तितली', 'गाय', 'फावड़ा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'wl_tortoise',
      options: ['कछुआ', 'मछली', 'तोता', 'किताब'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'wl_parrot',
      options: ['तोता', 'मोर', 'कौआ', 'हारमोनियम'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'wl_fish',
      options: ['मछली', 'तोता', 'मुर्गा', 'कुल्हाड़ी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'wl_cow',
      options: ['गाय', 'नाग', 'कछुआ', 'ढोलक'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'bd_ullu',
      options: ['उल्लू', 'कछुआ', 'हाथी', 'कैंची'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'bd_kabootar',
      options: ['कबूतर', 'हाथी', 'कछुआ', 'बस'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'bd_murga',
      options: ['मुर्गा', 'खरगोश', 'कबूतर', 'कपास'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'bd_batakh',
      options: ['बत्तख़', 'मछली', 'बिल्ली', 'घड़ा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'an_kauwa',
      options: ['कौआ', 'उल्लू', 'गाय', 'रिक्शा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'an_khargosh',
      options: ['खरगोश', 'मछली', 'तोता', 'बस'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'an_billi',
      options: ['बिल्ली', 'कछुआ', 'नाग', 'बस'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'जीव',
      figure: 'an_titli',
      options: ['तितली', 'मुर्गा', 'खरगोश', 'ताला'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'त्योहार',
      figure: 'fs_rakhi',
      options: ['राखी', 'पटाखा', 'तोरण', 'तोता'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'त्योहार',
      figure: 'fs_pichkari',
      options: ['पिचकारी', 'कलश', 'पटाखा', 'चिमटा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'त्योहार',
      figure: 'fs_toran',
      options: ['तोरण', 'पटाखा', 'कलश', 'लोटा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'त्योहार',
      figure: 'fs_kalash',
      options: ['कलश', 'तोरण', 'पटाखा', 'मछली'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'त्योहार',
      figure: 'fs_pataka',
      options: ['पटाखा', 'कलश', 'पिचकारी', 'हारमोनियम'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'पैसा',
      figure: 'mn_gullak',
      options: ['गुल्लक', 'नोट', 'साइकिल', 'उल्लू'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'पैसा',
      figure: 'mn_note',
      options: ['नोट', 'गुल्लक', 'रिक्शा', 'तोरण'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'पेड़-पौधा',
      figure: 'fl_gulab',
      options: ['गुलाब', 'बरगद', 'कमल', 'नोट'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'पेड़-पौधा',
      figure: 'fl_genda',
      options: ['गेंदा', 'सूरजमुखी', 'गुलाब', 'खरगोश'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'पेड़-पौधा',
      figure: 'fl_kamal',
      options: ['कमल', 'गेंदा', 'नारियल का पेड़', 'फावड़ा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'पेड़-पौधा',
      figure: 'fl_surajmukhi',
      options: ['सूरजमुखी', 'नारियल का पेड़', 'गेंदा', 'राखी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'पेड़-पौधा',
      figure: 'tr_nariyal',
      options: ['नारियल का पेड़', 'कमल', 'बरगद', 'कछुआ'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'पेड़-पौधा',
      figure: 'tr_bargad',
      options: ['बरगद', 'कमल', 'तुलसी', 'मुर्गा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'पेड़-पौधा',
      figure: 'tr_tulsi',
      options: ['तुलसी', 'नारियल का पेड़', 'सूरजमुखी', 'तबला'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रसोई',
      figure: 'kt_thali',
      options: ['थाली', 'चिमटा', 'बेलन', 'तोता'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रसोई',
      figure: 'kt_lota',
      options: ['लोटा', 'थाली', 'बेलन', 'पतंग'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रसोई',
      figure: 'kt_kadhai',
      options: ['कड़ाही', 'थाली', 'लोटा', 'गन्ना'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रसोई',
      figure: 'kt_tawa',
      options: ['तवा', 'बेलन', 'लोटा', 'मछली'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रसोई',
      figure: 'kt_chimta',
      options: ['चिमटा', 'कड़ाही', 'तवा', 'रिक्शा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'रसोई',
      figure: 'kt_belan',
      options: ['बेलन', 'थाली', 'चिमटा', 'छाता'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'सवारी',
      figure: 'obj_cycle',
      options: ['साइकिल', 'बस', 'रेलगाड़ी', 'बेलन'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'सवारी',
      figure: 'vh_naav',
      options: ['नाव', 'रिक्शा', 'साइकिल', 'राखी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'सवारी',
      figure: 'vh_railgadi',
      options: ['रेलगाड़ी', 'साइकिल', 'नाव', 'सितार'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'सवारी',
      figure: 'vh_bus',
      options: ['बस', 'साइकिल', 'रेलगाड़ी', 'तबला'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'सवारी',
      figure: 'vh_riksha',
      options: ['रिक्शा', 'नाव', 'साइकिल', 'रेडियो'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'खिलौना',
      figure: 'ch_patang',
      options: ['पतंग', 'लट्टू', 'गुड़िया', 'रेडियो'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'खिलौना',
      figure: 'ch_lattu',
      options: ['लट्टू', 'गुड़िया', 'पतंग', 'राखी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'खिलौना',
      figure: 'ch_gudiya',
      options: ['गुड़िया', 'लट्टू', 'पतंग', 'थाली'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'वाद्य',
      figure: 'obj_tabla',
      options: ['तबला', 'शहनाई', 'हारमोनियम', 'गाय'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'वाद्य',
      figure: 'mu_sitar',
      options: ['सितार', 'बाँसुरी', 'मंजीरा', 'हुक्का'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'वाद्य',
      figure: 'mu_harmonium',
      options: ['हारमोनियम', 'तबला', 'सितार', 'ताला'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'वाद्य',
      figure: 'mu_flute',
      options: ['बाँसुरी', 'ढोलक', 'शहनाई', 'नारियल का पेड़'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'वाद्य',
      figure: 'mu_dholak',
      options: ['ढोलक', 'शहनाई', 'मंजीरा', 'पिचकारी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'वाद्य',
      figure: 'mu_shehnai',
      options: ['शहनाई', 'मंजीरा', 'सितार', 'तराज़ू'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'वाद्य',
      figure: 'mu_manjira',
      options: ['मंजीरा', 'शहनाई', 'सितार', 'बिल्ली'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'फ़सल',
      figure: 'cr_sugarcane',
      options: ['गन्ना', 'सरसों', 'मक्का', 'थाली'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'फ़सल',
      figure: 'cr_wheat',
      options: ['गेहूँ', 'कपास', 'गन्ना', 'सूरजमुखी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'फ़सल',
      figure: 'cr_maize',
      options: ['मक्का', 'सरसों', 'कपास', 'बस'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'फ़सल',
      figure: 'cr_mustard',
      options: ['सरसों', 'कपास', 'मक्का', 'तोरण'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'फ़सल',
      figure: 'cr_cotton',
      options: ['कपास', 'सरसों', 'गन्ना', 'लालटेन'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'औज़ार',
      figure: 'tl_sickle',
      options: ['हँसिया', 'कुल्हाड़ी', 'हथौड़ा', 'खरगोश'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'औज़ार',
      figure: 'tl_axe',
      options: ['कुल्हाड़ी', 'हँसिया', 'फावड़ा', 'तुलसी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'औज़ार',
      figure: 'tl_hammer',
      options: ['हथौड़ा', 'हँसिया', 'आरी', 'सितार'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'औज़ार',
      figure: 'tl_saw',
      options: ['आरी', 'फावड़ा', 'हथौड़ा', 'कौआ'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      note: 'औज़ार',
      figure: 'tl_spade',
      options: ['फावड़ा', 'कुल्हाड़ी', 'आरी', 'लालटेन'],
      answer: 0),
];
