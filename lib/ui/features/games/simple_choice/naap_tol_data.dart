/// नाप-तोल: the weights, measures and money he taught.
///
/// Seer and maund, anna and pie, furlong and gaz, and the metric tables he
/// then had to teach alongside them. A man who spent his working life
/// converting between the two holds these the way other people hold a tune.
///
/// In Devanagari now, like every other game this fork has added. It was the
/// last of the old ones still asking a Hindi-medium lecturer to read his own
/// tables in English.
///
/// Only relations that are fixed everywhere. There is still no bigha here:
/// it is a different size in every second district, and a question whose
/// answer depends on where you are standing is not one he can get right.
///
/// Nothing in this file was typed as a fact. Each unit is given a size in
/// one base unit of its family -- tola, pie, inch, gram, millimetre, square
/// foot, one, minute -- and every answer is computed from those. The
/// compound relations are then true by construction rather than by my
/// assertion: 1 maund is 40 seer and 1 seer is 80 tola, so 1 maund = 3200
/// tola falls out on its own. A generator re-derived all of them afterwards
/// and checked that no two units in a question come from different families.
library;

import 'choice_question.dart';

const List<ChoiceQuestion> naapTolQuestions = [
  ChoiceQuestion(prompt: '1 तोला = कितने मासा?', options: ['12', '14', '6', '24'], answer: 0, note: 'पुराने बाट'),
  ChoiceQuestion(prompt: '1 छटाँक = कितने तोला?', options: ['5', '7', '4', '20'], answer: 0, note: 'पुराने बाट'),
  ChoiceQuestion(prompt: '1 पाव = कितने छटाँक?', options: ['4', '14', '5', '9'], answer: 0, note: 'पुराने बाट'),
  ChoiceQuestion(prompt: '1 सेर = कितने तोला?', options: ['80', '40', '320', '160'], answer: 0, note: 'पुराने बाट'),
  ChoiceQuestion(prompt: '1 सेर = कितने छटाँक?', options: ['16', '17', '8', '18'], answer: 0, note: 'पुराने बाट'),
  ChoiceQuestion(prompt: '1 सेर = कितने पाव?', options: ['4', '8', '16', '9'], answer: 0, note: 'पुराने बाट'),
  ChoiceQuestion(prompt: '1 मन = कितने तोला?', options: ['3200', '3199', '12800', '3202'], answer: 0, note: 'पुराने बाट'),
  ChoiceQuestion(prompt: '1 मन = कितने छटाँक?', options: ['640', '2560', '641', '6400'], answer: 0, note: 'पुराने बाट'),
  ChoiceQuestion(prompt: '1 मन = कितने पाव?', options: ['160', '162', '1600', '159'], answer: 0, note: 'पुराने बाट'),
  ChoiceQuestion(prompt: '1 मन = कितने सेर?', options: ['40', '80', '160', '4'], answer: 0, note: 'पुराने बाट'),
  ChoiceQuestion(prompt: '1 पैसा = कितने पाई?', options: ['3', '9', '1', '2'], answer: 0, note: 'पुराना सिक्का'),
  ChoiceQuestion(prompt: '1 आना = कितने पाई?', options: ['12', '11', '120', '14'], answer: 0, note: 'पुराना सिक्का'),
  ChoiceQuestion(prompt: '1 आना = कितने पैसा?', options: ['4', '8', '3', '14'], answer: 0, note: 'पुराना सिक्का'),
  ChoiceQuestion(prompt: '1 रुपया = कितने पाई?', options: ['192', '768', '190', '384'], answer: 0, note: 'पुराना सिक्का'),
  ChoiceQuestion(prompt: '1 रुपया = कितने पैसा?', options: ['64', '66', '256', '65'], answer: 0, note: 'पुराना सिक्का'),
  ChoiceQuestion(prompt: '1 रुपया = कितने आना?', options: ['16', '14', '21', '160'], answer: 0, note: 'पुराना सिक्का'),
  ChoiceQuestion(prompt: '1 फुट = कितने इंच?', options: ['12', '17', '22', '6'], answer: 0, note: 'लंबाई'),
  ChoiceQuestion(prompt: '1 गज़ = कितने इंच?', options: ['36', '37', '34', '144'], answer: 0, note: 'लंबाई'),
  ChoiceQuestion(prompt: '1 गज़ = कितने फुट?', options: ['3', '13', '30', '6'], answer: 0, note: 'लंबाई'),
  ChoiceQuestion(prompt: '1 चेन = कितने गज़?', options: ['22', '32', '220', '11'], answer: 0, note: 'लंबाई'),
  ChoiceQuestion(prompt: '1 फर्लांग = कितने गज़?', options: ['220', '225', '440', '222'], answer: 0, note: 'लंबाई'),
  ChoiceQuestion(prompt: '1 फर्लांग = कितने चेन?', options: ['10', '9', '40', '5'], answer: 0, note: 'लंबाई'),
  ChoiceQuestion(prompt: '1 मील = कितने गज़?', options: ['1760', '1761', '880', '7040'], answer: 0, note: 'लंबाई'),
  ChoiceQuestion(prompt: '1 मील = कितने चेन?', options: ['80', '78', '81', '320'], answer: 0, note: 'लंबाई'),
  ChoiceQuestion(prompt: '1 मील = कितने फर्लांग?', options: ['8', '18', '16', '7'], answer: 0, note: 'लंबाई'),
  ChoiceQuestion(prompt: '1 किलोग्राम = कितने ग्राम?', options: ['1000', '10000', '1002', '100'], answer: 0, note: 'मीट्रिक भार'),
  ChoiceQuestion(prompt: '1 क्विंटल = कितने किलोग्राम?', options: ['100', '400', '105', '200'], answer: 0, note: 'मीट्रिक भार'),
  ChoiceQuestion(prompt: '1 टन = कितने किलोग्राम?', options: ['1000', '1005', '1002', '4000'], answer: 0, note: 'मीट्रिक भार'),
  ChoiceQuestion(prompt: '1 टन = कितने क्विंटल?', options: ['10', '15', '9', '5'], answer: 0, note: 'मीट्रिक भार'),
  ChoiceQuestion(prompt: '1 सेंटीमीटर = कितने मिलीमीटर?', options: ['10', '5', '20', '40'], answer: 0, note: 'मीट्रिक लंबाई'),
  ChoiceQuestion(prompt: '1 मीटर = कितने मिलीमीटर?', options: ['1000', '999', '1005', '1001'], answer: 0, note: 'मीट्रिक लंबाई'),
  ChoiceQuestion(prompt: '1 मीटर = कितने सेंटीमीटर?', options: ['100', '200', '99', '10'], answer: 0, note: 'मीट्रिक लंबाई'),
  ChoiceQuestion(prompt: '1 किलोमीटर = कितने मीटर?', options: ['1000', '2000', '500', '1005'], answer: 0, note: 'मीट्रिक लंबाई'),
  ChoiceQuestion(prompt: '1 वर्ग गज़ = कितने वर्ग फुट?', options: ['9', '19', '8', '11'], answer: 0, note: 'क्षेत्रफल'),
  ChoiceQuestion(prompt: '1 एकड़ = कितने वर्ग गज़?', options: ['4840', '4842', '4838', '2420'], answer: 0, note: 'क्षेत्रफल'),
  ChoiceQuestion(prompt: '1 दर्जन = कितने इकाई?', options: ['12', '120', '48', '17'], answer: 0, note: 'गिनती'),
  ChoiceQuestion(prompt: '1 कोड़ी = कितने इकाई?', options: ['20', '40', '18', '21'], answer: 0, note: 'गिनती'),
  ChoiceQuestion(prompt: '1 ग्रोस = कितने इकाई?', options: ['144', '142', '145', '146'], answer: 0, note: 'गिनती'),
  ChoiceQuestion(prompt: '1 ग्रोस = कितने दर्जन?', options: ['12', '120', '48', '24'], answer: 0, note: 'गिनती'),
  ChoiceQuestion(prompt: '1 लाख = कितने हज़ार?', options: ['100', '200', '400', '101'], answer: 0, note: 'गिनती'),
  ChoiceQuestion(prompt: '1 करोड़ = कितने हज़ार?', options: ['10000', '9998', '100000', '1000'], answer: 0, note: 'गिनती'),
  ChoiceQuestion(prompt: '1 करोड़ = कितने लाख?', options: ['100', '101', '102', '50'], answer: 0, note: 'गिनती'),
  ChoiceQuestion(prompt: '1 अरब = कितने करोड़?', options: ['100', '105', '102', '200'], answer: 0, note: 'गिनती'),
  ChoiceQuestion(prompt: '1 घंटा = कितने मिनट?', options: ['60', '600', '6', '65'], answer: 0, note: 'समय'),
  ChoiceQuestion(prompt: '1 पहर = कितने घंटा?', options: ['3', '1', '13', '4'], answer: 0, note: 'समय'),
  ChoiceQuestion(prompt: '1 दिन = कितने मिनट?', options: ['1440', '1438', '1445', '720'], answer: 0, note: 'समय'),
  ChoiceQuestion(prompt: '1 दिन = कितने घंटा?', options: ['24', '240', '34', '12'], answer: 0, note: 'समय'),
  ChoiceQuestion(prompt: '1 दिन = कितने पहर?', options: ['8', '13', '16', '6'], answer: 0, note: 'समय'),
  ChoiceQuestion(prompt: '1 सप्ताह = कितने दिन?', options: ['7', '14', '28', '9'], answer: 0, note: 'समय'),
  ChoiceQuestion(prompt: '1 पखवाड़ा = कितने दिन?', options: ['14', '24', '56', '16'], answer: 0, note: 'समय'),
];
