/// The Maths bank, in Hindi.
///
/// Of the 3,649 quiz questions this fork has built, 3,549 were still in
/// English. He is a Hindi mother-tongue man with vascular dementia and the
/// app already opens in Hindi, so the flagship game was the last place still
/// asking him to work in a second language -- and a second language is the
/// first thing this illness takes. Every English sentence spends working
/// memory that the sum itself should be getting.
///
/// Maths first, of the nine topics, because he taught it to classes nine to
/// twelve for a working lifetime. It is also the largest topic, 917
/// questions, and the one where the answers are numerals: an option that is
/// a number needs no translating, so the Hindi question and the English
/// options agree digit for digit and nothing can drift between them.
///
/// Produced by rule, not by hand and not by loose paraphrase. Each English
/// shape has one anchored pattern and one Hindi template, so a question is
/// either translated whole or left in English; there is no partial
/// translation, because half-Hindi is worse than English for a reader who
/// then spends his attention on the language instead of the sum. Numbers,
/// variables, operators, units and ₹ are carried across untouched. 578 of
/// the 917 are covered by 71 shapes; the rest keep their English until more
/// rules are written, and most of those have worded options that would need
/// translating too.
///
/// The terms are the ones a UP Board classroom uses: महत्तम समापवर्तक,
/// लघुत्तम समापवर्त्य, समांतर श्रेढ़ी, सार्व अंतर, विविक्तकर, बहुलक,
/// माध्यिका, प्रायिकता. He taught in these words; they should be the words
/// the screen uses.
///
/// Kept apart from the banks on purpose. Nothing in quiz_bank_*.dart is
/// touched, so this cannot disturb a single existing question, and a
/// correction is a one-line edit here.
library;

