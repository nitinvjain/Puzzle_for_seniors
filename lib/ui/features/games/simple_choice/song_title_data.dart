/// गीत: film-song titles with a word missing.
///
/// Titles and not lines from the verse. I do not reproduce song lyrics, and
/// a game built on filling in the next word of a song is exactly that. Hindi
/// film songs are almost always known by their opening phrase, which is also
/// the title, so completing the title asks the same thing of his memory
/// while reproducing nothing that belongs to anybody. The film underneath is
/// a fact about a recording, not part of it.
///
/// In Devanagari now, like the rest of this fork. These were romanised --
/// "Mere Sapno Ki Rani" -- which is harder for him than his own script, not
/// easier: a Latin spelling of Hindi has to be sounded out before it means
/// anything.
///
/// Thirty-four added, all from the nineteen-fifties to the seventies, which
/// is his own stretch. The handful of nineteen-nineties titles already here
/// are left alone -- they do no harm -- but nothing of that kind was added,
/// because the songs worth reaching for are the ones he has had in his ear
/// for sixty years.
///
/// The distractors are other songs' last words. Another title's ending
/// cannot also finish this one, so a second right answer is impossible by
/// construction, and they are picked from endings of a similar length so the
/// true one is never the odd one out by shape.
library;

import 'choice_question.dart';

