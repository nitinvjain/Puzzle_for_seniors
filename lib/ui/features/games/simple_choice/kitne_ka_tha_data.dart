/// ये कितने का था?
///
/// Not a conversion game -- पुराना हिसाब already asks how many annas make a
/// rupee, and नाप-तोल how many chhatank make a seer. This asks what things
/// actually cost, which is a different pleasure: the answer is usually
/// absurd by today's reckoning, and a man who paid the price remembers it
/// better than he remembers last Tuesday.
///
/// Every postal figure here is from the Department of Posts' own notified
/// rates as published in the Gazette of India, which is why the dates are
/// odd ones -- 15 May 1968, 15 May 1974 -- rather than round ones. The
/// postcard alone gives a dozen questions because it was repriced a dozen
/// times in his lifetime, from half an anna to fifty paise.
///
/// Gold is asked in powers of ten rather than to the rupee. The published
/// annual averages differ between sources by a few per cent, and a question
/// that turns on that difference would be unfair; a question that asks
/// whether ten grams cost ninety-nine rupees or ninety-nine thousand is
/// both fair and, for anyone who remembers 1950, remarkable. Petrol is
/// marked लगभग for the same reason: the pre-1970s figures are commonly
/// cited rather than officially notified.
///
/// Nothing here depends on recognising a brand, a jingle or an
/// advertisement. Those belong to whoever made them.
library;

import 'choice_question.dart';

