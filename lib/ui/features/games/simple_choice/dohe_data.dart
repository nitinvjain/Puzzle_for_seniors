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

  // --- a second helping ------------------------------------------------
  //
  // Eighteen more. Three were confirmed word for word against printed
  // collections and two of those corrected in the doing -- it is
  // कबीरा रोय after चलती चक्की देख के, not देखि के, and दो पाटन rather than
  // दुइ पाटन; and Rahim's समय दोहा ends का रहीम पछिताए, not पछतात.
  // The rest are the forms printed in the school collections. Where his
  // differs, his is the one that is right and the line should be changed.
  ChoiceQuestion(
      prompt: 'चलती चक्की देख के,\nदिया कबीरा रोय।\nदो पाटन के बीच में,\nसाबुत बचा न ______',
      options: ['कोय', 'होय', 'सोय', 'रोय'],
      answer: 0,
      note: 'कबीर'),
  ChoiceQuestion(
      prompt: 'माटी कहे कुम्हार से,\nतू क्या रौंदे मोय।\nएक दिन ऐसा आएगा,\nमैं रौंदूँगी ______',
      options: ['तोय', 'मोय', 'सोय', 'जोय'],
      answer: 0,
      note: 'कबीर'),
  ChoiceQuestion(
      prompt: 'तिनका कबहुँ न निन्दिए,\nजो पाँवन तर होय।\nकबहुँ उड़ि आँखिन पड़े,\nतो पीर घनेरी ______',
      options: ['होय', 'कोय', 'सोय', 'रोय'],
      answer: 0,
      note: 'कबीर'),
  ChoiceQuestion(
      prompt: 'साधु ऐसा चाहिए,\nजैसा सूप सुभाय।\nसार सार को गहि रहे,\nथोथा देई ______',
      options: ['उड़ाय', 'बुझाय', 'सुनाय', 'बनाय'],
      answer: 0,
      note: 'कबीर'),
  ChoiceQuestion(
      prompt: 'जहाँ दया तहँ धर्म है,\nजहाँ लोभ तहँ पाप।\nजहाँ क्रोध तहँ काल है,\nजहाँ क्षमा तहँ ______',
      options: ['आप', 'ताप', 'माप', 'जाप'],
      answer: 0,
      note: 'कबीर'),
  ChoiceQuestion(
      prompt: 'जब मैं था तब हरि नहीं,\nअब हरि हैं मैं नाहिं।\nसब अँधियारा मिट गया,\nजब दीपक देख्या ______',
      options: ['माहिं', 'नाहिं', 'जाहिं', 'चाहिं'],
      answer: 0,
      note: 'कबीर'),
  ChoiceQuestion(
      prompt: 'कबीरा खड़ा बाज़ार में,\nमाँगे सबकी ख़ैर।\nना काहू से दोस्ती,\nना काहू से ______',
      options: ['बैर', 'फेर', 'गैर', 'सैर'],
      answer: 0,
      note: 'कबीर'),
  ChoiceQuestion(
      prompt: 'लूट सके तो लूट ले,\nराम नाम की लूट।\nपाछे फिरि पछताओगे,\nप्राण जाहिं जब ______',
      options: ['छूट', 'टूट', 'फूट', 'लूट'],
      answer: 0,
      note: 'कबीर'),
  ChoiceQuestion(
      prompt: 'दुर्बल को न सताइए,\nजाकी मोटी हाय।\nमरी खाल की साँस सों,\nलोह भसम ह्वै ______',
      options: ['जाय', 'आय', 'पाय', 'भाय'],
      answer: 0,
      note: 'कबीर'),
  ChoiceQuestion(
      prompt: 'पानी केरा बुदबुदा,\nअस मानुस की जात।\nदेखत ही छिप जाएगा,\nज्यों तारा ______',
      options: ['परभात', 'बरसात', 'मुलाक़ात', 'सौग़ात'],
      answer: 0,
      note: 'कबीर'),
  ChoiceQuestion(
      prompt: 'समय पाय फल होत है,\nसमय पाय झरि जाय।\nसदा रहे नहिं एक सी,\nका रहीम ______',
      options: ['पछिताए', 'मुसकाए', 'बतलाए', 'सरमाए'],
      answer: 0,
      note: 'रहीम'),
  ChoiceQuestion(
      prompt: 'रहिमन विपदा हू भली,\nजो थोरे दिन होय।\nहित अनहित या जगत में,\nजानि परत सब ______',
      options: ['कोय', 'होय', 'सोय', 'रोय'],
      answer: 0,
      note: 'रहीम'),
  ChoiceQuestion(
      prompt: 'जो बड़ेन को लघु कहे,\nनहिं रहीम घटि जाहिं।\nगिरिधर मुरलीधर कहे,\nकछु दुख मानत ______',
      options: ['नाहिं', 'माहिं', 'जाहिं', 'चाहिं'],
      answer: 0,
      note: 'रहीम'),
  ChoiceQuestion(
      prompt: 'खीरा सिर ते काटिए,\nमलियत नमक लगाय।\nरहिमन करुए मुखन को,\nचहियत इहै ______',
      options: ['सजाय', 'बनाय', 'दिखाय', 'छुड़ाय'],
      answer: 0,
      note: 'रहीम'),
  ChoiceQuestion(
      prompt: 'रहिमन चुप ह्वै बैठिए,\nदेखि दिनन के फेर।\nनीके दिन जब आइहैं,\nबनत न लगिहैं ______',
      options: ['देर', 'फेर', 'हेर', 'घेर'],
      answer: 0,
      note: 'रहीम'),
  ChoiceQuestion(
      prompt: 'तुलसी इस संसार में,\nभाँति भाँति के लोग।\nसबसे हिलि मिलि चालिए,\nनदी नाव ______',
      options: ['संजोग', 'सुभोग', 'वियोग', 'प्रयोग'],
      answer: 0,
      note: 'तुलसीदास'),
  ChoiceQuestion(
      prompt: 'आवत ही हरषै नहीं,\nनैनन नहीं सनेह।\nतुलसी तहाँ न जाइए,\nकंचन बरसे ______',
      options: ['मेह', 'गेह', 'देह', 'नेह'],
      answer: 0,
      note: 'तुलसीदास'),
  ChoiceQuestion(
      prompt: 'सचिव बैद गुरु तीनि जौं,\nप्रिय बोलहिं भय आस।\nराज धर्म तन तीनि कर,\nहोइ बेगिहीं ______',
      options: ['नास', 'पास', 'बास', 'त्रास'],
      answer: 0,
      note: 'तुलसीदास'),
];
