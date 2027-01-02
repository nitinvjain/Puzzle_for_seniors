import 'package:flutter/widgets.dart';

/// Hindi for the screens this fork added.
///
/// The app was already localised into twenty-four languages before I touched
/// it: `lib/l10n/app_hi.arb` carries 1,753 keys, 1,280 of them real
/// Devanagari, and 621 files make 2,678 calls to `AppLocalizations`. Upstream
/// did that work properly and none of it is changed here.
///
/// What was not in Hindi was everything I added -- today's games, the senior
/// settings screen, KBC India, the greeting. Every string in those was
/// hard-coded English, which is the wrong language for a man whose mother
/// tongue is Hindi and who taught in a UP Board college. At eighty-four, with
/// vascular dementia, a second language is the first thing to go, and every
/// English sentence spends working memory the question itself should be
/// getting.
///
/// Why this is a hand-written table rather than new keys in the .arb files,
/// which would be the idiomatic place: `pubspec.yaml` sets `generate: true`,
/// so `AppLocalizations` is produced by `flutter gen-l10n` at build time. I
/// cannot run that here, and if it did not regenerate on NJ's machine a
/// missing getter would not be a missing translation -- it would be a build
/// that does not compile. A plain table cannot fail that way. The cost is
/// that these forty-odd strings live apart from the other 1,753; the benefit
/// is that applying the patch cannot break his build.
///
/// Everything follows [Localizations.localeOf], so there is no second setting
/// to keep in step with the first.
class SeniorStrings {
  const SeniorStrings(this.hindi);

  /// True when the app is running in Hindi.
  final bool hindi;

  factory SeniorStrings.of(BuildContext context) =>
      SeniorStrings(Localizations.localeOf(context).languageCode == 'hi');

  String pick(String en, String hi) => hindi ? hi : en;

  // --- the home screen ------------------------------------------------------

  String get todaysGames => pick("TODAY'S GAMES", 'आज के खेल');

  String get addYourName =>
      pick('Tap here to add your name', 'अपना नाम लिखने के लिए यहाँ छुएँ');

  String get whoIsPlaying => pick('Who is playing?', 'कौन खेल रहा है?');

  String get nameLabel => pick('Name', 'नाम');

  String get save => pick('Save', 'सहेजें');

  String get cancel => pick('Cancel', 'रहने दें');

  /// Namaste reads the same either way; only the script changes.
  String greeting(String name) => pick('Namaste, $name', 'नमस्ते, $name');

  // --- the date -------------------------------------------------------------

  /// Written out rather than taken from intl's DateFormat, which throws if
  /// its locale data has not been initialised -- a crash on the home screen.
  static const List<String> _daysEn = [
    'Monday', 'Tuesday', 'Wednesday', 'Thursday',
    'Friday', 'Saturday', 'Sunday',
  ];

  static const List<String> _daysHi = [
    'सोमवार', 'मंगलवार', 'बुधवार', 'गुरुवार',
    'शुक्रवार', 'शनिवार', 'रविवार',
  ];

