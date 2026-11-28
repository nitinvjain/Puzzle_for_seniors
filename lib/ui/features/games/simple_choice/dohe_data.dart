/// The dohe, with the last word missing.
///
/// Kabir, Rahim and Tulsidas, learnt by heart in a Hindi-medium schoolroom
/// in the nineteen-forties and fifties and recited ever since. This is the
/// deepest layer of memory the app can reach: older than his teaching,
/// older than Baraut, laid down in childhood and in verse, which is the
/// form memory holds longest of all. A man who cannot say what he had for
/// breakfast will finish these without pausing.
///
/// They are in Devanagari, unlike the kahavat bank next door, which is
/// romanised because it was written before this app had been shown to
/// render Hindi script at all. That is now settled, and these are how he
/// would have read them.
///
/// All three poets are sixteenth and seventeenth century, so the verse is
/// long out of copyright and can be printed whole.
///
/// On variants: these are oral verse, and the same doha is recited slightly
/// differently in different districts and different schoolbooks. The forms
/// here are the commonest printed ones. Where his differs, his is the one
/// that is right for him and the line should simply be changed.
library;

import 'choice_question.dart';

const List<ChoiceQuestion> doheQuestions = [
  // --- Kabir ---------------------------------------------------------------
  ChoiceQuestion(
      prompt: 'बुरा जो देखन मैं चला,\nबुरा न मिलिया कोय।\nजो दिल खोजा आपना,\nमुझसे बुरा न ______',
      options: ['कोय', 'होय', 'सोय', 'जाय'],
      answer: 0,
      note: 'कबीर'),
  ChoiceQuestion(
      prompt: 'दुख में सुमिरन सब करे,\nसुख में करे न कोय।\nजो सुख में सुमिरन करे,\nतो दुख काहे को ______',
      options: ['होय', 'कोय', 'जाय', 'सोय'],
      answer: 0,
      note: 'कबीर'),
  ChoiceQuestion(
      prompt: 'बड़ा हुआ तो क्या हुआ,\nजैसे पेड़ खजूर।\nपंथी को छाया नहीं,\nफल लागे अति ______',
      options: ['दूर', 'क्रूर', 'भरपूर', 'ज़रूर'],
      answer: 0,
      note: 'कबीर'),
  ChoiceQuestion(
      prompt: 'पोथी पढ़ि पढ़ि जग मुआ,\nपंडित भया न कोय।\nढाई आखर प्रेम का,\nपढ़े सो पंडित ______',
      options: ['होय', 'कोय', 'सोय', 'रोय'],
      answer: 0,
      note: 'कबीर'),
  ChoiceQuestion(
      prompt: 'साईं इतना दीजिए,\nजामें कुटुम समाय।\nमैं भी भूखा न रहूँ,\nसाधु न भूखा ______',
      options: ['जाय', 'आय', 'खाय', 'पाय'],
      answer: 0,
      note: 'कबीर'),
  ChoiceQuestion(
      prompt: 'ऐसी वाणी बोलिए,\nमन का आपा खोय।\nऔरन को शीतल करे,\nआपहु शीतल ______',
      options: ['होय', 'कोय', 'जाय', 'सोय'],
      answer: 0,
      note: 'कबीर'),
  ChoiceQuestion(
      prompt: 'धीरे धीरे रे मना,\nधीरे सब कुछ होय।\nमाली सींचे सौ घड़ा,\nऋतु आए फल ______',
      options: ['होय', 'जाय', 'लाय', 'आय'],
      answer: 0,
      note: 'कबीर'),
  ChoiceQuestion(
      prompt: 'काल करे सो आज कर,\nआज करे सो अब।\nपल में परलय होएगी,\nबहुरि करेगा ______',
      options: ['कब', 'सब', 'जब', 'तब'],
      answer: 0,
      note: 'कबीर'),
  ChoiceQuestion(
      prompt: 'गुरु गोविंद दोऊ खड़े,\nकाके लागूँ पाँय।\nबलिहारी गुरु आपने,\nगोविंद दियो ______',
      options: ['बताय', 'जगाय', 'बुलाय', 'सुनाय'],
      answer: 0,
      note: 'कबीर'),
  ChoiceQuestion(
      prompt: 'माला फेरत जुग भया,\nफिरा न मन का फेर।\nकर का मनका डार दे,\nमन का मनका ______',
      options: ['फेर', 'हेर', 'घेर', 'टेर'],
      answer: 0,
      note: 'कबीर'),
  ChoiceQuestion(
      prompt: 'जाति न पूछो साधु की,\nपूछ लीजिए ज्ञान।\nमोल करो तरवार का,\nपड़ा रहन दो ______',
      options: ['म्यान', 'मकान', 'मैदान', 'निशान'],
      answer: 0,
      note: 'कबीर'),
  ChoiceQuestion(
      prompt: 'निंदक नियरे राखिए,\nआँगन कुटी छवाय।\nबिन पानी साबुन बिना,\nनिर्मल करे ______',
      options: ['सुभाय', 'सदाय', 'उपाय', 'बनाय'],
      answer: 0,
      note: 'कबीर'),
  ChoiceQuestion(
      prompt: 'अति का भला न बोलना,\nअति की भली न चूप।\nअति का भला न बरसना,\nअति की भली न ______',
      options: ['धूप', 'रूप', 'कूप', 'भूप'],
      answer: 0,
      note: 'कबीर'),
  ChoiceQuestion(
      prompt: 'जिन खोजा तिन पाइया,\nगहरे पानी पैठ।\nमैं बपुरा बूडन डरा,\nरहा किनारे ______',
      options: ['बैठ', 'ऐंठ', 'पैठ', 'सैंठ'],
      answer: 0,
      note: 'कबीर'),

  // --- Rahim ---------------------------------------------------------------
  ChoiceQuestion(
      prompt: 'रहिमन धागा प्रेम का,\nमत तोड़ो चटकाय।\nटूटे से फिरि ना जुड़े,\nजुड़े गाँठ परि ______',
      options: ['जाय', 'आय', 'भाय', 'पाय'],
      answer: 0,
      note: 'रहीम'),
  ChoiceQuestion(
      prompt: 'रहिमन देखि बड़ेन को,\nलघु न दीजिए डारि।\nजहाँ काम आवे सुई,\nकहा करे ______',
      options: ['तरवारि', 'कटारि', 'सवारि', 'पिटारि'],
      answer: 0,
      note: 'रहीम'),
  ChoiceQuestion(
      prompt: 'रहिमन निज मन की बिथा,\nमन ही राखो गोय।\nसुनि अठिलैहैं लोग सब,\nबाँटि न लैहैं ______',
      options: ['कोय', 'होय', 'सोय', 'रोय'],
      answer: 0,
      note: 'रहीम'),
  ChoiceQuestion(
      prompt: 'बड़े बड़ाई ना करैं,\nबड़ो न बोलैं बोल।\nरहिमन हीरा कब कहै,\nलाख टका मेरो ______',
      options: ['मोल', 'तोल', 'घोल', 'झोल'],
      answer: 0,
      note: 'रहीम'),
  ChoiceQuestion(
      prompt: 'रहिमन पानी राखिये,\nबिनु पानी सब सून।\nपानी गए न ऊबरै,\nमोती मानुष ______',
      options: ['चून', 'खून', 'दून', 'सून'],
      answer: 0,
      note: 'रहीम'),
  ChoiceQuestion(
      prompt: 'तरुवर फल नहिं खात है,\nसरवर पियहि न पान।\nकहि रहीम पर काज हित,\nसंपति सँचहि ______',
      options: ['सुजान', 'मसान', 'निदान', 'विधान'],
      answer: 0,
      note: 'रहीम'),
  ChoiceQuestion(
      prompt: 'जो रहीम उत्तम प्रकृति,\nका करि सकत कुसंग।\nचंदन विष व्यापत नहीं,\nलिपटे रहत ______',
      options: ['भुजंग', 'पतंग', 'मतंग', 'अनंग'],
      answer: 0,
      note: 'रहीम'),
  ChoiceQuestion(
      // Printed both as one word and as two; blanking only the last word
      // sidesteps a variant he would notice.
      prompt: 'रूठे सुजन मनाइए,\nजो रूठे सौ बार।\nरहिमन फिरि फिरि पोइए,\nटूटे मुक्ता ______',
      options: ['हार', 'डोर', 'तार', 'सार'],
      answer: 0,
      note: 'रहीम'),

  // --- Tulsidas ------------------------------------------------------------
  ChoiceQuestion(
      prompt: 'तुलसी मीठे बचन ते,\nसुख उपजत चहुँ ओर।\nवशीकरण इक मंत्र है,\nपरिहरु बचन ______',
      options: ['कठोर', 'अघोर', 'चितचोर', 'निठोर'],
      answer: 0,
      note: 'तुलसीदास'),
  ChoiceQuestion(
      prompt: 'तुलसी साथी विपत्ति के,\nविद्या विनय विवेक।\nसाहस सुकृति सुसत्यव्रत,\nराम भरोसे ______',
      options: ['एक', 'नेक', 'टेक', 'अनेक'],
      answer: 0,
      note: 'तुलसीदास'),
];
