/// Who sang it.
///
/// Every other game this fork has added asks him to complete something -- a
/// saying, a doha, a song title. This one asks a different question of the
/// same memory: not what comes next, but whose voice that is. Recognition
/// rather than completion, and it is the ask that survives longest, because
/// a voice is recognised whole rather than reconstructed.
///
/// He listens to old Hindi film songs. This is the one game in the app built
/// on what he already does for pleasure rather than on what he used to do
/// for work.
///
/// Solo renditions only. A duet has no single right answer, and "Kishore and
/// Lata" against four one-name options would be a trick rather than a
/// question.
///
/// The distractors are always the same gender as the answer. Offering Lata
/// Mangeshkar against a Kishore Kumar song narrows four options to two
/// before he has thought about it at all.
///
/// Every name that appears as an option is also, somewhere in here, the
/// answer. A name that is only ever wrong is a tell, and it is the kind a
/// lifelong listener picks up quickly. That is why there are four women and
/// not five: the four female questions therefore always offer the same four
/// names, which is a fair price for not inventing a credit I could not
/// confirm.
///
/// The film under each song is context rather than a clue: it places him in
/// the right decade before he has to reach for anything.
///
/// No lyrics anywhere in here. A title and a credit are facts about a
/// recording, not the recording.
///
/// On accuracy: these are facts he can check against his own ear, so a wrong
/// credit would be obvious to him in a way it would not be to me. Umrao
/// Jaan's three and "Waqt ne kiya" were confirmed against published
/// soundtrack listings; the rest are canonical single-singer attributions.
/// Where one is wrong, his ear is the authority and the line should be
/// changed.
library;

import 'choice_question.dart';

