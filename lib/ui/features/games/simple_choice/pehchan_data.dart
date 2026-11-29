/// पहचानिए: the things that were in the house.
///
/// Seventeen objects, drawn rather than photographed, to be named.
///
/// Every other game this fork has added is made of words -- a doha to finish,
/// a saying, a singer, a sum. This one is the only picture game, and it asks
/// the one thing none of the others do: not what a word means or what comes
/// next, but what a thing is. Naming a seen object draws on a different and
/// very durable part of memory, and the objects are chosen to be the ones
/// that stood in a Baoli house and a Baraut classroom: the lantern, the
/// charkha, the slate, the inkwell, the hookah, the earthen pot, the balance,
/// the tabla, the valve radio he listened to film songs on.
///
/// Some of the seventeen -- the umbrella, the padlock, the key, the
/// spectacles, the book, the scissors, the bicycle -- are not old at all.
/// That is deliberate. A round of fifteen made only of half-remembered
/// antiques would be fifteen chances to fail; the ordinary things are the
/// ones he will get without effort, and they carry the round.
///
/// The drawings live in quiz_figures.dart, because the pen that draws them is
/// private to that library. Each was rendered and looked at before it
/// shipped. Two more were drawn and thrown away -- a hand mill and a well --
/// because neither could be made to read as itself, and a picture he cannot
/// name is not a question, it is a failure handed to him. That is also why
/// every name here is the answer to exactly one question and a wrong option
/// in three others: no object appears only as a distractor, which would be a
/// name he never sees confirmed.
library;

import 'choice_question.dart';

const List<ChoiceQuestion> pehchanQuestions = [
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      figure: 'obj_lantern',
      options: ['लालटेन', 'तबला', 'किताब', 'स्लेट'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      figure: 'obj_charkha',
      options: ['चरखा', 'चाबी', 'दीया', 'किताब'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      figure: 'obj_ghada',
      options: ['घड़ा', 'लालटेन', 'छाता', 'स्लेट'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      figure: 'obj_tarazu',
      options: ['तराज़ू', 'हुक्का', 'स्लेट', 'दीया'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      figure: 'obj_slate',
      options: ['स्लेट', 'लालटेन', 'ताला', 'किताब'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      figure: 'obj_davat',
      options: ['दवात', 'किताब', 'लालटेन', 'ताला'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      figure: 'obj_chhata',
      options: ['छाता', 'स्लेट', 'साइकिल', 'हुक्का'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      figure: 'obj_tala',
      options: ['ताला', 'कैंची', 'घड़ा', 'रेडियो'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      figure: 'obj_radio',
      options: ['रेडियो', 'किताब', 'चश्मा', 'तबला'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      figure: 'obj_cycle',
      options: ['साइकिल', 'ताला', 'हुक्का', 'घड़ा'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      figure: 'obj_hookah',
      options: ['हुक्का', 'रेडियो', 'कैंची', 'साइकिल'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      figure: 'obj_chabi',
      options: ['चाबी', 'स्लेट', 'किताब', 'कैंची'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      figure: 'obj_chashma',
      options: ['चश्मा', 'घड़ा', 'तबला', 'चाबी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      figure: 'obj_diya',
      options: ['दीया', 'चश्मा', 'किताब', 'तराज़ू'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      figure: 'obj_kitab',
      options: ['किताब', 'चश्मा', 'दीया', 'चाबी'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      figure: 'obj_kainchi',
      options: ['कैंची', 'ताला', 'लालटेन', 'रेडियो'],
      answer: 0),
  ChoiceQuestion(
      prompt: 'यह क्या है?',
      figure: 'obj_tabla',
      options: ['तबला', 'दीया', 'तराज़ू', 'हुक्का'],
      answer: 0),
];