  static const List<String> _monthsEn = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December',
  ];

  static const List<String> _monthsHi = [
    'जनवरी', 'फ़रवरी', 'मार्च', 'अप्रैल', 'मई', 'जून',
    'जुलाई', 'अगस्त', 'सितंबर', 'अक्तूबर', 'नवंबर', 'दिसंबर',
  ];

  String dayName(DateTime d) =>
      (hindi ? _daysHi : _daysEn)[(d.weekday - 1) % 7];

  /// 28 नवंबर 2026.
  ///
  /// The numerals stay Arabic in both languages, deliberately. Devanagari
  /// digits are correct but almost nobody in India reads a date in them, and
  /// the point of the date is to be understood at a glance.
  String dateLine(DateTime d) =>
      '${d.day} ${(hindi ? _monthsHi : _monthsEn)[(d.month - 1) % 12]} ${d.year}';

  // --- KBC India ------------------------------------------------------------

  String get quizTitle => pick('KBC INDIA', 'केबीसी इंडिया');

  String get quizSubtitle => pick(
        'Fifteen questions, climbing for the top prize',
        'पंद्रह सवाल, सबसे बड़े इनाम तक',
      );

  String questionCount(int n, int of) =>
      pick('Question $n of $of', 'सवाल $n / $of');

  String playingFor(String amount) =>
      pick('Playing for ₹$amount', 'इस सवाल पर ₹$amount');

  String guaranteedSoFar(String amount) =>
      pick('Guaranteed so far: ₹$amount', 'अब तक पक्का: ₹$amount');

  String get startAgain => pick('Start again', 'फिर से शुरू');

  String get lifelineFifty => '50 : 50';

  String get lifelineAudience => pick('Audience', 'दर्शक');

  String get lifelineSwap => pick('New one', 'नया सवाल');

  String allRight(int n, String amount) => pick(
        'All $n questions right — ₹$amount',
        'सभी $n सवाल सही — ₹$amount',
      );

  String takeHome(String amount) =>
      pick('You take home ₹$amount', 'आप ले जाते हैं ₹$amount');

  String get noPrize => pick(
        'No prize this time — have another go',
        'इस बार इनाम नहीं — फिर से कोशिश कीजिए',
      );

  String get figureLabel => pick(
        'A picture belonging to this question',
        'इस सवाल की तस्वीर',
      );

  /// The topic printed above each question.
  ///
  /// The three topics this fork added are his own ground, so they are named
  /// in his own language first: जैन धर्म, शिक्षण, बड़ौत.
  String topicLabel(String topic) {
    if (!hindi) return topic.toUpperCase();
    switch (topic) {
      case 'Jain Dharma':
        return 'जैन धर्म';
      case 'Teaching':
        return 'शिक्षण';
      case 'Baraut':
        return 'बड़ौत';
      case 'Maths':
        return 'गणित';
      case 'Science':
        return 'विज्ञान';
      case 'Geography':
        return 'भूगोल';
      case 'History':
        return 'इतिहास';
      case 'Culture':
        return 'संस्कृति';
      case 'Sport':
        return 'खेल';
      case 'Films':
        return 'फ़िल्म';
      case 'General':
        return 'सामान्य ज्ञान';
      default:
        return topic.toUpperCase();
    }
  }

  // --- the settings screen --------------------------------------------------

  String get settingsTitle => pick('SETTINGS', 'सेटिंग');

  String get settingsSubtitle =>
      pick('Sound, size and name', 'आवाज़, अक्षर और नाम');

  String get headingLanguage => pick('LANGUAGE', 'भाषा');

  String get headingWhoIsPlaying => pick('WHO IS PLAYING', 'कौन खेल रहा है');

  String get headingSound => pick('SOUND', 'आवाज़');

  String get headingTextSize => pick('TEXT SIZE', 'अक्षर का आकार');

  String get headingHomeScreen => pick('HOME SCREEN', 'पहला पन्ना');

  String get notSet => pick('Not set', 'नहीं लिखा');

  String get sounds => pick('Sounds', 'आवाज़');

  String get soundsHint => pick(
        'A note when a piece is placed, a chime at the end',
        'कुछ रखने पर एक सुर, खेल पूरा होने पर घंटी',
      );

  String get vibration => pick('Vibration', 'कंपन');

  String get vibrationHint =>
      pick('A small buzz on each tap', 'हर छुअन पर हल्का कंपन');

  String get testTheSound => pick('Test the sound', 'आवाज़ जाँचिए');

  // --- marking the copy -----------------------------------------------------

  String get checkWorkTitle => pick('CHECK THE COPY', 'कॉपी जाँचिए');

  String get checkWorkSubtitle => pick(
        'One line of the working is wrong',
        'हल की एक पंक्ति ग़लत है',
      );

  String get findTheWrongLine => pick(
        'Which line did the pupil get wrong?',
        'छात्र ने किस पंक्ति में ग़लती की है?',
      );

  String get nextCopy => pick('Next copy', 'अगली कॉपी');

  String copiesMarked(int n) =>
      pick('Copies marked: $n', 'जाँची गई कॉपियाँ: $n');

  String soundTest(String report) =>
      pick('Sound test: $report', 'आवाज़ की जाँच: $report');

  // --- the four-answer games ------------------------------------------------

  /// Shared by the five games behind ChoiceGameScreen, which were all written
  /// in English before this table existed.
  String rightSoFar(int n) => pick('Right so far: $n', 'अब तक सही: $n');

  String gotRight(int n, int of) =>
      pick('You got $n of $of right', '$of में से $n सही');

  String get doheTitle => pick('FINISH THE DOHA', 'दोहा पूरा कीजिए');

  String get doheSubtitle => pick(
        'Kabir, Rahim and Tulsidas — the last word is missing',
        'कबीर, रहीम और तुलसीदास — अंतिम शब्द छूट गया है',
      );

  String get singerTitle => pick('WHO SANG IT?', 'किसने गाया?');

  String get singerSubtitle => pick(
        'An old film song — whose voice is it?',
        'पुराना फ़िल्मी गीत — यह किसकी आवाज़ है?',
      );

  String get hisabTitle => pick('ANNAS AND RUPEES', 'पुराना हिसाब');

  String get hisabSubtitle => pick(
        'Sixteen annas to the rupee',
        'सोलह आने का एक रुपया',
      );

  String get shabdTitle => pick('WORDS', 'शब्द भंडार');

  String get shabdSubtitle => pick(
        'Synonyms, opposites and idioms',
        'पर्यायवाची, विलोम और मुहावरे',
      );

  String get pehchanTitle => pick('WHAT IS THIS?', 'पहचानिए');

  String get pehchanSubtitle => pick(
        'Name the thing in the picture',
        'तस्वीर में क्या है?',
      );

  String get puranaSamanTitle => pick('THINGS FROM THEN', 'पुराना सामान');

  String get puranaSamanSubtitle => pick(
        'What was in the house once',
        'जो कभी घर में हुआ करता था',
      );

  String get kitneKaThaTitle => pick('WHAT DID IT COST?', 'ये कितने का था?');

  String get kitneKaThaSubtitle => pick(
        'Prices from the old days',
        'उस ज़माने के दाम',
      );

  String get chitthiPatriTitle => pick('THE POST OFFICE', 'चिट्ठी-पत्री');

  String get chitthiPatriSubtitle => pick(
        'Letters, telegrams and trunk calls',
        'चिट्ठी, तार और ट्रंक कॉल',
      );

  String get radioKeDinTitle => pick('RADIO AND TV', 'रेडियो और दूरदर्शन');

  String get radioKeDinSubtitle => pick(
        'From Radio Ceylon to Sunday mornings',
        'सीलोन की पायदान से रविवार की सुबह तक',
      );

  String get galtiTitle => pick('FIND THE MISTAKE', 'ग़लती खोजिए');

  String get galtiSubtitle => pick(
        'One line of the sum may be wrong',
        'हिसाब की कोई एक पंक्ति ग़लत हो सकती है',
      );

  String get naapTolTitle => pick('WEIGHTS AND MEASURES', 'नाप-तोल');

  String get naapTolSubtitle => pick(
        'Seer, maund, anna, furlong',
        'सेर, मन, आना, फर्लांग',
      );

  String get kahavatTitle => pick('FINISH THE SAYING', 'कहावत पूरी कीजिए');

  String get kahavatSubtitle => pick(
        'How does the saying end?',
        'कहावत का अंत कैसे होता है?',
      );

  String get songTitle => pick('FINISH THE SONG', 'गीत पूरा कीजिए');

  String get songSubtitle => pick(
        'The name of an old film song',
        'पुराने फ़िल्मी गीत का नाम',
      );

  String get oddOneTitle => pick('NOT LIKE THE OTHERS', 'कौन अलग है');

  // --- the last letter ----------------------------------------------------

  String get antakshariTitle => pick('ANTAKSHARI', 'अंताक्षरी');

  String get antakshariSubtitle => pick(
        'The last letter of one song starts the next',
        'एक गीत का अंतिम अक्षर, अगले का पहला',
      );

  // --- back in the classroom ---------------------------------------------

  String get kakshaTitle => pick('IN THE CLASSROOM', 'कक्षा में');

  String get kakshaSubtitle => pick(
        'A pupil has a doubt. What do you tell him?',
        'छात्र को शंका है — आप क्या समझाएँगे?',
      );

  // --- putting the picture together --------------------------------------

  String get jigsawTitle =>
      pick('PUT IT TOGETHER', 'तस्वीर जोड़िए');

  String get jigsawSubtitle => pick(
        'Six pieces of one picture',
        'एक तस्वीर, छह टुकड़े',
      );

  String get jigsawMakeThis => pick('Make this picture', 'यह तस्वीर बनाइए');

  String get jigsawDone => pick('Done!', 'हो गया!');

  /// The whole instruction, in two steps, each shown only when it is the
  /// next thing to do.
  String get jigsawPickUp => pick('Tap a piece', 'एक टुकड़ा छुएँ');

  String get jigsawPutDown => pick('Now tap its place', 'अब उसकी जगह छुएँ');

  String get nextPicture => pick('Next picture', 'अगली तस्वीर');

  String picturesDone(int n) =>
      pick('Pictures done: $n', 'पूरी हुईं तस्वीरें: $n');

  // --- the board ------------------------------------------------------------

  /// Over the catalogue, under the board and today's four.
  String get moreGames => pick('MORE GAMES', 'और खेल');

  /// Over the thirty-five maths games, which are listed in full rather than
  /// shut behind a door like the other categories. Maths is the subject he
  /// taught; it is the one category worth the length.
  String get mathsHeading => pick('MATHS', 'गणित');

  String get back => pick('Back', 'वापस');

  /// Under a category tile, so opening one is not a surprise.
  String gamesCount(int n) => pick('$n games', '$n खेल');

  /// The five categories that are doors rather than lists.
  ///
  /// SPATIAL is आकार rather than a literal rendering of "spatial": the games
  /// behind it are about shapes, and आकार is the word a classroom uses.
  String categoryName(String category) {
    switch (category) {
      case 'MEMORY':
        return pick('MEMORY', 'याददाश्त');
      case 'ATTENTION':
        return pick('ATTENTION', 'ध्यान');
      case 'WORD':
        return pick('WORDS', 'शब्द');
      case 'LOGIC':
        return pick('LOGIC', 'तर्क');
      case 'SPATIAL':
        return pick('SHAPES', 'आकार');
      case 'MATH':
        return mathsHeading;
      case 'BOARD':
        return pick('BOARD', 'अपने खेल');
      default:
        return category;
    }
  }

  /// The seven board games that were still answering in English.
  ///
  /// Four of them are upstream (Cross Math, Simple Sudoku, Number Connect,
  /// Matching Pairs) and have no entry in the twenty-four .arb files, so
  /// L10nGameHelpers falls through to the name the registry declares -- which
  /// was English. Three more are this fork's own and were written before this
  /// table existed. On a nineteen-tile board where everything else is in
  /// Devanagari, seven English names are seven tiles he has to read in his
  /// second language, and a second language is the first thing to go.
  String get crossMathTitle => pick('CROSS MATH', 'अंक पहेली');

  String get simpleSudokuTitle => pick('SIMPLE SUDOKU', 'सरल सुडोकु');

  String get numberConnectTitle => pick('NUMBER CONNECT', 'बिंदु मिलाइए');

  String get matchPairsTitle => pick('MATCHING PAIRS', 'जोड़ी बनाइए');

  String get formulaTitle => pick('FINISH THE FORMULA', 'सूत्र पूरा कीजिए');

  String get formulaSubtitle => pick(
        'The ones you taught for thirty years',
        'वही सूत्र जो आप पढ़ाते रहे',
      );

  String get whichCameFirstTitle => pick('WHICH CAME FIRST', 'पहले क्या हुआ');

  String get whichCameFirstSubtitle => pick(
        'Four things, one of them earliest',
        'चार बातें — इनमें सबसे पहले क्या',
      );

  /// पहाड़े, which is what a UP Board classroom calls them.
  String get tablesTitle => pick('TABLES', 'पहाड़े');

  String get tablesSubtitle => pick(
        'Straight multiplication, nothing else',
        'सीधा गुणा, और कुछ नहीं',
      );

  String get oddOneSubtitle => pick(
        'Three of a kind, and one that is not',
        'तीन एक जैसे, एक अलग',
      );

  String get showPoints => pick('Show points', 'अंक दिखाएँ');

  String get showPointsHint => pick(
        'The running total under the greeting',
        'नमस्ते के नीचे कुल जोड़',
      );

  String get textNormal => pick('Normal', 'सामान्य');

  String get textLarge => pick('Large', 'बड़े');

  String get textLargest => pick('Largest', 'सबसे बड़े');

  // --- आपकी कहानी ------------------------------------------------------------

  String get aapkiKahaniTitle => pick('YOUR STORY', 'आपकी कहानी');

  String get aapkiKahaniSubtitle =>
      pick('The life you have lived', 'आपकी अपनी बातें');

  /// Everything below this line is read by the family, not by the player.
  /// The player sees only [lifeEmptyTitle] and [lifeEmptyBody], and only on
  /// a phone where nobody has filled anything in yet.

  String get lifeEditorTitle => pick('Your Story', 'आपकी कहानी');

  String get lifeEmptyTitle =>
      pick('Nothing here yet', 'अभी कुछ भरा नहीं है');

  String get lifeEmptyBody => pick(
        'Someone in the family fills this in once, and then the game asks you '
            'about your own life.',
        'घर का कोई सदस्य एक बार यह भर देगा, फिर यह खेल आपसे आपकी ही '
            'ज़िंदगी के बारे में पूछेगा।',
      );

  String get lifeEditorIntro => pick(
        'Fill these in for the person who will play. They answer about their '
            'own life, so put down what they know best.',
        'जो खेलेंगे, उनके बारे में भरिए। सवाल उन्हीं की ज़िंदगी के होंगे, '
            'इसलिए वही लिखिए जो उन्हें सबसे अच्छी तरह याद है।',
      );

  String get lifeAddFromList => pick('Choose a question', 'सवाल चुनिए');

  String get lifeAddOwn => pick('Write your own', 'अपना सवाल लिखिए');

  String get lifeQuestionLabel => pick('Question', 'सवाल');

  String get lifeAnswerLabel => pick('Answer', 'जवाब');

  String get lifeDelete => pick('Remove', 'हटाइए');

  String get lifeAlreadyAdded => pick('Added', 'भर चुके');

  String lifeFilledIn(int n) => pick(
        n == 1 ? '1 question ready' : '$n questions ready',
        '$n सवाल तैयार हैं',
      );

  String lifeNeedMore(int n) => pick(
        n == 1 ? '1 more and the game can be played' : '$n more and the game can be played',
        'खेल शुरू करने के लिए $n और चाहिए',
      );

  String get lifeSend => pick('Send to another phone', 'दूसरे फ़ोन पर भेजिए');

  String get lifeReceive =>
      pick('Take from another phone', 'दूसरे फ़ोन से लीजिए');

  String get lifeSendHint => pick(
        'Copy this and send it on WhatsApp. On the other phone, open Your '
            'Story and tap Take from another phone.',
        'इसे कॉपी करके व्हाट्सऐप पर भेज दीजिए। दूसरे फ़ोन पर आपकी कहानी '
            'खोलकर “दूसरे फ़ोन से लीजिए” दबाइए।',
      );

  String get lifeReceiveHint =>
      pick('Paste the message here', 'संदेश यहाँ चिपकाइए');

  String get lifeCopy => pick('Copy', 'कॉपी');

  String get lifePaste => pick('Paste', 'चिपकाइए');

  String get lifeCopied => pick('Copied', 'कॉपी हो गया');

  String lifeImported(int n) => pick(
        n == 1 ? '1 question added' : '$n questions added',
        '$n सवाल जुड़ गए',
      );

  String get lifeImportNothing =>
      pick('Nothing new to add', 'कुछ नया नहीं मिला');

  String get lifeImportFailed => pick(
        'That message did not have any questions in it',
        'इस संदेश में कोई सवाल नहीं मिला',
      );

  // --- the ladder -----------------------------------------------------------

  String get ladderTitle => pick('Top ten', 'शीर्ष दस');

  String get ladderSubtitle =>
      pick('Everyone who plays', 'सब खिलाड़ियों में');

  String get ladderSetting => pick('Online scores', 'ऑनलाइन स्कोर');

  String get ladderSettingHint => pick(
        'Off. Nothing is sent anywhere.',
        'बंद है। कुछ भी बाहर नहीं भेजा जाता।',
      );

  String get ladderSettingOnHint => pick(
        'Your points go on a public list',
        'आपके अंक एक सार्वजनिक सूची में जाते हैं',
      );

  String get ladderView => pick('See the top ten', 'शीर्ष दस देखिए');

  String get ladderNameTitle => pick('Name for the list', 'सूची में नाम');

  String get ladderNameWarning => pick(
        'Strangers will see this name. A first name or a nickname is '
            'plenty — there is no need to use a full name.',
        'यह नाम अनजान लोग भी देखेंगे। पहला नाम या कोई उपनाम काफ़ी है — '
            'पूरा नाम लिखने की ज़रूरत नहीं।',
      );

  String get ladderUnreachable => pick(
        'The list could not be fetched just now.',
        'सूची अभी नहीं मिल सकी।',
      );

  String get ladderEmpty =>
      pick('Nobody on the list yet.', 'अभी सूची में कोई नहीं है।');

  String get ladderRetry => pick('Try again', 'फिर कोशिश कीजिए');
}