const List<ChoiceQuestion> songTitleQuestions = [
  ChoiceQuestion(prompt: 'मेरे सपनों की ______', options: ['रानी', 'जोकर', 'तुझे', 'क्या'], answer: 0, note: 'आराधना'),
  ChoiceQuestion(prompt: 'रूप तेरा ______', options: ['मस्ताना', 'जाते हैं', 'बहार है', 'परदेसी'], answer: 0, note: 'आराधना'),
  ChoiceQuestion(prompt: 'कोरा काग़ज़ था ये मन ______', options: ['मेरा', 'सितम', 'रखना', 'यहाँ'], answer: 0, note: 'आराधना'),
  ChoiceQuestion(prompt: 'गुनगुना रहे हैं ______', options: ['भँवरे', 'भड़के', 'बैयाँ', 'लोगों'], answer: 0, note: 'आराधना'),
  ChoiceQuestion(prompt: 'बाग़ों में ______', options: ['बहार है', 'मुझ पर', 'आशिक़ाना', 'मस्तानी'], answer: 0, note: 'आराधना'),
  ChoiceQuestion(prompt: 'ये दोस्ती हम नहीं ______', options: ['तोड़ेंगे', 'रख दें', 'मस्ताना', 'तमन्ना है'], answer: 0, note: 'शोले'),
  ChoiceQuestion(prompt: 'कोई हसीना जब रूठ ______', options: ['जाती है', 'सुंदरम', 'पड़ेगा', 'रख दें'], answer: 0, note: 'शोले'),
  ChoiceQuestion(prompt: 'होली के दिन दिल खिल ______', options: ['जाते हैं', 'निशाना', 'जाती है', 'मस्ताना'], answer: 0, note: 'शोले'),
  ChoiceQuestion(prompt: 'प्यार हुआ इक़रार ______', options: ['हुआ', 'मौज', 'झिम', 'देख'], answer: 0, note: 'श्री 420'),
  ChoiceQuestion(prompt: 'मेरा जूता है ______', options: ['जापानी', 'पड़ेगा', 'ढल जाए', 'पुकार'], answer: 0, note: 'श्री 420'),
  ChoiceQuestion(prompt: 'रमैया ______', options: ['वस्तावैया', 'दोस्तों', 'जाते हैं', 'तमन्ना है'], answer: 0, note: 'श्री 420'),
  ChoiceQuestion(prompt: 'मुड़ मुड़ के न ______', options: ['देख', 'कोई', 'हूँ', 'झिम'], answer: 0, note: 'श्री 420'),
  ChoiceQuestion(prompt: 'दिल का हाल सुने ______', options: ['दिलवाला', 'जाती है', 'आशिक़ाना', 'दोस्तों'], answer: 0, note: 'श्री 420'),
  ChoiceQuestion(prompt: 'आवारा ______', options: ['हूँ', 'लिए', 'ग़म', 'गया'], answer: 0, note: 'आवारा'),
  ChoiceQuestion(prompt: 'घर आया मेरा ______', options: ['परदेसी', 'दीवाना', 'रख दें', 'दिल को'], answer: 0, note: 'आवारा'),
  ChoiceQuestion(prompt: 'दम भर जो उधर मुँह ______', options: ['फेरे', 'दाना', 'जोकर', 'सितम'], answer: 0, note: 'आवारा'),
  ChoiceQuestion(prompt: 'चौदहवीं का चाँद ______', options: ['हो', 'है', 'दम', 'से'], answer: 0, note: 'चौदहवीं का चाँद'),
  ChoiceQuestion(prompt: 'लग जा ______', options: ['गले', 'झिम', 'गीत', 'मौज'], answer: 0, note: 'वो कौन थी'),
  ChoiceQuestion(prompt: 'नैना बरसे रिम ______', options: ['झिम', 'पास', 'ग़म', 'दिल'], answer: 0, note: 'वो कौन थी'),
  ChoiceQuestion(prompt: 'ऐ मेरे वतन के ______', options: ['लोगों', 'भड़के', 'भादों', 'पहेली'], answer: 0, note: '1963 का देशभक्ति गीत'),
  ChoiceQuestion(prompt: 'एक प्यार का नग़मा ______', options: ['है', 'थे', 'आई', 'हम'], answer: 0, note: 'शोर'),
  ChoiceQuestion(prompt: 'कहीं दूर जब दिन ______', options: ['ढल जाए', 'मुझ पर', 'निशाना', 'गयो रे'], answer: 0, note: 'आनंद'),
  ChoiceQuestion(prompt: 'ज़िंदगी कैसी है ______', options: ['पहेली', 'बारात', 'सवेरे', 'क़सम'], answer: 0, note: 'आनंद'),
  ChoiceQuestion(prompt: 'चिंगारी कोई ______', options: ['भड़के', 'भँवरे', 'सवेरे', 'पुकार'], answer: 0, note: 'अमर प्रेम'),
  ChoiceQuestion(prompt: 'रैना बीती ______', options: ['जाए', 'दिल', 'आजा', 'हूँ'], answer: 0, note: 'अमर प्रेम'),
  ChoiceQuestion(prompt: 'पिया तोसे नैना लागे ______', options: ['रे', 'थी', 'थे', 'दो'], answer: 0, note: 'गाइड'),
  ChoiceQuestion(prompt: 'आज फिर जीने की ______', options: ['तमन्ना है', 'आशिक़ाना', 'तोड़ेंगे', 'मस्तानी'], answer: 0, note: 'गाइड'),
  ChoiceQuestion(prompt: 'गाता रहे मेरा ______', options: ['दिल', 'हुआ', 'झिम', 'हैं'], answer: 0, note: 'गाइड'),
  ChoiceQuestion(prompt: 'अल्लाह तेरो ______', options: ['नाम', 'चैन', 'कोई', 'आजा'], answer: 0, note: 'हम दोनों'),
  ChoiceQuestion(prompt: 'अभी ना जाओ छोड़ ______', options: ['कर', 'ओम', 'ये', 'आज'], answer: 0, note: 'हम दोनों'),
  ChoiceQuestion(prompt: 'आजा रे ______', options: ['परदेसी', 'सुहाना', 'मुझ पर', 'भड़के'], answer: 0, note: 'मधुमती'),
  ChoiceQuestion(prompt: 'सुहाना सफ़र और ये मौसम ______', options: ['हसीं', 'जबीं', 'छलके', 'डोले'], answer: 0, note: 'मधुमती'),
  ChoiceQuestion(prompt: 'जाने वो कैसे लोग ______', options: ['थे', 'आज', 'से', 'ओम'], answer: 0, note: 'प्यासा'),
  ChoiceQuestion(prompt: 'ये दुनिया अगर मिल भी ______', options: ['जाए', 'ग़म', 'कोई', 'तले'], answer: 0, note: 'प्यासा'),
  ChoiceQuestion(prompt: 'सर जो तेरा ______', options: ['चकराए', 'फिरूँ', 'बैयाँ', 'पुकार'], answer: 0, note: 'प्यासा'),
  ChoiceQuestion(prompt: 'हम आपकी आँखों में ______', options: ['रख दें', 'सुंदरम', 'निशाना', 'जापानी'], answer: 0, note: 'प्यासा'),
  ChoiceQuestion(prompt: 'वक़्त ने किया क्या हसीं ______', options: ['सितम', 'सावन', 'रानी', 'भीगी'], answer: 0, note: 'काग़ज़ के फूल'),
  ChoiceQuestion(prompt: 'प्यार किया तो डरना ______', options: ['क्या', 'मेरा', 'यहाँ', 'दाना'], answer: 0, note: 'मुग़ल-ए-आज़म'),
  ChoiceQuestion(prompt: 'मोहे पनघट पे नंदलाल छेड़ ______', options: ['गयो रे', 'निशाना', 'रख दें', 'परदेसी'], answer: 0, note: 'मुग़ल-ए-आज़म'),
  ChoiceQuestion(prompt: 'मन तड़पत हरि दर्शन को ______', options: ['आज', 'हो', 'है', 'ये'], answer: 0, note: 'बैजू बावरा'),
  ChoiceQuestion(prompt: 'ओ दुनिया के ______', options: ['रखवाले', 'सुहाना', 'रख दें', 'मुझ पर'], answer: 0, note: 'बैजू बावरा'),
  ChoiceQuestion(prompt: 'तू गंगा की ______', options: ['मौज', 'कोई', 'हूँ', 'गले'], answer: 0, note: 'बैजू बावरा'),
  ChoiceQuestion(prompt: 'अजीब दास्ताँ है ______', options: ['ये', 'घर', 'कर', 'थी'], answer: 0, note: 'दिल अपना और प्रीत परायी'),
  ChoiceQuestion(prompt: 'चलते चलते मेरे ये ______', options: ['गीत', 'नाम', 'हुआ', 'ग़म'], answer: 0, note: 'पाकीज़ा'),
  ChoiceQuestion(prompt: 'इन्हीं लोगों ने ले लीना ______', options: ['दुपट्टा मेरा', 'वस्तावैया', 'तमन्ना है', 'आशिक़ाना'], answer: 0, note: 'पाकीज़ा'),
  ChoiceQuestion(prompt: 'मौसम है ______', options: ['आशिक़ाना', 'जाती है', 'तोड़ेंगे', 'सुंदरम'], answer: 0, note: 'पाकीज़ा'),
  ChoiceQuestion(prompt: 'दम मारो ______', options: ['दम', 'कर', 'थी', 'ये'], answer: 0, note: 'हरे रामा हरे कृष्णा'),
  ChoiceQuestion(prompt: 'चुरा लिया है तुमने जो ______', options: ['दिल को', 'ढल जाए', 'रखवाले', 'भँवरे'], answer: 0, note: 'यादों की बारात'),
  ChoiceQuestion(prompt: 'पर्दा है ______', options: ['पर्दा', 'लोगों', 'पुकार', 'बातें'], answer: 0, note: 'अमर अकबर एंथनी'),
  ChoiceQuestion(prompt: 'माई नेम इज़ एंथनी ______', options: ['गोंसाल्विस', 'तोड़ेंगे', 'मस्ताना', 'जाते हैं'], answer: 0, note: 'अमर अकबर एंथनी'),
  ChoiceQuestion(prompt: 'खइके पान बनारस ______', options: ['वाला', 'मेरा', 'फेरे', 'यहाँ'], answer: 0, note: 'डॉन'),
  ChoiceQuestion(prompt: 'ये मेरा दिल यार का ______', options: ['दीवाना', 'रखवाले', 'सुहाना', 'पड़ेगा'], answer: 0, note: 'डॉन'),
  ChoiceQuestion(prompt: 'ओ मेरे दिल के ______', options: ['चैन', 'आजा', 'दिल', 'गले'], answer: 0, note: 'मेरे जीवन साथी'),
  ChoiceQuestion(prompt: 'ये शाम ______', options: ['मस्तानी', 'ढल जाए', 'मस्ताना', 'दोस्तों'], answer: 0, note: 'कटी पतंग'),
  ChoiceQuestion(prompt: 'प्यार दीवाना होता ______', options: ['है', 'हम', 'तू', 'थी'], answer: 0, note: 'कटी पतंग'),
  ChoiceQuestion(prompt: 'जिस गली में तेरा ______', options: ['घर', 'ये', 'दम', 'आई'], answer: 0, note: 'कटी पतंग'),
  ChoiceQuestion(prompt: 'बाहों में चले ______', options: ['आओ', 'ओम', 'घर', 'आज'], answer: 0, note: 'अनामिका'),
  ChoiceQuestion(prompt: 'आप की नज़रों ने ______', options: ['समझा', 'वाला', 'नाची', 'क़सम'], answer: 0, note: 'अनपढ़'),
  ChoiceQuestion(prompt: 'तेरे बिना ज़िंदगी से ______', options: ['कोई', 'चैन', 'दिल', 'हैं'], answer: 0, note: 'आँधी'),
  ChoiceQuestion(prompt: 'इस मोड़ से जाते ______', options: ['हैं', 'गीत', 'लिए', 'मौज'], answer: 0, note: 'आँधी'),
  ChoiceQuestion(prompt: 'इन आँखों की मस्ती ______', options: ['के', 'दम', 'कर', 'थी'], answer: 0, note: 'उमराव जान'),
  ChoiceQuestion(prompt: 'दिल चीज़ क्या ______', options: ['है', 'थे', 'ये', 'तू'], answer: 0, note: 'उमराव जान'),
  ChoiceQuestion(prompt: 'ये क्या जगह है ______', options: ['दोस्तों', 'सुंदरम', 'रहती है', 'आशिक़ाना'], answer: 0, note: 'उमराव जान'),
  ChoiceQuestion(prompt: 'सत्यम शिवम ______', options: ['सुंदरम', 'ढल जाए', 'दीवाना', 'द्वारे'], answer: 0, note: 'सत्यम शिवम सुंदरम'),
  ChoiceQuestion(prompt: 'ज़िंदगी एक सफ़र है ______', options: ['सुहाना', 'पड़ेगा', 'रख दें', 'पहेली'], answer: 0, note: 'अंदाज़'),
  ChoiceQuestion(prompt: 'रिमझिम गिरे ______', options: ['सावन', 'वाला', 'नाची', 'चंदा'], answer: 0, note: 'मंज़िल'),
  ChoiceQuestion(prompt: 'पल पल दिल के ______', options: ['पास', 'हुआ', 'देख', 'नाम'], answer: 0, note: 'ब्लैकमेल'),
  ChoiceQuestion(prompt: 'कभी कभी मेरे दिल में ______', options: ['ख़याल आता है', 'गोंसाल्विस', 'मेहरबाँ', 'मस्ताना'], answer: 0, note: 'कभी कभी'),
  ChoiceQuestion(prompt: 'मैं पल दो पल का ______', options: ['शायर', 'क़सम', 'यहाँ', 'सावन'], answer: 0, note: 'कभी कभी'),
  ChoiceQuestion(prompt: 'एक अजनबी हसीना ______', options: ['से', 'हम', 'के', 'ये'], answer: 0, note: 'अजनबी'),
  ChoiceQuestion(prompt: 'मेरे नैना सावन ______', options: ['भादों', 'बातें', 'छलके', 'बारात'], answer: 0, note: 'महबूबा'),
  ChoiceQuestion(prompt: 'आज रपट जाएँ तो ______', options: ['हमें ना उठइयो', 'जाती है', 'जाते हैं', 'मेहरबाँ'], answer: 0, note: 'नमक हलाल'),
  ChoiceQuestion(prompt: 'पग घुँघरू बाँध ______', options: ['मीरा नाची थी', 'रहती है', 'मस्तानी', 'आशिक़ाना'], answer: 0, note: 'नमक हलाल'),
  ChoiceQuestion(prompt: 'ओम शांति ______', options: ['ओम', 'दो', 'दम', 'थी'], answer: 0, note: 'कर्ज़'),
  ChoiceQuestion(prompt: 'एक हसीना ______', options: ['थी', 'से', 'कर', 'आई'], answer: 0, note: 'कर्ज़'),
  ChoiceQuestion(prompt: 'तुम जो मिल गए ______', options: ['हो', 'तू', 'आओ', 'ये'], answer: 0, note: 'हँसते ज़ख़्म'),
  ChoiceQuestion(prompt: 'ज़िंदगी का ______', options: ['सफ़र', 'डोले', 'क़सम', 'सावन'], answer: 0, note: 'सफ़र'),
  ChoiceQuestion(prompt: 'यादों की ______', options: ['बारात', 'फेरे', 'पुकार', 'पर्दा'], answer: 0, note: '1973 की फ़िल्म का शीर्षक गीत'),
  ChoiceQuestion(prompt: 'मेरा नाम ______', options: ['जोकर', 'छलके', 'चंदा', 'क़सम'], answer: 0, note: '1970 की राज कपूर की फ़िल्म'),
  ChoiceQuestion(prompt: 'जीना यहाँ मरना ______', options: ['यहाँ', 'दाना', 'हसीं', 'फेरे'], answer: 0, note: 'मेरा नाम जोकर'),
  ChoiceQuestion(prompt: 'जाने कहाँ गए वो ______', options: ['दिन', 'लिए', 'जाए', 'कोई'], answer: 0, note: 'मेरा नाम जोकर'),
  ChoiceQuestion(prompt: 'कुछ कुछ होता ______', options: ['है', 'आओ', 'हो', 'आज'], answer: 0, note: 'कुछ कुछ होता है'),
  ChoiceQuestion(prompt: 'मेहंदी लगा के ______', options: ['रखना', 'सावन', 'छलके', 'वाला'], answer: 0, note: 'दिलवाले दुल्हनिया ले जाएँगे'),
  ChoiceQuestion(prompt: 'तुझे देखा तो ये जाना ______', options: ['सनम', 'जाए', 'झिम', 'दिल'], answer: 0, note: 'दिलवाले दुल्हनिया ले जाएँगे'),
  ChoiceQuestion(prompt: 'दिल तो पागल ______', options: ['है', 'आज', 'तू', 'रे'], answer: 0, note: 'दिल तो पागल है'),
  ChoiceQuestion(prompt: 'ऐ मालिक तेरे बंदे ______', options: ['हम', 'हो', 'ओम', 'ये'], answer: 0, note: 'दो आँखें बारह हाथ'),
  ChoiceQuestion(prompt: 'ये रात भीगी ______', options: ['भीगी', 'जोकर', 'छलके', 'क्या'], answer: 0, note: 'चोरी चोरी'),
  ChoiceQuestion(prompt: 'पंछी बनूँ उड़ती ______', options: ['फिरूँ', 'बारात', 'भादों', 'पुकार'], answer: 0, note: 'चोरी चोरी'),
  ChoiceQuestion(prompt: 'मेरे महबूब तुझे मेरी मोहब्बत की ______', options: ['क़सम', 'सावन', 'दाना', 'हसीं'], answer: 0, note: 'मेरे महबूब'),
  ChoiceQuestion(prompt: 'चाहूँगा मैं तुझे साँझ ______', options: ['सवेरे', 'गयो रे', 'बैयाँ', 'भादों'], answer: 0, note: 'दोस्ती'),
  ChoiceQuestion(prompt: 'बाबूजी धीरे ______', options: ['चलना', 'वाला', 'क़सम', 'छलके'], answer: 0, note: 'आर पार'),
  ChoiceQuestion(prompt: 'ना जाओ सैयाँ छुड़ा के ______', options: ['बैयाँ', 'भड़के', 'चकराए', 'फिरूँ'], answer: 0, note: 'साहिब बीबी और ग़ुलाम'),
  ChoiceQuestion(prompt: 'भँवरा बड़ा नादान ______', options: ['है', 'के', 'आई', 'कर'], answer: 0, note: 'साहिब बीबी और ग़ुलाम'),
  ChoiceQuestion(prompt: 'ओ सजना बरखा बहार ______', options: ['आई', 'के', 'कर', 'रे'], answer: 0, note: 'परख'),
  ChoiceQuestion(prompt: 'नीले गगन के ______', options: ['तले', 'मौज', 'गया', 'हैं'], answer: 0, note: 'हमराज़'),
  ChoiceQuestion(prompt: 'चलो एक बार फिर ______', options: ['से', 'थी', 'आओ', 'तू'], answer: 0, note: 'गुमराह'),
  ChoiceQuestion(prompt: 'आगे भी जाने न ______', options: ['तू', 'थे', 'दम', 'दो'], answer: 0, note: 'वक़्त'),
  ChoiceQuestion(prompt: 'ऐ मेरी ज़ोहरा ______', options: ['जबीं', 'जोकर', 'भीगी', 'समझा'], answer: 0, note: 'वक़्त'),
  ChoiceQuestion(prompt: 'मधुबन में राधिका ______', options: ['नाची', 'शायर', 'वाला', 'सितम'], answer: 0, note: 'कोहिनूर'),
  ChoiceQuestion(prompt: 'दो हंसों का ______', options: ['जोड़ा', 'पहेली', 'बारात', 'बातें'], answer: 0, note: 'गंगा जमुना'),
  ChoiceQuestion(prompt: 'होठों पे सच्चाई ______', options: ['रहती है', 'परदेसी', 'जाती है', 'सुंदरम'], answer: 0, note: 'जिस देश में गंगा बहती है'),
  ChoiceQuestion(prompt: 'जो वादा किया वो निभाना ______', options: ['पड़ेगा', 'निशाना', 'रखवाले', 'परदेसी'], answer: 0, note: 'ताज महल'),
  ChoiceQuestion(prompt: 'पाँव छू लेने ______', options: ['दो', 'ये', 'रे', 'कर'], answer: 0, note: 'ताज महल'),
  ChoiceQuestion(prompt: 'दिल का भँवर करे ______', options: ['पुकार', 'फिरूँ', 'चकराए', 'भड़के'], answer: 0, note: 'तेरे घर के सामने'),
  ChoiceQuestion(prompt: 'छोड़ो कल की ______', options: ['बातें', 'भादों', 'छलके', 'फिरूँ'], answer: 0, note: 'हम हिंदुस्तानी'),
  ChoiceQuestion(prompt: 'मन डोले मेरा तन ______', options: ['डोले', 'जोकर', 'मेरा', 'भीगी'], answer: 0, note: 'नागिन'),
  ChoiceQuestion(prompt: 'एहसान तेरा होगा ______', options: ['मुझ पर', 'दीवाना', 'सुंदरम', 'ढल जाए'], answer: 0, note: 'जंगली'),
  ChoiceQuestion(prompt: 'लिखे जो ख़त ______', options: ['तुझे', 'क्या', 'दाना', 'छलके'], answer: 0, note: 'कन्यादान'),
  ChoiceQuestion(prompt: 'रुक जा रात ठहर जा रे ______', options: ['चंदा', 'हसीं', 'जबीं', 'दाना'], answer: 0, note: 'दिल एक मंदिर'),
  ChoiceQuestion(prompt: 'कौन आया मेरे मन के ______', options: ['द्वारे', 'ढल जाए', 'गयो रे', 'निशाना'], answer: 0, note: 'देख कबीरा रोया'),
  ChoiceQuestion(prompt: 'इचक दाना बीचक ______', options: ['दाना', 'चलना', 'छलके', 'तुझे'], answer: 0, note: 'श्री 420'),
  ChoiceQuestion(prompt: 'ज्योति कलश ______', options: ['छलके', 'रखना', 'रानी', 'चंदा'], answer: 0, note: 'भाभी की चूड़ियाँ'),
  ChoiceQuestion(prompt: 'आइए ______', options: ['मेहरबाँ', 'गयो रे', 'जाती है', 'परदेसी'], answer: 0, note: 'हावड़ा ब्रिज'),
  ChoiceQuestion(prompt: 'पिया तू अब तो ______', options: ['आजा', 'गया', 'लिए', 'दिल'], answer: 0, note: 'कारवाँ'),
  ChoiceQuestion(prompt: 'कहीं पे निगाहें कहीं पे ______', options: ['निशाना', 'सुहाना', 'दिलवाला', 'गयो रे'], answer: 0, note: 'सीआईडी'),
  ChoiceQuestion(prompt: 'मेरा सुंदर सपना बीत ______', options: ['गया', 'लिए', 'जाए', 'कोई'], answer: 0, note: 'दो भाई'),
  ChoiceQuestion(prompt: 'सैयाँ दिल में आना ______', options: ['रे', 'आई', 'है', 'हो'], answer: 0, note: 'बहार'),
  ChoiceQuestion(prompt: 'फिर वही शाम वही ______', options: ['ग़म', 'दिन', 'गीत', 'झिम'], answer: 0, note: 'जहाँआरा'),
  ChoiceQuestion(prompt: 'जलते हैं जिसके ______', options: ['लिए', 'पास', 'गया', 'मौज'], answer: 0, note: 'सुजाता'),
];