const List<ChoiceQuestion> kitneKaThaQuestions = [
  ChoiceQuestion(
      prompt: '1947 में पोस्टकार्ड कितने का था?',
      note: 'डाकख़ाना',
      options: ['पौन आना', 'एक आना', 'आधा आना', '5 नए पैसे'],
      answer: 2),
  ChoiceQuestion(
      prompt: '1949 में पोस्टकार्ड कितने का था?',
      note: 'डाकख़ाना',
      options: ['पौन आना', 'आधा आना', 'एक आना', '5 नए पैसे'],
      answer: 0),
  ChoiceQuestion(
      prompt: '1957 में पोस्टकार्ड कितने का था?',
      note: 'डाकख़ाना',
      options: ['आधा आना', 'पौन आना', '5 नए पैसे', 'एक आना'],
      answer: 2),
  ChoiceQuestion(
      prompt: '1963 में पोस्टकार्ड कितने का था?',
      note: 'डाकख़ाना',
      options: ['6 पैसे', 'आधा आना', 'पौन आना', 'एक आना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '1968 में पोस्टकार्ड कितने का था?',
      note: 'डाकख़ाना',
      options: ['10 पैसे', 'आधा आना', 'पौन आना', 'एक आना'],
      answer: 0),
  ChoiceQuestion(
      prompt: '1974 में पोस्टकार्ड कितने का था?',
      note: 'डाकख़ाना',
      options: ['आधा आना', '15 पैसे', 'पौन आना', 'एक आना'],
      answer: 1),
  ChoiceQuestion(
      prompt: '1997 में पोस्टकार्ड कितने का था?',
      note: 'डाकख़ाना',
      options: ['आधा आना', 'पौन आना', '25 पैसे', 'एक आना'],
      answer: 2),
  ChoiceQuestion(
      prompt: '2001 में पोस्टकार्ड कितने का था?',
      note: 'डाकख़ाना',
      options: ['आधा आना', 'पौन आना', 'एक आना', '50 पैसे'],
      answer: 3),
  ChoiceQuestion(
      prompt: '1947 में चिट्ठी की रजिस्ट्री कितने की थी?',
      note: 'डाकख़ाना',
      options: ['एक आना', '3 आने', '6 आने', '8 आने'],
      answer: 1),
  ChoiceQuestion(
      prompt: '1953 में चिट्ठी की रजिस्ट्री कितने की थी?',
      note: 'डाकख़ाना',
      options: ['एक आना', '6 आने', '3 आने', '8 आने'],
      answer: 1),
  ChoiceQuestion(
      prompt: '1956 में चिट्ठी की रजिस्ट्री कितने की थी?',
      note: 'डाकख़ाना',
      options: ['8 आने', 'एक आना', '3 आने', '6 आने'],
      answer: 0),
  ChoiceQuestion(
      prompt: '1957 में चिट्ठी की रजिस्ट्री कितने की थी?',
      note: 'डाकख़ाना',
      options: ['एक आना', '3 आने', '50 नए पैसे', '6 आने'],
      answer: 2),
  ChoiceQuestion(
      prompt: '1970 में चिट्ठी की रजिस्ट्री कितने की थी?',
      note: 'डाकख़ाना',
      options: ['95 पैसे', 'एक आना', '3 आने', '6 आने'],
      answer: 0),
  ChoiceQuestion(
      prompt: '1982 में चिट्ठी की रजिस्ट्री कितने की थी?',
      note: 'डाकख़ाना',
      options: ['एक आना', '₹2.75', '3 आने', '6 आने'],
      answer: 1),
  ChoiceQuestion(
      prompt: '1947 में मनीऑर्डर की फ़ीस कितनी थी?',
      note: 'डाकख़ाना',
      options: ['आधा आना', '3 आने', '8 आने', 'एक आना'],
      answer: 3),
  ChoiceQuestion(
      prompt: '1957 में लेटर कार्ड कितने का था?',
      note: 'डाकख़ाना',
      options: ['3 नए पैसे', '5 नए पैसे', '25 पैसे', '10 नए पैसे'],
      answer: 3),
  ChoiceQuestion(
      prompt: '1979 में लेटर कार्ड कितने का था?',
      note: 'डाकख़ाना',
      options: ['10 पैसे', '15 पैसे', '25 पैसे', '50 पैसे'],
      answer: 2),
  ChoiceQuestion(
      prompt: '1957 में लोकल पोस्टकार्ड कितने का था?',
      note: 'डाकख़ाना',
      options: ['3 नए पैसे', '5 नए पैसे', '6 पैसे', '10 नए पैसे'],
      answer: 0),
  ChoiceQuestion(
      prompt: '1957 में एक तोले की चिट्ठी कितने की थी?',
      note: 'डाकख़ाना',
      options: ['5 नए पैसे', '20 पैसे', '13 नए पैसे', '25 पैसे'],
      answer: 2),
  ChoiceQuestion(
      prompt: '1968 में एक तोले की चिट्ठी कितने की थी?',
      note: 'डाकख़ाना',
      options: ['10 पैसे', '25 पैसे', '50 पैसे', '20 पैसे'],
      answer: 3),
  ChoiceQuestion(
      prompt: '1974 में एक तोले की चिट्ठी कितने की थी?',
      note: 'डाकख़ाना',
      options: ['25 पैसे', '13 नए पैसे', '20 पैसे', '50 पैसे'],
      answer: 0),
  ChoiceQuestion(
      prompt: '1947 में 40 तोले का पार्सल कितने का था?',
      note: 'डाकख़ाना',
      options: ['3 आने', '6 आने', '8 आने', '50 नए पैसे'],
      answer: 1),
  ChoiceQuestion(
      prompt: '1951 में 40 तोले का पार्सल कितने का था?',
      note: 'डाकख़ाना',
      options: ['3 आने', '6 आने', '50 नए पैसे', '8 आने'],
      answer: 3),
  ChoiceQuestion(
      prompt: '1957 में 40 तोले का पार्सल कितने का था?',
      note: 'डाकख़ाना',
      options: ['3 आने', '50 नए पैसे', '6 आने', '8 आने'],
      answer: 1),
  ChoiceQuestion(
      prompt: '1950 में दस ग्राम सोना कितने का था?',
      note: 'सोना',
      options: ['₹99', '₹990', '₹9,900', '₹9'],
      answer: 0),
  ChoiceQuestion(
      prompt: '1960 में दस ग्राम सोना कितने का था?',
      note: 'सोना',
      options: ['₹1,110', '₹111', '₹11,100', '₹11'],
      answer: 1),
  ChoiceQuestion(
      prompt: '1970 में दस ग्राम सोना कितने का था?',
      note: 'सोना',
      options: ['₹1,840', '₹18,400', '₹18', '₹184'],
      answer: 3),
  ChoiceQuestion(
      prompt: '1980 में दस ग्राम सोना कितने का था?',
      note: 'सोना',
      options: ['₹13,300', '₹133,000', '₹133', '₹1,330'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'आज़ादी के साल एक लीटर पेट्रोल कितने का था?',
      note: 'पेट्रोल — लगभग',
      options: ['लगभग 25 पैसे', 'लगभग ढाई रुपए', 'लगभग 25 रुपए', 'लगभग 2 रुपए'],
      answer: 0),
  ChoiceQuestion(
      prompt: '1970 में एक लीटर पेट्रोल कितने का था?',
      note: 'पेट्रोल — लगभग',
      options: ['लगभग 9 रुपए', 'लगभग 90 रुपए', 'लगभग 9 पैसे', 'लगभग 90 पैसे'],
      answer: 3),
  ChoiceQuestion(
      prompt: '1957 में इनमें सबसे सस्ता क्या था?',
      note: 'डाकख़ाना',
      options: ['पोस्टकार्ड', 'लेटर कार्ड', 'लोकल पोस्टकार्ड', 'चिट्ठी'],
      answer: 2),
  ChoiceQuestion(
      prompt: '1947 में इनमें सबसे महँगा क्या था?',
      note: 'डाकख़ाना',
      options: ['रजिस्ट्री', 'मनीऑर्डर', 'पोस्टकार्ड', '40 तोले का पार्सल'],
      answer: 3),
  ChoiceQuestion(
      prompt: 'पोस्टकार्ड का दाम पहली बार दहाई में कब पहुँचा?',
      note: 'डाकख़ाना',
      options: ['1957', '1968', '1963', '1974'],
      answer: 1),
  ChoiceQuestion(
      prompt: 'नए पैसे का पोस्टकार्ड किस साल शुरू हुआ?',
      note: 'डाकख़ाना',
      options: ['1947', '1950', '1957', '1963'],
      answer: 2),
];