const Map<String, String> quizMathsHindi = {
  'A car covers 135 km in 3 hours. What is its average speed?':
      'एक कार 3 घंटे में 135 km चलती है। उसकी औसत चाल क्या है?',
  'A car covers 180 km in 3 hours. What is its average speed?':
      'एक कार 3 घंटे में 180 km चलती है। उसकी औसत चाल क्या है?',
  'A car covers 288 km in 4 hours. What is its average speed?':
      'एक कार 4 घंटे में 288 km चलती है। उसकी औसत चाल क्या है?',
  'A car covers 300 km in 5 hours. What is its average speed?':
      'एक कार 5 घंटे में 300 km चलती है। उसकी औसत चाल क्या है?',
  'A car covers 480 km in 6 hours. What is its average speed?':
      'एक कार 6 घंटे में 480 km चलती है। उसकी औसत चाल क्या है?',
  'A car covers 500 km in 5 hours. What is its average speed?':
      'एक कार 5 घंटे में 500 km चलती है। उसकी औसत चाल क्या है?',
  'A car covers 540 km in 6 hours. What is its average speed?':
      'एक कार 6 घंटे में 540 km चलती है। उसकी औसत चाल क्या है?',
  'A car covers 60 km in 2 hours. What is its average speed?':
      'एक कार 2 घंटे में 60 km चलती है। उसकी औसत चाल क्या है?',
  'A card is drawn at random from cards numbered 1 to 25. What is the probability of getting a multiple of 5?':
      '1 से 25 तक अंकित पत्तों में से एक पत्ता यादृच्छया निकाला जाता है। उस पर 5 का गुणज आने की प्रायिकता क्या है?',
  'A card is drawn at random from cards numbered 1 to 25. What is the probability of getting a number divisible by 3?':
      '1 से 25 तक अंकित पत्तों में से एक पत्ता यादृच्छया निकाला जाता है। उस पर 3 से विभाज्य संख्या आने की प्रायिकता क्या है?',
  'A card is drawn at random from cards numbered 1 to 25. What is the probability of getting a prime number?':
      '1 से 25 तक अंकित पत्तों में से एक पत्ता यादृच्छया निकाला जाता है। उस पर अभाज्य संख्या आने की प्रायिकता क्या है?',
  'A card is drawn at random from cards numbered 1 to 25. What is the probability of getting an even number?':
      '1 से 25 तक अंकित पत्तों में से एक पत्ता यादृच्छया निकाला जाता है। उस पर सम संख्या आने की प्रायिकता क्या है?',
  'A card is drawn at random from cards numbered 1 to 30. What is the probability of getting a multiple of 5?':
      '1 से 30 तक अंकित पत्तों में से एक पत्ता यादृच्छया निकाला जाता है। उस पर 5 का गुणज आने की प्रायिकता क्या है?',
  'A card is drawn at random from cards numbered 1 to 30. What is the probability of getting a number divisible by 3?':
      '1 से 30 तक अंकित पत्तों में से एक पत्ता यादृच्छया निकाला जाता है। उस पर 3 से विभाज्य संख्या आने की प्रायिकता क्या है?',
  'A card is drawn at random from cards numbered 1 to 30. What is the probability of getting a prime number?':
      '1 से 30 तक अंकित पत्तों में से एक पत्ता यादृच्छया निकाला जाता है। उस पर अभाज्य संख्या आने की प्रायिकता क्या है?',
  'A card is drawn at random from cards numbered 1 to 30. What is the probability of getting an even number?':
      '1 से 30 तक अंकित पत्तों में से एक पत्ता यादृच्छया निकाला जाता है। उस पर सम संख्या आने की प्रायिकता क्या है?',
  'A card is drawn at random from cards numbered 1 to 40. What is the probability of getting a multiple of 5?':
      '1 से 40 तक अंकित पत्तों में से एक पत्ता यादृच्छया निकाला जाता है। उस पर 5 का गुणज आने की प्रायिकता क्या है?',
  'A card is drawn at random from cards numbered 1 to 40. What is the probability of getting a number divisible by 3?':
      '1 से 40 तक अंकित पत्तों में से एक पत्ता यादृच्छया निकाला जाता है। उस पर 3 से विभाज्य संख्या आने की प्रायिकता क्या है?',
  'A card is drawn at random from cards numbered 1 to 40. What is the probability of getting a prime number?':
      '1 से 40 तक अंकित पत्तों में से एक पत्ता यादृच्छया निकाला जाता है। उस पर अभाज्य संख्या आने की प्रायिकता क्या है?',
  'A card is drawn at random from cards numbered 1 to 40. What is the probability of getting an even number?':
      '1 से 40 तक अंकित पत्तों में से एक पत्ता यादृच्छया निकाला जाता है। उस पर सम संख्या आने की प्रायिकता क्या है?',
  'A card is drawn at random from cards numbered 1 to 50. What is the probability of getting a multiple of 5?':
      '1 से 50 तक अंकित पत्तों में से एक पत्ता यादृच्छया निकाला जाता है। उस पर 5 का गुणज आने की प्रायिकता क्या है?',
  'A card is drawn at random from cards numbered 1 to 50. What is the probability of getting a number divisible by 3?':
      '1 से 50 तक अंकित पत्तों में से एक पत्ता यादृच्छया निकाला जाता है। उस पर 3 से विभाज्य संख्या आने की प्रायिकता क्या है?',
  'A card is drawn at random from cards numbered 1 to 50. What is the probability of getting a prime number?':
      '1 से 50 तक अंकित पत्तों में से एक पत्ता यादृच्छया निकाला जाता है। उस पर अभाज्य संख्या आने की प्रायिकता क्या है?',
  'A card is drawn at random from cards numbered 1 to 50. What is the probability of getting an even number?':
      '1 से 50 तक अंकित पत्तों में से एक पत्ता यादृच्छया निकाला जाता है। उस पर सम संख्या आने की प्रायिकता क्या है?',
  'A father is 2 times as old as his son. If the son is 11, how old is the father?':
      'एक पिता की आयु अपने पुत्र की आयु की 2 गुनी है। यदि पुत्र 11 वर्ष का है, तो पिता कितने वर्ष के हैं?',
  'A father is 2 times as old as his son. If the son is 9, how old is the father?':
      'एक पिता की आयु अपने पुत्र की आयु की 2 गुनी है। यदि पुत्र 9 वर्ष का है, तो पिता कितने वर्ष के हैं?',
  'A father is 3 times as old as his son. If the son is 14, how old is the father?':
      'एक पिता की आयु अपने पुत्र की आयु की 3 गुनी है। यदि पुत्र 14 वर्ष का है, तो पिता कितने वर्ष के हैं?',
  'A father is 3 times as old as his son. If the son is 8, how old is the father?':
      'एक पिता की आयु अपने पुत्र की आयु की 3 गुनी है। यदि पुत्र 8 वर्ष का है, तो पिता कितने वर्ष के हैं?',
  'A father is 4 times as old as his son. If the son is 10, how old is the father?':
      'एक पिता की आयु अपने पुत्र की आयु की 4 गुनी है। यदि पुत्र 10 वर्ष का है, तो पिता कितने वर्ष के हैं?',
  'A father is 4 times as old as his son. If the son is 15, how old is the father?':
      'एक पिता की आयु अपने पुत्र की आयु की 4 गुनी है। यदि पुत्र 15 वर्ष का है, तो पिता कितने वर्ष के हैं?',
  'A father is 4 times as old as his son. If the son is 17, how old is the father?':
      'एक पिता की आयु अपने पुत्र की आयु की 4 गुनी है। यदि पुत्र 17 वर्ष का है, तो पिता कितने वर्ष के हैं?',
  'A right-angled triangle has shorter sides 20 cm and 21 cm. How long is the longest side?':
      'एक समकोण त्रिभुज की छोटी भुजाएँ 20 cm और 21 cm हैं। सबसे बड़ी भुजा कितनी लंबी है?',
  'A right-angled triangle has shorter sides 3 cm and 4 cm. How long is the longest side?':
      'एक समकोण त्रिभुज की छोटी भुजाएँ 3 cm और 4 cm हैं। सबसे बड़ी भुजा कितनी लंबी है?',
  'A right-angled triangle has shorter sides 5 cm and 12 cm. How long is the longest side?':
      'एक समकोण त्रिभुज की छोटी भुजाएँ 5 cm और 12 cm हैं। सबसे बड़ी भुजा कितनी लंबी है?',
  'A right-angled triangle has shorter sides 6 cm and 8 cm. How long is the longest side?':
      'एक समकोण त्रिभुज की छोटी भुजाएँ 6 cm और 8 cm हैं। सबसे बड़ी भुजा कितनी लंबी है?',
  'A right-angled triangle has shorter sides 7 cm and 24 cm. How long is the longest side?':
      'एक समकोण त्रिभुज की छोटी भुजाएँ 7 cm और 24 cm हैं। सबसे बड़ी भुजा कितनी लंबी है?',
  'A right-angled triangle has shorter sides 8 cm and 15 cm. How long is the longest side?':
      'एक समकोण त्रिभुज की छोटी भुजाएँ 8 cm और 15 cm हैं। सबसे बड़ी भुजा कितनी लंबी है?',
  'A right-angled triangle has shorter sides 9 cm and 12 cm. How long is the longest side?':
      'एक समकोण त्रिभुज की छोटी भुजाएँ 9 cm और 12 cm हैं। सबसे बड़ी भुजा कितनी लंबी है?',
  'A student scores 200 out of 400. What percentage is that?':
      'एक छात्र को 400 में से 200 अंक मिले। यह कितने प्रतिशत है?',
  'A student scores 240 out of 400. What percentage is that?':
      'एक छात्र को 400 में से 240 अंक मिले। यह कितने प्रतिशत है?',
  'A student scores 250 out of 500. What percentage is that?':
      'एक छात्र को 500 में से 250 अंक मिले। यह कितने प्रतिशत है?',
  'A student scores 300 out of 500. What percentage is that?':
      'एक छात्र को 500 में से 300 अंक मिले। यह कितने प्रतिशत है?',
  'A student scores 375 out of 500. What percentage is that?':
      'एक छात्र को 500 में से 375 अंक मिले। यह कितने प्रतिशत है?',
  'A student scores 560 out of 800. What percentage is that?':
      'एक छात्र को 800 में से 560 अंक मिले। यह कितने प्रतिशत है?',
  'A student scores 700 out of 1000. What percentage is that?':
      'एक छात्र को 1000 में से 700 अंक मिले। यह कितने प्रतिशत है?',
  'A student scores 80 out of 200. What percentage is that?':
      'एक छात्र को 200 में से 80 अंक मिले। यह कितने प्रतिशत है?',
  'A train travels at 100 km/h for 5 hours. How far does it go?':
      'एक रेलगाड़ी 100 km/h की चाल से 5 घंटे चलती है। वह कितनी दूर जाती है?',
  'A train travels at 30 km/h for 2 hours. How far does it go?':
      'एक रेलगाड़ी 30 km/h की चाल से 2 घंटे चलती है। वह कितनी दूर जाती है?',
  'A train travels at 45 km/h for 3 hours. How far does it go?':
      'एक रेलगाड़ी 45 km/h की चाल से 3 घंटे चलती है। वह कितनी दूर जाती है?',
  'A train travels at 60 km/h for 3 hours. How far does it go?':
      'एक रेलगाड़ी 60 km/h की चाल से 3 घंटे चलती है। वह कितनी दूर जाती है?',
  'A train travels at 60 km/h for 5 hours. How far does it go?':
      'एक रेलगाड़ी 60 km/h की चाल से 5 घंटे चलती है। वह कितनी दूर जाती है?',
  'A train travels at 72 km/h for 4 hours. How far does it go?':
      'एक रेलगाड़ी 72 km/h की चाल से 4 घंटे चलती है। वह कितनी दूर जाती है?',
  'A train travels at 80 km/h for 6 hours. How far does it go?':
      'एक रेलगाड़ी 80 km/h की चाल से 6 घंटे चलती है। वह कितनी दूर जाती है?',
  'A train travels at 90 km/h for 6 hours. How far does it go?':
      'एक रेलगाड़ी 90 km/h की चाल से 6 घंटे चलती है। वह कितनी दूर जाती है?',
  'An item bought for ₹300 is sold at a loss of 12%. What is the selling price?':
      '₹300 में ख़रीदी गई वस्तु 12% हानि पर बेची जाती है। विक्रय मूल्य क्या है?',
  'An item bought for ₹300 is sold at a loss of 5%. What is the selling price?':
      '₹300 में ख़रीदी गई वस्तु 5% हानि पर बेची जाती है। विक्रय मूल्य क्या है?',
  'An item bought for ₹300 is sold at a profit of 12%. What is the selling price?':
      '₹300 में ख़रीदी गई वस्तु 12% लाभ पर बेची जाती है। विक्रय मूल्य क्या है?',
  'An item bought for ₹300 is sold at a profit of 5%. What is the selling price?':
      '₹300 में ख़रीदी गई वस्तु 5% लाभ पर बेची जाती है। विक्रय मूल्य क्या है?',
  'An item bought for ₹400 is sold at a loss of 25%. What is the selling price?':
      '₹400 में ख़रीदी गई वस्तु 25% हानि पर बेची जाती है। विक्रय मूल्य क्या है?',
  'An item bought for ₹400 is sold at a profit of 25%. What is the selling price?':
      '₹400 में ख़रीदी गई वस्तु 25% लाभ पर बेची जाती है। विक्रय मूल्य क्या है?',
  'An item bought for ₹500 is sold at a loss of 15%. What is the selling price?':
      '₹500 में ख़रीदी गई वस्तु 15% हानि पर बेची जाती है। विक्रय मूल्य क्या है?',
  'An item bought for ₹500 is sold at a loss of 20%. What is the selling price?':
      '₹500 में ख़रीदी गई वस्तु 20% हानि पर बेची जाती है। विक्रय मूल्य क्या है?',
  'An item bought for ₹500 is sold at a loss of 5%. What is the selling price?':
      '₹500 में ख़रीदी गई वस्तु 5% हानि पर बेची जाती है। विक्रय मूल्य क्या है?',
  'An item bought for ₹500 is sold at a profit of 15%. What is the selling price?':
      '₹500 में ख़रीदी गई वस्तु 15% लाभ पर बेची जाती है। विक्रय मूल्य क्या है?',
  'An item bought for ₹500 is sold at a profit of 20%. What is the selling price?':
      '₹500 में ख़रीदी गई वस्तु 20% लाभ पर बेची जाती है। विक्रय मूल्य क्या है?',
  'An item bought for ₹500 is sold at a profit of 5%. What is the selling price?':
      '₹500 में ख़रीदी गई वस्तु 5% लाभ पर बेची जाती है। विक्रय मूल्य क्या है?',
  'An item bought for ₹600 is sold at a loss of 10%. What is the selling price?':
      '₹600 में ख़रीदी गई वस्तु 10% हानि पर बेची जाती है। विक्रय मूल्य क्या है?',
  'An item bought for ₹600 is sold at a loss of 25%. What is the selling price?':
      '₹600 में ख़रीदी गई वस्तु 25% हानि पर बेची जाती है। विक्रय मूल्य क्या है?',
  'An item bought for ₹600 is sold at a profit of 10%. What is the selling price?':
      '₹600 में ख़रीदी गई वस्तु 10% लाभ पर बेची जाती है। विक्रय मूल्य क्या है?',
  'An item bought for ₹600 is sold at a profit of 25%. What is the selling price?':
      '₹600 में ख़रीदी गई वस्तु 25% लाभ पर बेची जाती है। विक्रय मूल्य क्या है?',
  'An item bought for ₹800 is sold at a loss of 15%. What is the selling price?':
      '₹800 में ख़रीदी गई वस्तु 15% हानि पर बेची जाती है। विक्रय मूल्य क्या है?',
  'An item bought for ₹800 is sold at a profit of 15%. What is the selling price?':
      '₹800 में ख़रीदी गई वस्तु 15% लाभ पर बेची जाती है। विक्रय मूल्य क्या है?',
  'How many factors does 12 have?':
      '12 के कितने गुणनखंड हैं?',
  'How many factors does 18 have?':
      '18 के कितने गुणनखंड हैं?',
  'How many factors does 24 have?':
      '24 के कितने गुणनखंड हैं?',
  'How many factors does 28 have?':
      '28 के कितने गुणनखंड हैं?',
  'How many factors does 30 have?':
      '30 के कितने गुणनखंड हैं?',
  'How many factors does 36 have?':
      '36 के कितने गुणनखंड हैं?',
  'How many factors does 40 have?':
      '40 के कितने गुणनखंड हैं?',
  'How many factors does 45 have?':
      '45 के कितने गुणनखंड हैं?',
  'If 10x + 28 = 128, what is x?':
      'यदि 10x + 28 = 128 हो, तो x क्या है?',
  'If 11x + 13 = 68, what is x?':
      'यदि 11x + 13 = 68 हो, तो x क्या है?',
  'If 11x + 23 = 232, what is x?':
      'यदि 11x + 23 = 232 हो, तो x क्या है?',
  'If 2x + 11 = 23, what is x?':
      'यदि 2x + 11 = 23 हो, तो x क्या है?',
  'If 2x + 4 = 24, what is x?':
      'यदि 2x + 4 = 24 हो, तो x क्या है?',
  'If 3 pens cost ₹108, how much do 12 pens cost?':
      'यदि 3 कलमों का मूल्य ₹108 है, तो 12 कलमों का मूल्य कितना होगा?',
  'If 3x + 25 = 64, what is x?':
      'यदि 3x + 25 = 64 हो, तो x क्या है?',
  'If 4 pens cost ₹144, how much do 11 pens cost?':
      'यदि 4 कलमों का मूल्य ₹144 है, तो 11 कलमों का मूल्य कितना होगा?',
  'If 4x + 19 = 79, what is x?':
      'यदि 4x + 19 = 79 हो, तो x क्या है?',
  'If 5 pens cost ₹180, how much do 7 pens cost?':
      'यदि 5 कलमों का मूल्य ₹180 है, तो 7 कलमों का मूल्य कितना होगा?',
  'If 5x + 22 = 57, what is x?':
      'यदि 5x + 22 = 57 हो, तो x क्या है?',
  'If 5x + 27 = 67, what is x?':
      'यदि 5x + 27 = 67 हो, तो x क्या है?',
  'If 6 pens cost ₹216, how much do 11 pens cost?':
      'यदि 6 कलमों का मूल्य ₹216 है, तो 11 कलमों का मूल्य कितना होगा?',
  'If 6x + 16 = 112, what is x?':
      'यदि 6x + 16 = 112 हो, तो x क्या है?',
  'If 6x + 23 = 83, what is x?':
      'यदि 6x + 23 = 83 हो, तो x क्या है?',
  'If 8 pens cost ₹160, how much do 9 pens cost?':
      'यदि 8 कलमों का मूल्य ₹160 है, तो 9 कलमों का मूल्य कितना होगा?',
  'If 8 pens cost ₹192, how much do 7 pens cost?':
      'यदि 8 कलमों का मूल्य ₹192 है, तो 7 कलमों का मूल्य कितना होगा?',
  'If 8 pens cost ₹360, how much do 11 pens cost?':
      'यदि 8 कलमों का मूल्य ₹360 है, तो 11 कलमों का मूल्य कितना होगा?',
  'If 8x + 16 = 112, what is x?':
      'यदि 8x + 16 = 112 हो, तो x क्या है?',
  'If 8x + 6 = 126, what is x?':
      'यदि 8x + 6 = 126 हो, तो x क्या है?',
  'If 9x + 19 = 127, what is x?':
      'यदि 9x + 19 = 127 हो, तो x क्या है?',
  'If 9x + 24 = 141, what is x?':
      'यदि 9x + 24 = 141 हो, तो x क्या है?',
  'If 9x + 30 = 156, what is x?':
      'यदि 9x + 30 = 156 हो, तो x क्या है?',
  'In an AP whose first term is 10 and common difference is 3, what is the 17th term?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 10 और सार्व अंतर 3 है, उसका 17वाँ पद क्या है?',
  'In an AP whose first term is 10 and common difference is 4, what is the 9th term?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 10 और सार्व अंतर 4 है, उसका 9वाँ पद क्या है?',
  'In an AP whose first term is 11 and common difference is 3, what is the 14th term?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 11 और सार्व अंतर 3 है, उसका 14वाँ पद क्या है?',
  'In an AP whose first term is 11 and common difference is 5, what is the 20th term?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 11 और सार्व अंतर 5 है, उसका 20वाँ पद क्या है?',
  'In an AP whose first term is 11 and common difference is 6, what is the 13th term?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 11 और सार्व अंतर 6 है, उसका 13वाँ पद क्या है?',
  'In an AP whose first term is 11 and common difference is 6, what is the 14th term?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 11 और सार्व अंतर 6 है, उसका 14वाँ पद क्या है?',
  'In an AP whose first term is 13 and common difference is 4, what is the 14th term?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 13 और सार्व अंतर 4 है, उसका 14वाँ पद क्या है?',
  'In an AP whose first term is 13 and common difference is 4, what is the 18th term?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 13 और सार्व अंतर 4 है, उसका 18वाँ पद क्या है?',
  'In an AP whose first term is 14 and common difference is -3, what is the 15th term?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 14 और सार्व अंतर -3 है, उसका 15वाँ पद क्या है?',
  'In an AP whose first term is 14 and common difference is 2, what is the 15th term?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 14 और सार्व अंतर 2 है, उसका 15वाँ पद क्या है?',
  'In an AP whose first term is 14 and common difference is 6, what is the 14th term?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 14 और सार्व अंतर 6 है, उसका 14वाँ पद क्या है?',
  'In an AP whose first term is 14 and common difference is 7, what is the 16th term?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 14 और सार्व अंतर 7 है, उसका 16वाँ पद क्या है?',
  'In an AP whose first term is 2 and common difference is 4, what is the 13th term?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 2 और सार्व अंतर 4 है, उसका 13वाँ पद क्या है?',
  'In an AP whose first term is 2 and common difference is 5, what is the 18th term?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 2 और सार्व अंतर 5 है, उसका 18वाँ पद क्या है?',
  'In an AP whose first term is 3 and common difference is 5, what is the 18th term?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 3 और सार्व अंतर 5 है, उसका 18वाँ पद क्या है?',
  'In an AP whose first term is 3 and common difference is 5, what is the 6th term?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 3 और सार्व अंतर 5 है, उसका 6वाँ पद क्या है?',
  'In an AP whose first term is 4 and common difference is 3, what is the 8th term?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 4 और सार्व अंतर 3 है, उसका 8वाँ पद क्या है?',
  'In an AP whose first term is 5 and common difference is -2, what is the 11th term?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 5 और सार्व अंतर -2 है, उसका 11वाँ पद क्या है?',
  'In an AP whose first term is 5 and common difference is -3, what is the 8th term?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 5 और सार्व अंतर -3 है, उसका 8वाँ पद क्या है?',
  'In an AP whose first term is 5 and common difference is 3, what is the 10th term?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 5 और सार्व अंतर 3 है, उसका 10वाँ पद क्या है?',
  'In an AP whose first term is 7 and common difference is -2, what is the 19th term?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 7 और सार्व अंतर -2 है, उसका 19वाँ पद क्या है?',
  'In an AP whose first term is 7 and common difference is -3, what is the 14th term?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 7 और सार्व अंतर -3 है, उसका 14वाँ पद क्या है?',
  'In an AP whose first term is 7 and common difference is 5, what is the 11th term?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 7 और सार्व अंतर 5 है, उसका 11वाँ पद क्या है?',
  'In an AP whose first term is 7 and common difference is 5, what is the 15th term?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 7 और सार्व अंतर 5 है, उसका 15वाँ पद क्या है?',
  'In an AP whose first term is 9 and common difference is 4, what is the 10th term?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 9 और सार्व अंतर 4 है, उसका 10वाँ पद क्या है?',
  'Taking π as 22/7, what is the area of a circle of radius 14 cm?':
      'π = 22/7 लेते हुए, 14 cm त्रिज्या वाले वृत्त का क्षेत्रफल क्या है?',
  'Taking π as 22/7, what is the area of a circle of radius 21 cm?':
      'π = 22/7 लेते हुए, 21 cm त्रिज्या वाले वृत्त का क्षेत्रफल क्या है?',
  'Taking π as 22/7, what is the area of a circle of radius 28 cm?':
      'π = 22/7 लेते हुए, 28 cm त्रिज्या वाले वृत्त का क्षेत्रफल क्या है?',
  'Taking π as 22/7, what is the area of a circle of radius 35 cm?':
      'π = 22/7 लेते हुए, 35 cm त्रिज्या वाले वृत्त का क्षेत्रफल क्या है?',
  'Taking π as 22/7, what is the area of a circle of radius 7 cm?':
      'π = 22/7 लेते हुए, 7 cm त्रिज्या वाले वृत्त का क्षेत्रफल क्या है?',
  'Taking π as 22/7, what is the circumference of a circle of radius 14 cm?':
      'π = 22/7 लेते हुए, 14 cm त्रिज्या वाले वृत्त की परिधि क्या है?',
  'Taking π as 22/7, what is the circumference of a circle of radius 21 cm?':
      'π = 22/7 लेते हुए, 21 cm त्रिज्या वाले वृत्त की परिधि क्या है?',
  'Taking π as 22/7, what is the circumference of a circle of radius 28 cm?':
      'π = 22/7 लेते हुए, 28 cm त्रिज्या वाले वृत्त की परिधि क्या है?',
  'Taking π as 22/7, what is the circumference of a circle of radius 35 cm?':
      'π = 22/7 लेते हुए, 35 cm त्रिज्या वाले वृत्त की परिधि क्या है?',
  'Taking π as 22/7, what is the circumference of a circle of radius 7 cm?':
      'π = 22/7 लेते हुए, 7 cm त्रिज्या वाले वृत्त की परिधि क्या है?',
  'Taking π as 22/7, what is the curved surface area of a cylinder of radius 14 cm and height 5 cm?':
      'π = 22/7 लेते हुए, 14 cm त्रिज्या और 5 cm ऊँचाई वाले बेलन का वक्र पृष्ठीय क्षेत्रफल क्या है?',
  'Taking π as 22/7, what is the curved surface area of a cylinder of radius 21 cm and height 4 cm?':
      'π = 22/7 लेते हुए, 21 cm त्रिज्या और 4 cm ऊँचाई वाले बेलन का वक्र पृष्ठीय क्षेत्रफल क्या है?',
  'Taking π as 22/7, what is the curved surface area of a cylinder of radius 7 cm and height 10 cm?':
      'π = 22/7 लेते हुए, 7 cm त्रिज्या और 10 cm ऊँचाई वाले बेलन का वक्र पृष्ठीय क्षेत्रफल क्या है?',
  'Taking π as 22/7, what is the curved surface area of a cylinder of radius 7 cm and height 20 cm?':
      'π = 22/7 लेते हुए, 7 cm त्रिज्या और 20 cm ऊँचाई वाले बेलन का वक्र पृष्ठीय क्षेत्रफल क्या है?',
  'Taking π as 22/7, what is the volume of a cylinder of radius 14 cm and height 5 cm?':
      'π = 22/7 लेते हुए, 14 cm त्रिज्या और 5 cm ऊँचाई वाले बेलन का आयतन क्या है?',
  'Taking π as 22/7, what is the volume of a cylinder of radius 21 cm and height 4 cm?':
      'π = 22/7 लेते हुए, 21 cm त्रिज्या और 4 cm ऊँचाई वाले बेलन का आयतन क्या है?',
  'Taking π as 22/7, what is the volume of a cylinder of radius 7 cm and height 10 cm?':
      'π = 22/7 लेते हुए, 7 cm त्रिज्या और 10 cm ऊँचाई वाले बेलन का आयतन क्या है?',
  'Taking π as 22/7, what is the volume of a cylinder of radius 7 cm and height 20 cm?':
      'π = 22/7 लेते हुए, 7 cm त्रिज्या और 20 cm ऊँचाई वाले बेलन का आयतन क्या है?',
  'The average of 4 numbers is 48. What is their total?':
      '4 संख्याओं का औसत 48 है। उनका योग क्या है?',
  'The average of 4 numbers is 60. What is their total?':
      '4 संख्याओं का औसत 60 है। उनका योग क्या है?',
  'The average of 4 numbers is 64. What is their total?':
      '4 संख्याओं का औसत 64 है। उनका योग क्या है?',
  'The average of 5 numbers is 24. What is their total?':
      '5 संख्याओं का औसत 24 है। उनका योग क्या है?',
  'The average of 5 numbers is 63. What is their total?':
      '5 संख्याओं का औसत 63 है। उनका योग क्या है?',
  'The average of 5 numbers is 64. What is their total?':
      '5 संख्याओं का औसत 64 है। उनका योग क्या है?',
  'Two numbers have HCF 12 and LCM 348. What is the product of the two numbers?':
      'दो संख्याओं का महत्तम समापवर्तक 12 और लघुत्तम समापवर्त्य 348 है। उनका गुणनफल क्या है?',
  'Two numbers have HCF 12 and LCM 660. What is the product of the two numbers?':
      'दो संख्याओं का महत्तम समापवर्तक 12 और लघुत्तम समापवर्त्य 660 है। उनका गुणनफल क्या है?',
  'Two numbers have HCF 12 and LCM 792. What is the product of the two numbers?':
      'दो संख्याओं का महत्तम समापवर्तक 12 और लघुत्तम समापवर्त्य 792 है। उनका गुणनफल क्या है?',
  'Two numbers have HCF 12 and LCM 960. What is the product of the two numbers?':
      'दो संख्याओं का महत्तम समापवर्तक 12 और लघुत्तम समापवर्त्य 960 है। उनका गुणनफल क्या है?',
  'Two numbers have HCF 3 and LCM 186. What is the product of the two numbers?':
      'दो संख्याओं का महत्तम समापवर्तक 3 और लघुत्तम समापवर्त्य 186 है। उनका गुणनफल क्या है?',
  'Two numbers have HCF 4 and LCM 348. What is the product of the two numbers?':
      'दो संख्याओं का महत्तम समापवर्तक 4 और लघुत्तम समापवर्त्य 348 है। उनका गुणनफल क्या है?',
  'Two numbers have HCF 4 and LCM 84. What is the product of the two numbers?':
      'दो संख्याओं का महत्तम समापवर्तक 4 और लघुत्तम समापवर्त्य 84 है। उनका गुणनफल क्या है?',
  'Two numbers have HCF 6 and LCM 390. What is the product of the two numbers?':
      'दो संख्याओं का महत्तम समापवर्तक 6 और लघुत्तम समापवर्त्य 390 है। उनका गुणनफल क्या है?',
  'Two numbers have HCF 8 and LCM 384. What is the product of the two numbers?':
      'दो संख्याओं का महत्तम समापवर्तक 8 और लघुत्तम समापवर्त्य 384 है। उनका गुणनफल क्या है?',
  'Two numbers have HCF 8 and LCM 672. What is the product of the two numbers?':
      'दो संख्याओं का महत्तम समापवर्तक 8 और लघुत्तम समापवर्त्य 672 है। उनका गुणनफल क्या है?',
  'What comes next: 10, 15, 20, 25, ?':
      'आगे क्या आएगा: 10, 15, 20, 25, ?',
  'What comes next: 10, 21, 32, 43, ?':
      'आगे क्या आएगा: 10, 21, 32, 43, ?',
  'What comes next: 13, 19, 25, 31, ?':
      'आगे क्या आएगा: 13, 19, 25, 31, ?',
  'What comes next: 14, 22, 30, 38, ?':
      'आगे क्या आएगा: 14, 22, 30, 38, ?',
  'What comes next: 14, 24, 34, 44, ?':
      'आगे क्या आएगा: 14, 24, 34, 44, ?',
  'What comes next: 15, 17, 19, 21, ?':
      'आगे क्या आएगा: 15, 17, 19, 21, ?',
  'What comes next: 2, 4, 8, 16, ?':
      'आगे क्या आएगा: 2, 4, 8, 16, ?',
  'What comes next: 2, 9, 16, 23, ?':
      'आगे क्या आएगा: 2, 9, 16, 23, ?',
  'What comes next: 3, 11, 19, 27, ?':
      'आगे क्या आएगा: 3, 11, 19, 27, ?',
  'What comes next: 3, 6, 12, 24, ?':
      'आगे क्या आएगा: 3, 6, 12, 24, ?',
  'What comes next: 4, 12, 36, 108, ?':
      'आगे क्या आएगा: 4, 12, 36, 108, ?',
  'What comes next: 4, 8, 16, 32, ?':
      'आगे क्या आएगा: 4, 8, 16, 32, ?',
  'What comes next: 5, 10, 20, 40, ?':
      'आगे क्या आएगा: 5, 10, 20, 40, ?',
  'What comes next: 5, 15, 45, 135, ?':
      'आगे क्या आएगा: 5, 15, 45, 135, ?',
  'What comes next: 6, 10, 14, 18, ?':
      'आगे क्या आएगा: 6, 10, 14, 18, ?',
  'What comes next: 6, 14, 22, 30, ?':
      'आगे क्या आएगा: 6, 14, 22, 30, ?',
  'What comes next: 9, 11, 13, 15, ?':
      'आगे क्या आएगा: 9, 11, 13, 15, ?',
  'What comes next: 9, 13, 17, 21, ?':
      'आगे क्या आएगा: 9, 13, 17, 21, ?',
  'What is 1/2 as a percentage?':
      '1/2 कितने प्रतिशत है?',
  'What is 1/4 as a percentage?':
      '1/4 कितने प्रतिशत है?',
  'What is 1/5 as a percentage?':
      '1/5 कितने प्रतिशत है?',
  'What is 10% of 160?':
      '160 का 10% कितना है?',
  'What is 10% of 400?':
      '400 का 10% कितना है?',
  'What is 10²?':
      '10² कितना होता है?',
  'What is 11²?':
      '11² कितना होता है?',
  'What is 12% of 800?':
      '800 का 12% कितना है?',
  'What is 120 ÷ 4?':
      '120 ÷ 4 कितना होता है?',
  'What is 12²?':
      '12² कितना होता है?',
  'What is 13 × 13?':
      '13 × 13 कितना होता है?',
  'What is 136 + 501?':
      '136 + 501 कितना होता है?',
  'What is 13²?':
      '13² कितना होता है?',
  'What is 147 ÷ 7?':
      '147 ÷ 7 कितना होता है?',
  'What is 15% of 80?':
      '80 का 15% कितना है?',
  'What is 192 ÷ 12?':
      '192 ÷ 12 कितना होता है?',
  'What is 192 ÷ 16?':
      '192 ÷ 16 कितना होता है?',
  'What is 20% of 120?':
      '120 का 20% कितना है?',
  'What is 20% of 200?':
      '200 का 20% कितना है?',
  'What is 20% of 80?':
      '80 का 20% कितना है?',
  'What is 208 ÷ 16?':
      '208 ÷ 16 कितना होता है?',
  'What is 21 × 13?':
      '21 × 13 कितना होता है?',
  'What is 217 ÷ 7?':
      '217 ÷ 7 कितना होता है?',
  'What is 25 × 25?':
      '25 × 25 कितना होता है?',
  'What is 25% of 500?':
      '500 का 25% कितना है?',
  'What is 260 ÷ 10?':
      '260 ÷ 10 कितना होता है?',
  'What is 266 ÷ 14?':
      '266 ÷ 14 कितना होता है?',
  'What is 2²?':
      '2² कितना होता है?',
  'What is 2³?':
      '2³ कितना होता है?',
  'What is 3! (that is, 3 factorial)?':
      '3! (अर्थात् 3 का क्रमगुणित) कितना होता है?',
  'What is 3/4 as a percentage?':
      '3/4 कितने प्रतिशत है?',
  'What is 3/5 as a percentage?':
      '3/5 कितने प्रतिशत है?',
  'What is 30% of 150?':
      '150 का 30% कितना है?',
  'What is 31 × 11?':
      '31 × 11 कितना होता है?',
  'What is 34 × 11?':
      '34 × 11 कितना होता है?',
  'What is 340 + 676?':
      '340 + 676 कितना होता है?',
  'What is 37 × 26?':
      '37 × 26 कितना होता है?',
  'What is 374 ÷ 17?':
      '374 ÷ 17 कितना होता है?',
  'What is 38 × 21?':
      '38 × 21 कितना होता है?',
  'What is 396 ÷ 11?':
      '396 ÷ 11 कितना होता है?',
  'What is 3²?':
      '3² कितना होता है?',
  'What is 3³?':
      '3³ कितना होता है?',
  'What is 4! (that is, 4 factorial)?':
      '4! (अर्थात् 4 का क्रमगुणित) कितना होता है?',
  'What is 40% of 300?':
      '300 का 40% कितना है?',
  'What is 407 + 131?':
      '407 + 131 कितना होता है?',
  'What is 411 + 803?':
      '411 + 803 कितना होता है?',
  'What is 42 × 24?':
      '42 × 24 कितना होता है?',
  'What is 420 ÷ 14?':
      '420 ÷ 14 कितना होता है?',
  'What is 430 + 651?':
      '430 + 651 कितना होता है?',
  'What is 465 + 701?':
      '465 + 701 कितना होता है?',
  'What is 478 − 388?':
      '478 − 388 कितना होता है?',
  'What is 486 ÷ 18?':
      '486 ÷ 18 कितना होता है?',
  'What is 49 × 11?':
      '49 × 11 कितना होता है?',
  'What is 4²?':
      '4² कितना होता है?',
  'What is 4³?':
      '4³ कितना होता है?',
  'What is 5! (that is, 5 factorial)?':
      '5! (अर्थात् 5 का क्रमगुणित) कितना होता है?',
  'What is 5% of 40?':
      '40 का 5% कितना है?',
  'What is 5% of 800?':
      '800 का 5% कितना है?',
  'What is 50% of 400?':
      '400 का 50% कितना है?',
  'What is 515 − 218?':
      '515 − 218 कितना होता है?',
  'What is 575 − 302?':
      '575 − 302 कितना होता है?',
  'What is 581 + 154?':
      '581 + 154 कितना होता है?',
  'What is 584 + 389?':
      '584 + 389 कितना होता है?',
  'What is 591 − 231?':
      '591 − 231 कितना होता है?',
  'What is 5²?':
      '5² कितना होता है?',
  'What is 5³?':
      '5³ कितना होता है?',
  'What is 6! (that is, 6 factorial)?':
      '6! (अर्थात् 6 का क्रमगुणित) कितना होता है?',
  'What is 60% of 600?':
      '600 का 60% कितना है?',
  'What is 61 × 22?':
      '61 × 22 कितना होता है?',
  'What is 614 + 488?':
      '614 + 488 कितना होता है?',
  'What is 614 − 211?':
      '614 − 211 कितना होता है?',
  'What is 63 × 26?':
      '63 × 26 कितना होता है?',
  'What is 630 ÷ 18?':
      '630 ÷ 18 कितना होता है?',
  'What is 630 − 285?':
      '630 − 285 कितना होता है?',
  'What is 637 + 701?':
      '637 + 701 कितना होता है?',
  'What is 649 − 555?':
      '649 − 555 कितना होता है?',
  'What is 65 × 16?':
      '65 × 16 कितना होता है?',
  'What is 656 − 520?':
      '656 − 520 कितना होता है?',
  'What is 66 × 29?':
      '66 × 29 कितना होता है?',
  'What is 678 − 121?':
      '678 − 121 कितना होता है?',
  'What is 68 × 12?':
      '68 × 12 कितना होता है?',
  'What is 69 × 28?':
      '69 × 28 कितना होता है?',
  'What is 6²?':
      '6² कितना होता है?',
  'What is 6³?':
      '6³ कितना होता है?',
  'What is 7 × 8?':
      '7 × 8 कितना होता है?',
  'What is 7! (that is, 7 factorial)?':
      '7! (अर्थात् 7 का क्रमगुणित) कितना होता है?',
  'What is 7/10 as a percentage?':
      '7/10 कितने प्रतिशत है?',
  'What is 71 × 21?':
      '71 × 21 कितना होता है?',
  'What is 717 − 147?':
      '717 − 147 कितना होता है?',
  'What is 72 ÷ 9?':
      '72 ÷ 9 कितना होता है?',
  'What is 733 − 193?':
      '733 − 193 कितना होता है?',
  'What is 75% of 40?':
      '40 का 75% कितना है?',
  'What is 76 × 21?':
      '76 × 21 कितना होता है?',
  'What is 765 + 475?':
      '765 + 475 कितना होता है?',
  'What is 768 + 697?':
      '768 + 697 कितना होता है?',
  'What is 776 − 608?':
      '776 − 608 कितना होता है?',
  'What is 7²?':
      '7² कितना होता है?',
  'What is 7³?':
      '7³ कितना होता है?',
  'What is 8! (that is, 8 factorial)?':
      '8! (अर्थात् 8 का क्रमगुणित) कितना होता है?',
  'What is 816 − 704?':
      '816 − 704 कितना होता है?',
  'What is 83 × 22?':
      '83 × 22 कितना होता है?',
  'What is 85 × 14?':
      '85 × 14 कितना होता है?',
  'What is 86 × 28?':
      '86 × 28 कितना होता है?',
  'What is 867 + 700?':
      '867 + 700 कितना होता है?',
  'What is 87 × 19?':
      '87 × 19 कितना होता है?',
  'What is 875 + 446?':
      '875 + 446 कितना होता है?',
  'What is 880 − 564?':
      '880 − 564 कितना होता है?',
  'What is 881 + 253?':
      '881 + 253 कितना होता है?',
  'What is 89 × 25?':
      '89 × 25 कितना होता है?',
  'What is 8²?':
      '8² कितना होता है?',
  'What is 8³?':
      '8³ कितना होता है?',
  'What is 907 − 424?':
      '907 − 424 कितना होता है?',
  'What is 924 + 641?':
      '924 + 641 कितना होता है?',
  'What is 944 + 525?':
      '944 + 525 कितना होता है?',
  'What is 971 + 248?':
      '971 + 248 कितना होता है?',
  'What is 984 − 353?':
      '984 − 353 कितना होता है?',
  'What is 9²?':
      '9² कितना होता है?',
  'What is 9³?':
      '9³ कितना होता है?',
  'What is the HCF of 10 and 15?':
      '10 और 15 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 12 and 18?':
      '12 और 18 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 12 and 68?':
      '12 और 68 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 14 and 21?':
      '14 और 21 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 14 and 52?':
      '14 और 52 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 15 and 25?':
      '15 और 25 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 16 and 24?':
      '16 और 24 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 18 and 27?':
      '18 और 27 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 20 and 30?':
      '20 और 30 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 24 and 36?':
      '24 और 36 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 28 and 42?':
      '28 और 42 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 29 and 45?':
      '29 और 45 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 32 and 48?':
      '32 और 48 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 33 and 24?':
      '33 और 24 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 33 and 44?':
      '33 और 44 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 37 and 40?':
      '37 और 40 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 40 and 50?':
      '40 और 50 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 44 and 31?':
      '44 और 31 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 44 and 66?':
      '44 और 66 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 45 and 60?':
      '45 और 60 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 51 and 86?':
      '51 और 86 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 54 and 28?':
      '54 और 28 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 56 and 25?':
      '56 और 25 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 58 and 14?':
      '58 और 14 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 60 and 50?':
      '60 और 50 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 62 and 14?':
      '62 और 14 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 62 and 77?':
      '62 और 77 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 65 and 54?':
      '65 और 54 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 67 and 34?':
      '67 और 34 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 67 and 49?':
      '67 और 49 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 69 and 82?':
      '69 और 82 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 73 and 89?':
      '73 और 89 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 8 and 12?':
      '8 और 12 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 82 and 15?':
      '82 और 15 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 84 and 74?':
      '84 और 74 का महत्तम समापवर्तक क्या है?',
  'What is the HCF of 9 and 12?':
      '9 और 12 का महत्तम समापवर्तक क्या है?',
  'What is the LCM of 10 and 15?':
      '10 और 15 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 12 and 18?':
      '12 और 18 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 12 and 68?':
      '12 और 68 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 14 and 21?':
      '14 और 21 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 14 and 52?':
      '14 और 52 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 15 and 25?':
      '15 और 25 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 16 and 24?':
      '16 और 24 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 18 and 27?':
      '18 और 27 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 20 and 30?':
      '20 और 30 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 24 and 36?':
      '24 और 36 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 28 and 42?':
      '28 और 42 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 29 and 45?':
      '29 और 45 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 32 and 48?':
      '32 और 48 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 33 and 24?':
      '33 और 24 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 33 and 44?':
      '33 और 44 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 37 and 40?':
      '37 और 40 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 4 and 6?':
      '4 और 6 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 40 and 50?':
      '40 और 50 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 44 and 31?':
      '44 और 31 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 44 and 66?':
      '44 और 66 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 45 and 60?':
      '45 और 60 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 54 and 28?':
      '54 और 28 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 56 and 25?':
      '56 और 25 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 58 and 14?':
      '58 और 14 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 60 and 50?':
      '60 और 50 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 62 and 14?':
      '62 और 14 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 8 and 12?':
      '8 और 12 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 82 and 15?':
      '82 और 15 का लघुत्तम समापवर्त्य क्या है?',
  'What is the LCM of 9 and 12?':
      '9 और 12 का लघुत्तम समापवर्त्य क्या है?',
  'What is the area of a rectangle 12 cm by 7 cm?':
      '12 cm × 7 cm के आयत का क्षेत्रफल क्या है?',
  'What is the area of a rectangle 14 cm by 9 cm?':
      '14 cm × 9 cm के आयत का क्षेत्रफल क्या है?',
  'What is the area of a rectangle 15 cm by 4 cm?':
      '15 cm × 4 cm के आयत का क्षेत्रफल क्या है?',
  'What is the area of a rectangle 20 cm by 11 cm?':
      '20 cm × 11 cm के आयत का क्षेत्रफल क्या है?',
  'What is the area of a rectangle 8 cm by 5 cm?':
      '8 cm × 5 cm के आयत का क्षेत्रफल क्या है?',
  'What is the area of a rectangle 9 cm by 6 cm?':
      '9 cm × 6 cm के आयत का क्षेत्रफल क्या है?',
  'What is the area of a square of side 10 cm?':
      '10 cm भुजा वाले वर्ग का क्षेत्रफल क्या है?',
  'What is the area of a square of side 11 cm?':
      '11 cm भुजा वाले वर्ग का क्षेत्रफल क्या है?',
  'What is the area of a square of side 5 cm?':
      '5 cm भुजा वाले वर्ग का क्षेत्रफल क्या है?',
  'What is the area of a square of side 6 cm?':
      '6 cm भुजा वाले वर्ग का क्षेत्रफल क्या है?',
  'What is the area of a square of side 7 cm?':
      '7 cm भुजा वाले वर्ग का क्षेत्रफल क्या है?',
  'What is the area of a square of side 8 cm?':
      '8 cm भुजा वाले वर्ग का क्षेत्रफल क्या है?',
  'What is the area of a square of side 9 cm?':
      '9 cm भुजा वाले वर्ग का क्षेत्रफल क्या है?',
  'What is the area of a triangle with base 10 cm and height 6 cm?':
      '10 cm आधार और 6 cm ऊँचाई वाले त्रिभुज का क्षेत्रफल क्या है?',
  'What is the area of a triangle with base 12 cm and height 8 cm?':
      '12 cm आधार और 8 cm ऊँचाई वाले त्रिभुज का क्षेत्रफल क्या है?',
  'What is the area of a triangle with base 14 cm and height 5 cm?':
      '14 cm आधार और 5 cm ऊँचाई वाले त्रिभुज का क्षेत्रफल क्या है?',
  'What is the area of a triangle with base 16 cm and height 9 cm?':
      '16 cm आधार और 9 cm ऊँचाई वाले त्रिभुज का क्षेत्रफल क्या है?',
  'What is the average of 46, 55, 60, 43?':
      '46, 55, 60, 43 का औसत क्या है?',
  'What is the average of 57, 56, 13?':
      '57, 56, 13 का औसत क्या है?',
  'What is the average of 7, 10, 53, 56, 34?':
      '7, 10, 53, 56, 34 का औसत क्या है?',
  'What is the common difference of the AP 3, 10, 17, 24, …?':
      'समांतर श्रेढ़ी 3, 10, 17, 24, … का सार्व अंतर क्या है?',
  'What is the common difference of the AP 3, 7, 11, 15, …?':
      'समांतर श्रेढ़ी 3, 7, 11, 15, … का सार्व अंतर क्या है?',
  'What is the common difference of the AP 4, 10, 16, 22, …?':
      'समांतर श्रेढ़ी 4, 10, 16, 22, … का सार्व अंतर क्या है?',
  'What is the common difference of the AP 4, 9, 14, 19, …?':
      'समांतर श्रेढ़ी 4, 9, 14, 19, … का सार्व अंतर क्या है?',
  'What is the common difference of the AP 5, 10, 15, 20, …?':
      'समांतर श्रेढ़ी 5, 10, 15, 20, … का सार्व अंतर क्या है?',
  'What is the common difference of the AP 5, 11, 17, 23, …?':
      'समांतर श्रेढ़ी 5, 11, 17, 23, … का सार्व अंतर क्या है?',
  'What is the common difference of the AP 5, 8, 11, 14, …?':
      'समांतर श्रेढ़ी 5, 8, 11, 14, … का सार्व अंतर क्या है?',
  'What is the common difference of the AP 6, 10, 14, 18, …?':
      'समांतर श्रेढ़ी 6, 10, 14, 18, … का सार्व अंतर क्या है?',
  'What is the common difference of the AP 6, 11, 16, 21, …?':
      'समांतर श्रेढ़ी 6, 11, 16, 21, … का सार्व अंतर क्या है?',
  'What is the common difference of the AP 6, 12, 18, 24, …?':
      'समांतर श्रेढ़ी 6, 12, 18, 24, … का सार्व अंतर क्या है?',
  'What is the common difference of the AP 6, 9, 12, 15, …?':
      'समांतर श्रेढ़ी 6, 9, 12, 15, … का सार्व अंतर क्या है?',
  'What is the common difference of the AP 8, 14, 20, 26, …?':
      'समांतर श्रेढ़ी 8, 14, 20, 26, … का सार्व अंतर क्या है?',
  'What is the common difference of the AP 8, 15, 22, 29, …?':
      'समांतर श्रेढ़ी 8, 15, 22, 29, … का सार्व अंतर क्या है?',
  'What is the cube root of 1000?':
      '1000 का घनमूल क्या है?',
  'What is the cube root of 125?':
      '125 का घनमूल क्या है?',
  'What is the cube root of 216?':
      '216 का घनमूल क्या है?',
  'What is the cube root of 27?':
      '27 का घनमूल क्या है?',
  'What is the cube root of 343?':
      '343 का घनमूल क्या है?',
  'What is the cube root of 512?':
      '512 का घनमूल क्या है?',
  'What is the cube root of 64?':
      '64 का घनमूल क्या है?',
  'What is the cube root of 729?':
      '729 का घनमूल क्या है?',
  'What is the cube root of 8?':
      '8 का घनमूल क्या है?',
  'What is the discriminant of 2x² + 1x + 9 = 0?':
      '2x² + 1x + 9 = 0 का विविक्तकर क्या है?',
  'What is the discriminant of 2x² + 2x + 7 = 0?':
      '2x² + 2x + 7 = 0 का विविक्तकर क्या है?',
  'What is the discriminant of 2x² + 4x + 7 = 0?':
      '2x² + 4x + 7 = 0 का विविक्तकर क्या है?',
  'What is the discriminant of 2x² + 7x + 3 = 0?':
      '2x² + 7x + 3 = 0 का विविक्तकर क्या है?',
  'What is the discriminant of 2x² + 9x + 9 = 0?':
      '2x² + 9x + 9 = 0 का विविक्तकर क्या है?',
  'What is the discriminant of 2x² - 2x + 2 = 0?':
      '2x² - 2x + 2 = 0 का विविक्तकर क्या है?',
  'What is the discriminant of 2x² - 4x + 3 = 0?':
      '2x² - 4x + 3 = 0 का विविक्तकर क्या है?',
  'What is the discriminant of 3x² + 2x - 8 = 0?':
      '3x² + 2x - 8 = 0 का विविक्तकर क्या है?',
  'What is the discriminant of 3x² + 7x + 8 = 0?':
      '3x² + 7x + 8 = 0 का विविक्तकर क्या है?',
  'What is the discriminant of 3x² - 1x - 2 = 0?':
      '3x² - 1x - 2 = 0 का विविक्तकर क्या है?',
  'What is the discriminant of 3x² - 4x - 6 = 0?':
      '3x² - 4x - 6 = 0 का विविक्तकर क्या है?',
  'What is the discriminant of x² + 1x - 7 = 0?':
      'x² + 1x - 7 = 0 का विविक्तकर क्या है?',
  'What is the discriminant of x² + 2x - 3 = 0?':
      'x² + 2x - 3 = 0 का विविक्तकर क्या है?',
  'What is the discriminant of x² + 7x - 5 = 0?':
      'x² + 7x - 5 = 0 का विविक्तकर क्या है?',
  'What is the discriminant of x² + 8x - 1 = 0?':
      'x² + 8x - 1 = 0 का विविक्तकर क्या है?',
  'What is the discriminant of x² - 1x + 4 = 0?':
      'x² - 1x + 4 = 0 का विविक्तकर क्या है?',
  'What is the discriminant of x² - 2x + 4 = 0?':
      'x² - 2x + 4 = 0 का विविक्तकर क्या है?',
  'What is the discriminant of x² - 2x - 9 = 0?':
      'x² - 2x - 9 = 0 का विविक्तकर क्या है?',
  'What is the discriminant of x² - 3x - 2 = 0?':
      'x² - 3x - 2 = 0 का विविक्तकर क्या है?',
  'What is the discriminant of x² - 5x + 2 = 0?':
      'x² - 5x + 2 = 0 का विविक्तकर क्या है?',
  'What is the discriminant of x² - 7x + 2 = 0?':
      'x² - 7x + 2 = 0 का विविक्तकर क्या है?',
  'What is the discriminant of x² - 9x - 3 = 0?':
      'x² - 9x - 3 = 0 का विविक्तकर क्या है?',
  'What is the distance between the points (0, 3) and (5, 15)?':
      'बिंदुओं (0, 3) और (5, 15) के बीच की दूरी क्या है?',
  'What is the distance between the points (1, 2) and (10, 14)?':
      'बिंदुओं (1, 2) और (10, 14) के बीच की दूरी क्या है?',
  'What is the distance between the points (1, 2) and (7, 10)?':
      'बिंदुओं (1, 2) और (7, 10) के बीच की दूरी क्या है?',
  'What is the distance between the points (3, 1) and (11, 16)?':
      'बिंदुओं (3, 1) और (11, 16) के बीच की दूरी क्या है?',
  'What is the distance between the points (3, 5) and (6, 9)?':
      'बिंदुओं (3, 5) और (6, 9) के बीच की दूरी क्या है?',
  'What is the distance between the points (4, 0) and (11, 24)?':
      'बिंदुओं (4, 0) और (11, 24) के बीच की दूरी क्या है?',
  'What is the distance of the point (3, 4) from the origin?':
      'बिंदु (3, 4) की मूल बिंदु से दूरी क्या है?',
  'What is the distance of the point (5, 12) from the origin?':
      'बिंदु (5, 12) की मूल बिंदु से दूरी क्या है?',
  'What is the distance of the point (6, 8) from the origin?':
      'बिंदु (6, 8) की मूल बिंदु से दूरी क्या है?',
  'What is the distance of the point (7, 24) from the origin?':
      'बिंदु (7, 24) की मूल बिंदु से दूरी क्या है?',
  'What is the distance of the point (8, 15) from the origin?':
      'बिंदु (8, 15) की मूल बिंदु से दूरी क्या है?',
  'What is the distance of the point (9, 12) from the origin?':
      'बिंदु (9, 12) की मूल बिंदु से दूरी क्या है?',
  'What is the mean of 23, 23, 30, 37, 37?':
      '23, 23, 30, 37, 37 का माध्य क्या है?',
  'What is the median of 11, 21, 25, 29, 58?':
      '11, 21, 25, 29, 58 की माध्यिका क्या है?',
  'What is the median of 15, 22, 25, 42, 47?':
      '15, 22, 25, 42, 47 की माध्यिका क्या है?',
  'What is the median of 16, 24, 32, 42, 49?':
      '16, 24, 32, 42, 49 की माध्यिका क्या है?',
  'What is the median of 19, 26, 40, 43, 44, 50, 57?':
      '19, 26, 40, 43, 44, 50, 57 की माध्यिका क्या है?',
  'What is the median of 2, 14, 15, 17, 22, 24, 29?':
      '2, 14, 15, 17, 22, 24, 29 की माध्यिका क्या है?',
  'What is the median of 2, 8, 11, 14, 17, 25, 32, 34, 51?':
      '2, 8, 11, 14, 17, 25, 32, 34, 51 की माध्यिका क्या है?',
  'What is the median of 3, 11, 27, 31, 37, 46, 52?':
      '3, 11, 27, 31, 37, 46, 52 की माध्यिका क्या है?',
  'What is the median of 3, 7, 8, 9, 10, 13, 15, 29, 44?':
      '3, 7, 8, 9, 10, 13, 15, 29, 44 की माध्यिका क्या है?',
  'What is the median of 4, 7, 9, 20, 39, 44, 46, 58, 59?':
      '4, 7, 9, 20, 39, 44, 46, 58, 59 की माध्यिका क्या है?',
  'What is the median of 5, 13, 21, 24, 25, 38, 39?':
      '5, 13, 21, 24, 25, 38, 39 की माध्यिका क्या है?',
  'What is the median of 5, 7, 8, 17, 20, 23, 43, 45, 59?':
      '5, 7, 8, 17, 20, 23, 43, 45, 59 की माध्यिका क्या है?',
  'What is the median of 6, 15, 20, 42, 45, 54, 57?':
      '6, 15, 20, 42, 45, 54, 57 की माध्यिका क्या है?',
  'What is the median of 7, 34, 39, 40, 41?':
      '7, 34, 39, 40, 41 की माध्यिका क्या है?',
  'What is the median of 7, 8, 25, 40, 42?':
      '7, 8, 25, 40, 42 की माध्यिका क्या है?',
  'What is the mode of 10, 14, 26, 28, 28, 28?':
      '10, 14, 26, 28, 28, 28 का बहुलक क्या है?',
  'What is the mode of 17, 18, 18, 18, 25, 26?':
      '17, 18, 18, 18, 25, 26 का बहुलक क्या है?',
  'What is the mode of 2, 14, 19, 19, 19, 24?':
      '2, 14, 19, 19, 19, 24 का बहुलक क्या है?',
  'What is the mode of 3, 14, 19, 22, 22, 22?':
      '3, 14, 19, 22, 22, 22 का बहुलक क्या है?',
  'What is the mode of 5, 6, 18, 27, 27, 27?':
      '5, 6, 18, 27, 27, 27 का बहुलक क्या है?',
  'What is the mode of 5, 8, 8, 8, 19, 26?':
      '5, 8, 8, 8, 19, 26 का बहुलक क्या है?',
  'What is the mode of 6, 15, 21, 24, 24, 24?':
      '6, 15, 21, 24, 24, 24 का बहुलक क्या है?',
  'What is the mode of 7, 11, 18, 29, 29, 29?':
      '7, 11, 18, 29, 29, 29 का बहुलक क्या है?',
  'What is the mode of 8, 14, 20, 21, 21, 21?':
      '8, 14, 20, 21, 21, 21 का बहुलक क्या है?',
  'What is the mode of 9, 11, 19, 26, 26, 26?':
      '9, 11, 19, 26, 26, 26 का बहुलक क्या है?',
  'What is the perimeter of a rectangle 12 cm by 7 cm?':
      '12 cm × 7 cm के आयत का परिमाप क्या है?',
  'What is the perimeter of a rectangle 14 cm by 9 cm?':
      '14 cm × 9 cm के आयत का परिमाप क्या है?',
  'What is the perimeter of a rectangle 15 cm by 4 cm?':
      '15 cm × 4 cm के आयत का परिमाप क्या है?',
  'What is the perimeter of a rectangle 20 cm by 11 cm?':
      '20 cm × 11 cm के आयत का परिमाप क्या है?',
  'What is the perimeter of a rectangle 8 cm by 5 cm?':
      '8 cm × 5 cm के आयत का परिमाप क्या है?',
  'What is the perimeter of a rectangle 9 cm by 6 cm?':
      '9 cm × 6 cm के आयत का परिमाप क्या है?',
  'What is the perimeter of a square of side 10 cm?':
      '10 cm भुजा वाले वर्ग का परिमाप क्या है?',
  'What is the perimeter of a square of side 11 cm?':
      '11 cm भुजा वाले वर्ग का परिमाप क्या है?',
  'What is the perimeter of a square of side 3 cm?':
      '3 cm भुजा वाले वर्ग का परिमाप क्या है?',
  'What is the perimeter of a square of side 5 cm?':
      '5 cm भुजा वाले वर्ग का परिमाप क्या है?',
  'What is the perimeter of a square of side 6 cm?':
      '6 cm भुजा वाले वर्ग का परिमाप क्या है?',
  'What is the perimeter of a square of side 7 cm?':
      '7 cm भुजा वाले वर्ग का परिमाप क्या है?',
  'What is the perimeter of a square of side 8 cm?':
      '8 cm भुजा वाले वर्ग का परिमाप क्या है?',
  'What is the perimeter of a square of side 9 cm?':
      '9 cm भुजा वाले वर्ग का परिमाप क्या है?',
  'What is the product of the roots of x² + 12x + 35 = 0?':
      'x² + 12x + 35 = 0 के मूलों का गुणनफल क्या है?',
  'What is the product of the roots of x² + 13x + 42 = 0?':
      'x² + 13x + 42 = 0 के मूलों का गुणनफल क्या है?',
  'What is the product of the roots of x² + 14x + 48 = 0?':
      'x² + 14x + 48 = 0 के मूलों का गुणनफल क्या है?',
  'What is the product of the roots of x² + 2x - 24 = 0?':
      'x² + 2x - 24 = 0 के मूलों का गुणनफल क्या है?',
  'What is the product of the roots of x² + 3x - 10 = 0?':
      'x² + 3x - 10 = 0 के मूलों का गुणनफल क्या है?',
  'What is the product of the roots of x² - 11x + 24 = 0?':
      'x² - 11x + 24 = 0 के मूलों का गुणनफल क्या है?',
  'What is the product of the roots of x² - 1x - 56 = 0?':
      'x² - 1x - 56 = 0 के मूलों का गुणनफल क्या है?',
  'What is the product of the roots of x² - 2x - 24 = 0?':
      'x² - 2x - 24 = 0 के मूलों का गुणनफल क्या है?',
  'What is the product of the roots of x² - 3x - 10 = 0?':
      'x² - 3x - 10 = 0 के मूलों का गुणनफल क्या है?',
  'What is the product of the roots of x² - 4x - 12 = 0?':
      'x² - 4x - 12 = 0 के मूलों का गुणनफल क्या है?',
  'What is the product of the roots of x² - 5x - 14 = 0?':
      'x² - 5x - 14 = 0 के मूलों का गुणनफल क्या है?',
  'What is the product of the roots of x² - 6x + 5 = 0?':
      'x² - 6x + 5 = 0 के मूलों का गुणनफल क्या है?',
  'What is the product of the roots of x² - 9x + 14 = 0?':
      'x² - 9x + 14 = 0 के मूलों का गुणनफल क्या है?',
  'What is the remainder when 29 is divided by 9?':
      '29 को 9 से भाग देने पर शेषफल क्या है?',
  'What is the remainder when 43 is divided by 7?':
      '43 को 7 से भाग देने पर शेषफल क्या है?',
  'What is the remainder when 46 is divided by 3?':
      '46 को 3 से भाग देने पर शेषफल क्या है?',
  'What is the remainder when 47 is divided by 6?':
      '47 को 6 से भाग देने पर शेषफल क्या है?',
  'What is the remainder when 48 is divided by 11?':
      '48 को 11 से भाग देने पर शेषफल क्या है?',
  'What is the remainder when 54 is divided by 5?':
      '54 को 5 से भाग देने पर शेषफल क्या है?',
  'What is the remainder when 56 is divided by 10?':
      '56 को 10 से भाग देने पर शेषफल क्या है?',
  'What is the remainder when 72 is divided by 7?':
      '72 को 7 से भाग देने पर शेषफल क्या है?',
  'What is the remainder when 73 is divided by 4?':
      '73 को 4 से भाग देने पर शेषफल क्या है?',
  'What is the remainder when 81 is divided by 12?':
      '81 को 12 से भाग देने पर शेषफल क्या है?',
  'What is the remainder when 87 is divided by 8?':
      '87 को 8 से भाग देने पर शेषफल क्या है?',
  'What is the simple interest on ₹1000 at 8% per year for 2 years?':
      '₹1000 पर 8% वार्षिक दर से 2 वर्ष का साधारण ब्याज क्या है?',
  'What is the simple interest on ₹10000 at 8% per year for 3 years?':
      '₹10000 पर 8% वार्षिक दर से 3 वर्ष का साधारण ब्याज क्या है?',
  'What is the simple interest on ₹1500 at 5% per year for 5 years?':
      '₹1500 पर 5% वार्षिक दर से 5 वर्ष का साधारण ब्याज क्या है?',
  'What is the simple interest on ₹2000 at 6% per year for 4 years?':
      '₹2000 पर 6% वार्षिक दर से 4 वर्ष का साधारण ब्याज क्या है?',
  'What is the simple interest on ₹3000 at 10% per year for 5 years?':
      '₹3000 पर 10% वार्षिक दर से 5 वर्ष का साधारण ब्याज क्या है?',
  'What is the simple interest on ₹3000 at 4% per year for 5 years?':
      '₹3000 पर 4% वार्षिक दर से 5 वर्ष का साधारण ब्याज क्या है?',
  'What is the simple interest on ₹3000 at 8% per year for 2 years?':
      '₹3000 पर 8% वार्षिक दर से 2 वर्ष का साधारण ब्याज क्या है?',
  'What is the simple interest on ₹3000 at 8% per year for 3 years?':
      '₹3000 पर 8% वार्षिक दर से 3 वर्ष का साधारण ब्याज क्या है?',
  'What is the simple interest on ₹4000 at 4% per year for 2 years?':
      '₹4000 पर 4% वार्षिक दर से 2 वर्ष का साधारण ब्याज क्या है?',
  'What is the simple interest on ₹5000 at 10% per year for 3 years?':
      '₹5000 पर 10% वार्षिक दर से 3 वर्ष का साधारण ब्याज क्या है?',
  'What is the simple interest on ₹5000 at 12% per year for 3 years?':
      '₹5000 पर 12% वार्षिक दर से 3 वर्ष का साधारण ब्याज क्या है?',
  'What is the smallest prime factor of 15?':
      '15 का सबसे छोटा अभाज्य गुणनखंड क्या है?',
  'What is the smallest prime factor of 21?':
      '21 का सबसे छोटा अभाज्य गुणनखंड क्या है?',
  'What is the smallest prime factor of 33?':
      '33 का सबसे छोटा अभाज्य गुणनखंड क्या है?',
  'What is the smallest prime factor of 35?':
      '35 का सबसे छोटा अभाज्य गुणनखंड क्या है?',
  'What is the smallest prime factor of 39?':
      '39 का सबसे छोटा अभाज्य गुणनखंड क्या है?',
  'What is the smallest prime factor of 51?':
      '51 का सबसे छोटा अभाज्य गुणनखंड क्या है?',
  'What is the smallest prime factor of 55?':
      '55 का सबसे छोटा अभाज्य गुणनखंड क्या है?',
  'What is the smallest prime factor of 57?':
      '57 का सबसे छोटा अभाज्य गुणनखंड क्या है?',
  'What is the square root of 100?':
      '100 का वर्गमूल क्या है?',
  'What is the square root of 121?':
      '121 का वर्गमूल क्या है?',
  'What is the square root of 144?':
      '144 का वर्गमूल क्या है?',
  'What is the square root of 169?':
      '169 का वर्गमूल क्या है?',
  'What is the square root of 16?':
      '16 का वर्गमूल क्या है?',
  'What is the square root of 196?':
      '196 का वर्गमूल क्या है?',
  'What is the square root of 225?':
      '225 का वर्गमूल क्या है?',
  'What is the square root of 256?':
      '256 का वर्गमूल क्या है?',
  'What is the square root of 25?':
      '25 का वर्गमूल क्या है?',
  'What is the square root of 36?':
      '36 का वर्गमूल क्या है?',
  'What is the square root of 400?':
      '400 का वर्गमूल क्या है?',
  'What is the square root of 49?':
      '49 का वर्गमूल क्या है?',
  'What is the square root of 4?':
      '4 का वर्गमूल क्या है?',
  'What is the square root of 625?':
      '625 का वर्गमूल क्या है?',
  'What is the square root of 64?':
      '64 का वर्गमूल क्या है?',
  'What is the square root of 81?':
      '81 का वर्गमूल क्या है?',
  'What is the square root of 9?':
      '9 का वर्गमूल क्या है?',
  'What is the sum of the first 10 terms of the AP starting at 11 with common difference 2?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 11 और सार्व अंतर 2 है, उसके प्रथम 10 पदों का योग क्या है?',
  'What is the sum of the first 10 terms of the AP starting at 11 with common difference 5?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 11 और सार्व अंतर 5 है, उसके प्रथम 10 पदों का योग क्या है?',
  'What is the sum of the first 10 terms of the AP starting at 7 with common difference 2?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 7 और सार्व अंतर 2 है, उसके प्रथम 10 पदों का योग क्या है?',
  'What is the sum of the first 10 terms of the AP starting at 7 with common difference 3?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 7 और सार्व अंतर 3 है, उसके प्रथम 10 पदों का योग क्या है?',
  'What is the sum of the first 10 terms of the AP starting at 9 with common difference 4?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 9 और सार्व अंतर 4 है, उसके प्रथम 10 पदों का योग क्या है?',
  'What is the sum of the first 12 terms of the AP starting at 1 with common difference 2?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 1 और सार्व अंतर 2 है, उसके प्रथम 12 पदों का योग क्या है?',
  'What is the sum of the first 12 terms of the AP starting at 2 with common difference 2?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 2 और सार्व अंतर 2 है, उसके प्रथम 12 पदों का योग क्या है?',
  'What is the sum of the first 12 terms of the AP starting at 4 with common difference 2?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 4 और सार्व अंतर 2 है, उसके प्रथम 12 पदों का योग क्या है?',
  'What is the sum of the first 12 terms of the AP starting at 4 with common difference 3?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 4 और सार्व अंतर 3 है, उसके प्रथम 12 पदों का योग क्या है?',
  'What is the sum of the first 12 terms of the AP starting at 9 with common difference 4?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 9 और सार्व अंतर 4 है, उसके प्रथम 12 पदों का योग क्या है?',
  'What is the sum of the first 15 terms of the AP starting at 5 with common difference 4?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 5 और सार्व अंतर 4 है, उसके प्रथम 15 पदों का योग क्या है?',
  'What is the sum of the first 15 terms of the AP starting at 8 with common difference 3?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 8 और सार्व अंतर 3 है, उसके प्रथम 15 पदों का योग क्या है?',
  'What is the sum of the first 15 terms of the AP starting at 9 with common difference 2?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 9 और सार्व अंतर 2 है, उसके प्रथम 15 पदों का योग क्या है?',
  'What is the sum of the first 15 terms of the AP starting at 9 with common difference 5?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 9 और सार्व अंतर 5 है, उसके प्रथम 15 पदों का योग क्या है?',
  'What is the sum of the first 20 terms of the AP starting at 2 with common difference 3?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 2 और सार्व अंतर 3 है, उसके प्रथम 20 पदों का योग क्या है?',
  'What is the sum of the first 20 terms of the AP starting at 4 with common difference 2?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 4 और सार्व अंतर 2 है, उसके प्रथम 20 पदों का योग क्या है?',
  'What is the sum of the first 20 terms of the AP starting at 7 with common difference 2?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 7 और सार्व अंतर 2 है, उसके प्रथम 20 पदों का योग क्या है?',
  'What is the sum of the first 20 terms of the AP starting at 7 with common difference 5?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 7 और सार्व अंतर 5 है, उसके प्रथम 20 पदों का योग क्या है?',
  'What is the sum of the first 8 terms of the AP starting at 2 with common difference 4?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 2 और सार्व अंतर 4 है, उसके प्रथम 8 पदों का योग क्या है?',
  'What is the sum of the first 8 terms of the AP starting at 9 with common difference 2?':
      'जिस समांतर श्रेढ़ी का प्रथम पद 9 और सार्व अंतर 2 है, उसके प्रथम 8 पदों का योग क्या है?',
  'What is the sum of the roots of x² + 12x + 35 = 0?':
      'x² + 12x + 35 = 0 के मूलों का योग क्या है?',
  'What is the sum of the roots of x² + 13x + 42 = 0?':
      'x² + 13x + 42 = 0 के मूलों का योग क्या है?',
  'What is the sum of the roots of x² + 14x + 48 = 0?':
      'x² + 14x + 48 = 0 के मूलों का योग क्या है?',
  'What is the sum of the roots of x² + 2x - 24 = 0?':
      'x² + 2x - 24 = 0 के मूलों का योग क्या है?',
  'What is the sum of the roots of x² + 3x - 10 = 0?':
      'x² + 3x - 10 = 0 के मूलों का योग क्या है?',
  'What is the sum of the roots of x² - 11x + 24 = 0?':
      'x² - 11x + 24 = 0 के मूलों का योग क्या है?',
  'What is the sum of the roots of x² - 1x - 56 = 0?':
      'x² - 1x - 56 = 0 के मूलों का योग क्या है?',
  'What is the sum of the roots of x² - 2x - 24 = 0?':
      'x² - 2x - 24 = 0 के मूलों का योग क्या है?',
  'What is the sum of the roots of x² - 3x - 10 = 0?':
      'x² - 3x - 10 = 0 के मूलों का योग क्या है?',
  'What is the sum of the roots of x² - 4x - 12 = 0?':
      'x² - 4x - 12 = 0 के मूलों का योग क्या है?',
  'What is the sum of the roots of x² - 5x - 14 = 0?':
      'x² - 5x - 14 = 0 के मूलों का योग क्या है?',
  'What is the sum of the roots of x² - 6x + 5 = 0?':
      'x² - 6x + 5 = 0 के मूलों का योग क्या है?',
  'What is the sum of the roots of x² - 9x + 14 = 0?':
      'x² - 9x + 14 = 0 के मूलों का योग क्या है?',
  'What is the volume of a cube of side 2 cm?':
      '2 cm भुजा वाले घन का आयतन क्या है?',
  'What is the volume of a cube of side 3 cm?':
      '3 cm भुजा वाले घन का आयतन क्या है?',
  'What is the volume of a cube of side 4 cm?':
      '4 cm भुजा वाले घन का आयतन क्या है?',
  'What is the volume of a cube of side 5 cm?':
      '5 cm भुजा वाले घन का आयतन क्या है?',
  'What is the volume of a cube of side 7 cm?':
      '7 cm भुजा वाले घन का आयतन क्या है?',
  'What is the volume of a cube of side 8 cm?':
      '8 cm भुजा वाले घन का आयतन क्या है?',
  'What is the volume of a cube of side 9 cm?':
      '9 cm भुजा वाले घन का आयतन क्या है?',
};