const List<ChoiceQuestion> singerQuestions = [
  ChoiceQuestion(prompt: 'मेरे सपनों की रानी', note: 'आराधना', options: ['किशोर कुमार', 'तलत महमूद', 'मन्ना डे', 'मोहम्मद रफ़ी'], answer: 0),
  ChoiceQuestion(prompt: 'रूप तेरा मस्ताना', note: 'आराधना', options: ['किशोर कुमार', 'हेमंत कुमार', 'मोहम्मद रफ़ी', 'मन्ना डे'], answer: 0),
  ChoiceQuestion(prompt: 'ये शाम मस्तानी', note: 'कटी पतंग', options: ['किशोर कुमार', 'मुकेश', 'हेमंत कुमार', 'महेंद्र कपूर'], answer: 0),
  ChoiceQuestion(prompt: 'ओ मेरे दिल के चैन', note: 'मेरे जीवन साथी', options: ['किशोर कुमार', 'महेंद्र कपूर', 'मन्ना डे', 'मुकेश'], answer: 0),
  ChoiceQuestion(prompt: 'ज़िंदगी एक सफ़र है सुहाना', note: 'अंदाज़', options: ['किशोर कुमार', 'महेंद्र कपूर', 'मन्ना डे', 'हेमंत कुमार'], answer: 0),
  ChoiceQuestion(prompt: 'पल पल दिल के पास', note: 'ब्लैकमेल', options: ['किशोर कुमार', 'हेमंत कुमार', 'मन्ना डे', 'मुकेश'], answer: 0),
  ChoiceQuestion(prompt: 'खइके पान बनारस वाला', note: 'डॉन', options: ['किशोर कुमार', 'मुकेश', 'हेमंत कुमार', 'मोहम्मद रफ़ी'], answer: 0),
  ChoiceQuestion(prompt: 'एक अजनबी हसीना से', note: 'अजनबी', options: ['किशोर कुमार', 'महेंद्र कपूर', 'मोहम्मद रफ़ी', 'मुकेश'], answer: 0),
  ChoiceQuestion(prompt: 'आवारा हूँ', note: 'आवारा', options: ['मुकेश', 'किशोर कुमार', 'हेमंत कुमार', 'मन्ना डे'], answer: 0),
  ChoiceQuestion(prompt: 'मेरा जूता है जापानी', note: 'श्री ४२०', options: ['मुकेश', 'महेंद्र कपूर', 'किशोर कुमार', 'तलत महमूद'], answer: 0),
  ChoiceQuestion(prompt: 'कहीं दूर जब दिन ढल जाए', note: 'आनंद', options: ['मुकेश', 'मोहम्मद रफ़ी', 'तलत महमूद', 'हेमंत कुमार'], answer: 0),
  ChoiceQuestion(prompt: 'सुहाना सफ़र और ये मौसम हसीं', note: 'मधुमती', options: ['मुकेश', 'मोहम्मद रफ़ी', 'मन्ना डे', 'किशोर कुमार'], answer: 0),
  ChoiceQuestion(prompt: 'मैं पल दो पल का शायर हूँ', note: 'कभी कभी', options: ['मुकेश', 'मन्ना डे', 'किशोर कुमार', 'महेंद्र कपूर'], answer: 0),
  ChoiceQuestion(prompt: 'जीना यहाँ मरना यहाँ', note: 'मेरा नाम जोकर', options: ['मुकेश', 'महेंद्र कपूर', 'किशोर कुमार', 'हेमंत कुमार'], answer: 0),
  ChoiceQuestion(prompt: 'चौदहवीं का चाँद हो', note: 'चौदहवीं का चाँद', options: ['मोहम्मद रफ़ी', 'महेंद्र कपूर', 'किशोर कुमार', 'मुकेश'], answer: 0),
  ChoiceQuestion(prompt: 'ये दुनिया अगर मिल भी जाए', note: 'प्यासा', options: ['मोहम्मद रफ़ी', 'तलत महमूद', 'हेमंत कुमार', 'किशोर कुमार'], answer: 0),
  ChoiceQuestion(prompt: 'मन तड़पत हरि दर्शन को आज', note: 'बैजू बावरा', options: ['मोहम्मद रफ़ी', 'तलत महमूद', 'महेंद्र कपूर', 'मुकेश'], answer: 0),
  ChoiceQuestion(prompt: 'ओ दुनिया के रखवाले', note: 'बैजू बावरा', options: ['मोहम्मद रफ़ी', 'महेंद्र कपूर', 'तलत महमूद', 'मुकेश'], answer: 0),
  ChoiceQuestion(prompt: 'पर्दा है पर्दा', note: 'अमर अकबर एंथनी', options: ['मोहम्मद रफ़ी', 'मुकेश', 'मन्ना डे', 'तलत महमूद'], answer: 0),
  ChoiceQuestion(prompt: 'तुम जो मिल गए हो', note: 'हँसते ज़ख़्म', options: ['मोहम्मद रफ़ी', 'मन्ना डे', 'तलत महमूद', 'महेंद्र कपूर'], answer: 0),
  ChoiceQuestion(prompt: 'मधुबन में राधिका नाची रे', note: 'कोहिनूर', options: ['मोहम्मद रफ़ी', 'मुकेश', 'हेमंत कुमार', 'महेंद्र कपूर'], answer: 0),
  ChoiceQuestion(prompt: 'क्या हुआ तेरा वादा', note: 'हम किसी से कम नहीं', options: ['मोहम्मद रफ़ी', 'मुकेश', 'महेंद्र कपूर', 'किशोर कुमार'], answer: 0),
  ChoiceQuestion(prompt: 'ज़िंदगी कैसी है पहेली', note: 'आनंद', options: ['मन्ना डे', 'किशोर कुमार', 'तलत महमूद', 'हेमंत कुमार'], answer: 0),
  ChoiceQuestion(prompt: 'ऐ मेरी ज़ोहरा जबीं', note: 'वक़्त', options: ['मन्ना डे', 'मोहम्मद रफ़ी', 'महेंद्र कपूर', 'मुकेश'], answer: 0),
  ChoiceQuestion(prompt: 'पूछो ना कैसे मैंने रैन बिताई', note: 'मेरी सूरत तेरी आँखें', options: ['मन्ना डे', 'किशोर कुमार', 'मोहम्मद रफ़ी', 'हेमंत कुमार'], answer: 0),
  ChoiceQuestion(prompt: 'जाने वो कैसे लोग थे', note: 'प्यासा', options: ['हेमंत कुमार', 'महेंद्र कपूर', 'मन्ना डे', 'तलत महमूद'], answer: 0),
  ChoiceQuestion(prompt: 'है अपना दिल तो आवारा', note: 'सोलवाँ साल', options: ['हेमंत कुमार', 'तलत महमूद', 'महेंद्र कपूर', 'मुकेश'], answer: 0),
  ChoiceQuestion(prompt: 'जलते हैं जिसके लिए', note: 'सुजाता', options: ['तलत महमूद', 'मुकेश', 'महेंद्र कपूर', 'हेमंत कुमार'], answer: 0),
  ChoiceQuestion(prompt: 'नीले गगन के तले', note: 'हमराज़', options: ['महेंद्र कपूर', 'किशोर कुमार', 'तलत महमूद', 'मुकेश'], answer: 0),
  ChoiceQuestion(prompt: 'चलो एक बार फिर से', note: 'गुमराह', options: ['महेंद्र कपूर', 'हेमंत कुमार', 'मुकेश', 'तलत महमूद'], answer: 0),
  ChoiceQuestion(prompt: 'लग जा गले', note: 'वो कौन थी', options: ['लता मंगेशकर', 'शमशाद बेगम', 'आशा भोंसले', 'गीता दत्त'], answer: 0),
  ChoiceQuestion(prompt: 'ऐ मेरे वतन के लोगों', note: '१९६३ का देशभक्ति गीत', options: ['लता मंगेशकर', 'शमशाद बेगम', 'गीता दत्त', 'आशा भोंसले'], answer: 0),
  ChoiceQuestion(prompt: 'अल्लाह तेरो नाम', note: 'हम दोनों', options: ['लता मंगेशकर', 'गीता दत्त', 'शमशाद बेगम', 'आशा भोंसले'], answer: 0),
  ChoiceQuestion(prompt: 'आजा रे परदेसी', note: 'मधुमती', options: ['लता मंगेशकर', 'गीता दत्त', 'आशा भोंसले', 'शमशाद बेगम'], answer: 0),
  ChoiceQuestion(prompt: 'प्यार किया तो डरना क्या', note: 'मुग़ल-ए-आज़म', options: ['लता मंगेशकर', 'आशा भोंसले', 'गीता दत्त', 'शमशाद बेगम'], answer: 0),
  ChoiceQuestion(prompt: 'अजीब दास्ताँ है ये', note: 'दिल अपना और प्रीत परायी', options: ['लता मंगेशकर', 'आशा भोंसले', 'शमशाद बेगम', 'गीता दत्त'], answer: 0),
  ChoiceQuestion(prompt: 'आप की नज़रों ने समझा', note: 'अनपढ़', options: ['लता मंगेशकर', 'शमशाद बेगम', 'गीता दत्त', 'आशा भोंसले'], answer: 0),
  ChoiceQuestion(prompt: 'आज फिर जीने की तमन्ना है', note: 'गाइड', options: ['लता मंगेशकर', 'गीता दत्त', 'आशा भोंसले', 'शमशाद बेगम'], answer: 0),
  ChoiceQuestion(prompt: 'नैना बरसे रिमझिम', note: 'वो कौन थी', options: ['लता मंगेशकर', 'शमशाद बेगम', 'गीता दत्त', 'आशा भोंसले'], answer: 0),
  ChoiceQuestion(prompt: 'दम मारो दम', note: 'हरे रामा हरे कृष्णा', options: ['आशा भोंसले', 'लता मंगेशकर', 'शमशाद बेगम', 'गीता दत्त'], answer: 0),
  ChoiceQuestion(prompt: 'इन आँखों की मस्ती के', note: 'उमराव जान', options: ['आशा भोंसले', 'लता मंगेशकर', 'शमशाद बेगम', 'गीता दत्त'], answer: 0),
  ChoiceQuestion(prompt: 'दिल चीज़ क्या है', note: 'उमराव जान', options: ['आशा भोंसले', 'गीता दत्त', 'लता मंगेशकर', 'शमशाद बेगम'], answer: 0),
  ChoiceQuestion(prompt: 'ये क्या जगह है दोस्तों', note: 'उमराव जान', options: ['आशा भोंसले', 'शमशाद बेगम', 'लता मंगेशकर', 'गीता दत्त'], answer: 0),
  ChoiceQuestion(prompt: 'आइए मेहरबाँ', note: 'हावड़ा ब्रिज', options: ['आशा भोंसले', 'शमशाद बेगम', 'गीता दत्त', 'लता मंगेशकर'], answer: 0),
  ChoiceQuestion(prompt: 'पिया तू अब तो आजा', note: 'कारवाँ', options: ['आशा भोंसले', 'गीता दत्त', 'शमशाद बेगम', 'लता मंगेशकर'], answer: 0),
  ChoiceQuestion(prompt: 'ये मेरा दिल यार का दीवाना', note: 'डॉन', options: ['आशा भोंसले', 'शमशाद बेगम', 'लता मंगेशकर', 'गीता दत्त'], answer: 0),
  ChoiceQuestion(prompt: 'वक़्त ने किया क्या हसीं सितम', note: 'काग़ज़ के फूल', options: ['गीता दत्त', 'आशा भोंसले', 'लता मंगेशकर', 'शमशाद बेगम'], answer: 0),
  ChoiceQuestion(prompt: 'बाबूजी धीरे चलना', note: 'आर पार', options: ['गीता दत्त', 'शमशाद बेगम', 'लता मंगेशकर', 'आशा भोंसले'], answer: 0),
  ChoiceQuestion(prompt: 'ना जाओ सैयाँ छुड़ा के बैयाँ', note: 'साहिब बीबी और ग़ुलाम', options: ['गीता दत्त', 'शमशाद बेगम', 'लता मंगेशकर', 'आशा भोंसले'], answer: 0),
  ChoiceQuestion(prompt: 'मेरा सुंदर सपना बीत गया', note: 'दो भाई', options: ['गीता दत्त', 'लता मंगेशकर', 'शमशाद बेगम', 'आशा भोंसले'], answer: 0),
  ChoiceQuestion(prompt: 'कहीं पे निगाहें कहीं पे निशाना', note: 'सीआईडी', options: ['शमशाद बेगम', 'गीता दत्त', 'आशा भोंसले', 'लता मंगेशकर'], answer: 0),
  ChoiceQuestion(prompt: 'सैयाँ दिल में आना रे', note: 'बहार', options: ['शमशाद बेगम', 'गीता दत्त', 'लता मंगेशकर', 'आशा भोंसले'], answer: 0),
  ChoiceQuestion(prompt: 'फिर वही शाम वही ग़म', note: 'जहाँआरा', options: ['तलत महमूद', 'मुकेश', 'मन्ना डे', 'महेंद्र कपूर'], answer: 0),

  // --- fifteen more, chosen to keep the spread honest -----------------
  //
  // Solo renditions only, as before: a duet has no single right answer.
  // Picked so no one voice runs away with the game -- the commonest male
  // answer is a third of the men's songs and the commonest female answer
  // under half of the women's, which is roughly what the era looked like.
  ChoiceQuestion(prompt: 'मेरे महबूब तुझे मेरी मोहब्बत की क़सम', note: 'मेरे महबूब', options: ['मोहम्मद रफ़ी', 'महेंद्र कपूर', 'मन्ना डे', 'मुकेश'], answer: 0),
  ChoiceQuestion(prompt: 'चाहूँगा मैं तुझे साँझ सवेरे', note: 'दोस्ती', options: ['मोहम्मद रफ़ी', 'महेंद्र कपूर', 'मुकेश', 'किशोर कुमार'], answer: 0),
  ChoiceQuestion(prompt: 'सर जो तेरा चकराए', note: 'प्यासा', options: ['मोहम्मद रफ़ी', 'मुकेश', 'हेमंत कुमार', 'मन्ना डे'], answer: 0),
  ChoiceQuestion(prompt: 'दिल का भँवर करे पुकार', note: 'तेरे घर के सामने', options: ['मोहम्मद रफ़ी', 'किशोर कुमार', 'तलत महमूद', 'मन्ना डे'], answer: 0),
  ChoiceQuestion(prompt: 'एहसान तेरा होगा मुझ पर', note: 'जंगली', options: ['मोहम्मद रफ़ी', 'किशोर कुमार', 'महेंद्र कपूर', 'हेमंत कुमार'], answer: 0),
  ChoiceQuestion(prompt: 'लिखे जो ख़त तुझे', note: 'कन्यादान', options: ['मोहम्मद रफ़ी', 'मुकेश', 'मन्ना डे', 'किशोर कुमार'], answer: 0),
  ChoiceQuestion(prompt: 'जाने कहाँ गए वो दिन', note: 'मेरा नाम जोकर', options: ['मुकेश', 'मोहम्मद रफ़ी', 'मन्ना डे', 'हेमंत कुमार'], answer: 0),
  ChoiceQuestion(prompt: 'छोड़ो कल की बातें', note: 'हम हिंदुस्तानी', options: ['मुकेश', 'हेमंत कुमार', 'किशोर कुमार', 'मोहम्मद रफ़ी'], answer: 0),
  ChoiceQuestion(prompt: 'होठों पे सच्चाई रहती है', note: 'जिस देश में गंगा बहती है', options: ['मुकेश', 'महेंद्र कपूर', 'मन्ना डे', 'हेमंत कुमार'], answer: 0),
  ChoiceQuestion(prompt: 'दिल का हाल सुने दिलवाला', note: 'श्री 420', options: ['मन्ना डे', 'हेमंत कुमार', 'मोहम्मद रफ़ी', 'मुकेश'], answer: 0),
  ChoiceQuestion(prompt: 'कौन आया मेरे मन के द्वारे', note: 'देख कबीरा रोया', options: ['मन्ना डे', 'किशोर कुमार', 'हेमंत कुमार', 'महेंद्र कपूर'], answer: 0),
  ChoiceQuestion(prompt: 'ऐ मालिक तेरे बंदे हम', note: 'दो आँखें बारह हाथ', options: ['लता मंगेशकर', 'शमशाद बेगम', 'गीता दत्त', 'आशा भोंसले'], answer: 0),
  ChoiceQuestion(prompt: 'ओ सजना बरखा बहार आई', note: 'परख', options: ['लता मंगेशकर', 'शमशाद बेगम', 'गीता दत्त', 'आशा भोंसले'], answer: 0),
  ChoiceQuestion(prompt: 'ज्योति कलश छलके', note: 'भाभी की चूड़ियाँ', options: ['लता मंगेशकर', 'शमशाद बेगम', 'आशा भोंसले', 'गीता दत्त'], answer: 0),
  ChoiceQuestion(prompt: 'आगे भी जाने न तू', note: 'वक़्त', options: ['आशा भोंसले', 'शमशाद बेगम', 'लता मंगेशकर', 'गीता दत्त'], answer: 0),
];
