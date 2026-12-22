/// अंताक्षरी -- the last letter of one song, the first of the next.
///
/// Not a quiz about film music; this app already has two of those. This is a
/// procedure he has run a thousand times, on train journeys and at weddings
/// and in the back of a car, and an overlearned procedure is the kind of
/// memory this disease takes last. The round is the ritual, not the trivia:
/// he is not being asked who sang it or when it came out, only to do the
/// thing the game has always asked.
///
/// The letter is worked out from the title on the screen rather than stored
/// beside it, so the two cannot drift apart. Matras come off to reach the
/// consonant underneath -- चलते ends in ते and the letter is त -- which is
/// what a room full of people would say.
///
/// A Python twin of [buildAntakshari] ran six thousand rounds before this
/// file existed. It found one fault worth having: the song in the prompt was
/// turning up among its own options, because the filter only excluded songs
/// starting with the wrong letter. Fixed below, and the twin reruns clean.
library;

import 'dart:math';

import 'choice_question.dart';

const List<String> antakshariSongs = [
  'आएगा आनेवाला',
  'आजा सनम मधुर चाँदनी में हम',
  'आओ हुज़ूर तुमको',
  'अजीब दास्ताँ है ये',
  'अभी ना जाओ छोड़ कर',
  'आप की नज़रों ने समझा',
  'इक प्यार का नग़मा है',
  'इंतहा हो गई इंतज़ार की',
  'एक अजनबी हसीना से',
  'ऐ मेरे वतन के लोगों',
  'ऐ मालिक तेरे बंदे हम',
  'ओ सजना बरखा बहार आई',
  'ओ मेरे दिल के चैन',
  'ओ हंसिनी',
  'कभी कभी मेरे दिल में',
  'कहीं दीप जले कहीं दिल',
  'कोई जब राह न पाए',
  'कुछ तो लोग कहेंगे',
  'कजरा मोहब्बत वाला',
  'कोरा काग़ज़ था ये मन मेरा',
  'ख़्वाब हो तुम या कोई हक़ीक़त',
  'गाता रहे मेरा दिल',
  'गुम है किसी के प्यार में',
  'गुनगुना रहे हैं भँवरे',
  'चलते चलते',
  'चौदहवीं का चाँद हो',
  'चुरा लिया है तुमने जो दिल को',
  'चांद सी महबूबा हो मेरी',
  'छोड़ दे सारी दुनिया',
  'जाने कहाँ गए वो दिन',
  'जीना यहाँ मरना यहाँ',
  'जब दीप जले आना',
  'जिंदगी कैसी है पहेली',
  'झूमका गिरा रे',
  'तुम्हीं मेरे मंदिर',
  'तेरे बिना ज़िंदगी से कोई',
  'तेरे मेरे सपने',
  'तेरे घर के सामने',
  'तुझसे नाराज़ नहीं ज़िंदगी',
  'दम भर जो उधर मुँह फेरे',
  'दिल का भँवर करे पुकार',
  'दीवाना हुआ बादल',
  'दोस्त दोस्त ना रहा',
  'दिल तो है दिल',
  'दिलबर दिल से प्यारे',
  'दिल ढूँढता है',
  'नीले गगन के तले',
  'ना तुम हमें जानो',
  'नदिया किनारे',
  'नैन लड़ जइहें',
  'नाम गुम जाएगा',
  'पल पल दिल के पास',
  'प्यार हुआ इक़रार हुआ',
  'परदेसियों से ना अँखियाँ मिलाना',
  'फिर वही रात है',
  'फूलों के रंग से',
  'बहारों फूल बरसाओ',
  'बाबूजी धीरे चलना',
  'बड़े अच्छे लगते हैं',
  'बचपन के दिन भुला ना देना',
  'मन डोले मेरा तन डोले',
  'मेरा जूता है जापानी',
  'मेरे सपनों की रानी',
  'मुझे कितना प्यार है तुमसे',
  'मेरे मेहबूब क़यामत होगी',
  'मेरा नाम चिन चिन चू',
  'मैं शायर तो नहीं',
  'ये रात भीगी भीगी',
  'ये शाम मस्तानी',
  'ये दोस्ती हम नहीं तोड़ेंगे',
  'ये जो मोहब्बत है',
  'याद न जाए बीते दिनों की',
  'रहें ना रहें हम',
  'रोज़ रोज़ आँखों तले',
  'रिमझिम गिरे सावन',
  'रुक जाना नहीं',
  'लग जा गले',
  'लिखे जो ख़त तुझे',
  'वो चाँद खिला',
  'शोला जो भड़के',
  'सुहाना सफ़र और ये मौसम हसीं',
  'सावन का महीना',
  'सौ साल पहले',
  'सत्यम शिवम सुंदरम',
  'हम तुम एक कमरे में बंद हों',
  'होठों पे ऐसी बात',
  'हाल कैसा है जनाब का',
  'हमें तुमसे प्यार कितना',
];

/// Matras, anusvara, chandrabindu, visarga, virama and nukta.
const String _marks = '\u093c\u093e\u093f\u0940\u0941\u0942\u0943'
    '\u0944\u0945\u0946\u0947\u0948\u0949\u094a\u094b\u094c'
    '\u094d\u0901\u0902\u0903';

bool _isDevanagari(String ch) =>
    ch.compareTo('\u0900') >= 0 && ch.compareTo('\u097f') <= 0;

bool _isLetter(String ch) => _isDevanagari(ch) && !_marks.contains(ch);

String? _firstLetter(String title) {
  for (final ch in title.split('')) {
    if (_isLetter(ch)) return ch;
  }
  return null;
}

/// The consonant under the final syllable's marks.
String? _lastLetter(String title) {
  final chars = title.split('');
  for (var i = chars.length - 1; i >= 0; i--) {
    if (_isLetter(chars[i])) return chars[i];
  }
  return null;
}

List<ChoiceQuestion> buildAntakshari(Random random, int count) {
  final byFirst = <String, List<String>>{};
  for (final song in antakshariSongs) {
    final f = _firstLetter(song);
    if (f != null) (byFirst[f] ??= <String>[]).add(song);
  }

  final out = <ChoiceQuestion>[];
  final seen = <String>{};
  var guard = 0;
  while (out.length < count && guard < count * 80) {
    guard++;
    final lead = antakshariSongs[random.nextInt(antakshariSongs.length)];
    final letter = _lastLetter(lead);
    if (letter == null) continue;

    final pool = (byFirst[letter] ?? const <String>[])
        .where((s) => s != lead)
        .toList();
    if (pool.isEmpty) continue;
    final right = pool[random.nextInt(pool.length)];

    final others = antakshariSongs
        .where((s) => s != lead && _firstLetter(s) != letter)
        .toList()
      ..shuffle(random);
    if (others.length < 3) continue;

    if (!seen.add('$lead|$right')) continue;

    final options = <String>[right, others[0], others[1], others[2]]
      ..shuffle(random);
    out.add(ChoiceQuestion(
      prompt: lead,
      note: '‘$letter’ से कौन सा गीत?',
      options: options,
      answer: options.indexOf(right),
    ));
  }
  return out;
}
