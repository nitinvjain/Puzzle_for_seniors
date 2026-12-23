<img src="docs/fursatganj.png" alt="फुरसतगंज · Fursatganj" width="620">

*सब के लिए*

[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](https://www.gnu.org/licenses/gpl-3.0)
[![Upstream](https://img.shields.io/badge/forked%20from-sidhant947%2FPuzzle-informational.svg)](https://github.com/sidhant947/Puzzle)

A fork of [**sidhant947/Puzzle**](https://github.com/sidhant947/Puzzle), a
minimalist offline collection of brain games built with Flutter. All the
original work, and the three hundred-odd games, are his — this fork adds a
layer on top for one particular kind of player and changes nothing about how
the upstream games themselves work.

> Looking for the original app, with all 326 games, the store listings and the
> desktop builds? Go to [upstream](https://github.com/sidhant947/Puzzle). The
> Play Store, F-Droid, Snap and Microsoft Store listings all belong to that
> project, not to this fork.

---

## What this fork is for

It was built for my father: eighty-four, a retired lecturer in mathematics who
taught classes nine to twelve at a UP Board college, from Baoli village by way
of Baraut, a listener to old Hindi film songs, and a native speaker of Hindi
who has lived most of his life in it. He has moderate vascular dementia.

That diagnosis is the design brief, and it is more specific than "make it
simpler". Vascular dementia takes working memory, new learning and planning
early, and leaves remote memory, recognition, overlearned procedure, music and
language largely alone for a long time. It also tends to leave **insight**
intact, which is the part that matters most here: he knows what is happening to
him. A game that talks down to him is not a kindness.

So the rules the fork works to:

| Rule | Why |
| --- | --- |
| No timers, no countdowns | A clock turns thinking time into failing time |
| No fail states, no "wrong" screens | Nothing in here should be losable |
| No scores to compare day to day | Today against yesterday is a test he can only lose |
| Difficulty locked to the easiest setting | A difficulty picker is a decision, and deciding is the hard part |
| Everything large, dark on light | Not decoration; he reads it at 1.6× text scale |
| One Back route, no settings to get lost in | Every extra control is a way to end up somewhere unexplained |
| Hindi first | A second language is the first thing to go |

---

## What the home screen looks like

Three blocks, in this order, and nothing else:

1. **Greeting, points and the date** — the date in full, because an app he
   opens most days can quietly do the work of a calendar on the wall.
2. **His games — 23 tiles, two to a row**, each with a drawing of its own.
   This is the menu. Everything else is below it and he need never reach it.
3. **गणित — the 34 surviving maths games**, two to a row.
4. **और खेल — five category tiles**, one per remaining category. Tapping one
   opens that category's games in the same two-column grid, with one way back.

What is deliberately *not* there any more: a row of daily picks, a search box,
a row of category filter chips, and a flat list of all 326 games. Four ways to
arrive at a game, three of which needed a control to be understood before it
would do anything.

---

## The 23 games this fork added or promoted

Every one of them is built out of his own life rather than out of a cognitive
battery. The point is not to exercise a faculty; it is to be recognised.

| | Game | What it asks |
| --- | --- | --- |
| 🪜 | **केबीसी इंडिया** · KBC India | 15 questions up a prize ladder, 3,842 of them, 265 with pictures |
| 📖 | **दोहा पूरा कीजिए** · Finish the Doha | Kabir, Rahim, Tulsidas — the last word is missing |
| 💬 | **कहावत पूरी कीजिए** · Finish the Saying | How does the proverb end? |
| 🎵 | **गीत पूरा कीजिए** · Finish the Song | The name of an old film song |
| 🎙️ | **किसने गाया?** · Who Sang It? | Rafi, Lata, Kishore, Mukesh, Asha — whose voice? |
| 🎼 | **अंताक्षरी** · Antakshari | The last letter of one song starts the next — 88 titles |
| 🏫 | **कक्षा में** · In the Classroom | A pupil has a doubt. Which explanation do you give? |
| 📓 | **कॉपी जाँचिए** · Check the Copy | One line of the pupil's working is wrong |
| ✖️ | **ग़लती खोजिए** · Find the Mistake | Three lines of a sum, at most one of them wrong |
| 🪙 | **पुराना हिसाब** · Annas and Rupees | Sixteen annas to the rupee. He was fifteen at decimalisation |
| ⚖️ | **नाप-तोल** · Weights and Measures | Seer, maund, anna, furlong |
| 📐 | **सूत्र पूरा कीजिए** · Finish the Formula | The identities he taught for thirty years |
| ✏️ | **पहाड़े** · Tables | Straight multiplication, nothing else |
| 🔤 | **शब्द भंडार** · Words | Synonyms, opposites, idioms |
| 🔍 | **पहचानिए** · What Is This? | Name the thing in the drawing — 80 of them |
| 🧩 | **तस्वीर जोड़िए** · Put It Together | Six pieces of one drawing, back into an empty frame |
| 🔎 | **शब्द खोज** · Word Search | A grid of letters — GANNA, MANDI, CHARPAI, GANGA |
| ⏳ | **पहले क्या हुआ** · Which Came First | Four things, one of them earliest |
| 🚫 | **कौन अलग है** · Not Like the Others | Three of a kind and one that is not |
| 🃏 | **जोड़ी बनाइए** · Matching Pairs | *(upstream, promoted to the board)* |
| ➕ | **अंक पहेली** · Cross Math | *(upstream, promoted to the board)* |
| 🔢 | **सरल सुडोकु** · Simple Sudoku | *(upstream, promoted to the board)* |
| 🔗 | **बिंदु मिलाइए** · Number Connect | *(upstream, promoted to the board)* |

---

## और खेल — what is behind the five doors

These are upstream's games, unchanged. The fork does not touch how any of them
plays; it only stops them being the first thing on the screen. Each tile opens
that category in the same two-column grid of marks and names.

| | Door | Behind it |
| --- | --- | --- |
| 🃏 | **याददाश्त** · Memory (54) | Recall and span: Memory Palace, Grocery List, Pattern Recall, Face-Name, Corsi Blocks, Story Builder, Word Pairs |
| 🎯 | **ध्यान** · Attention (54) | Spotting and reacting: Visual Search, Stroop Test, Schulte Table, Odd One Out, Shell Game, Trail Making, Counting Sheep |
| 🔤 | **शब्द** · Words (50) | English wordplay: Crossword, Word Wheel, Anagram Definition, Rhyme Master, Missing Vowels, Word Ladder, Cryptogram |
| 🧠 | **तर्क** · Logic (44) | The classic grid puzzles: Sudoku, Minesweeper, Nonogram, Kakuro, Slitherlink, Futoshiki, Akari, Einstein Riddle |
| 🧊 | **आकार** · Shapes (38) | Seeing in space: Tangram Puzzle, Slide Puzzle, Classic Maze, Mental Rotation, Paper Folding, Symmetry, Cube Net Fold |

Two honest caveats about this part of the app, since they are the reason it
sits behind doors rather than in front of them.

**A good number of these are cognitive tests, not games.** N-Back, Stroop,
Corsi Blocks, Trail Making, the Wisconsin Card Sort, the d2 and the SDMT are
instruments out of the neuropsychology literature, and several of them are
timed and scored by design. They are a fine thing to offer a fifty-year-old
who wants to train. They are the exact opposite of what the board at the top
of this screen is for, and for a man who already knows what is happening to
him, being handed a timed attention test is not neutral.

**Words is in English.** Fifty games of English wordplay — anagrams, rhymes,
spelling, etymology — in front of a man whose mother tongue is Hindi. The
board has शब्द भंडार, शब्द खोज, कहावत and दोहा instead, which is where that
ground is covered here.

Both are reasons to leave them where they are, not reasons to remove them.
They are still there, two taps away, for anyone in the house who wants them —
and that is most of the point of keeping the whole catalogue rather than
cutting it down.

---

## The drawings

**241 figures**, drawn in code — no font, no image in the bundle, sharp at 64px
on a tile and at 180px behind a card. They carry the पहचानिए game, illustrate
265 quiz questions, and supply the pictures तस्वीर जोड़िए cuts up.

They are line drawings of things he would name without hesitating: a charpai, a
hookah, a sandook, a bullock cart, a tabla, a peepal, a one-anna coin, the
Charminar, a Konark wheel. Each one was rendered and judged before it shipped,
and a fair number were drawn twice or dropped — a buffalo that read as a grey
blob with a loop over it, a scalloped anna that read as a sunflower, a rakhi
that read as an eye. **A picture he cannot name is not a question; it is a
failure handed to him.**

Each board game also has a **mark of its own** — 27 of them, including five for
the category tiles, built from plain shapes in the same way.

---

## What else the fork changes

- **Hindi for everything this fork added.** Upstream localised the app into
  twenty-four languages properly; the new screens follow in a hand-written
  table (`lib/config/senior_strings.dart`, 104 entries) rather than new `.arb`
  keys, so a missing translation can never become a build that does not
  compile. Numerals stay Latin in both languages, deliberately — Devanagari
  digits are correct and almost nobody reads a date in them.
- **28 maths games hidden**, by his own choice, listed by hand. They are not
  the hard ones; they are the ones that are not arithmetic. Modulo paths, base
  conversion, vectors, KenKen and crypto-arithmetic are recreational-maths
  inventions rather than school mathematics, and meeting one is being told you
  have forgotten something you never knew.
- **Tiles that shrink their own type** when a title's longest word will not fit,
  measured with a `TextPainter` in the real font at the viewer's real text
  scale. At 1.6× "Common Denominator" was simply being cut off.
- **A settings screen** with four things on it: language, name, sound, text
  size.

<details>
<summary><b>The 28 maths games hidden in this build</b></summary>

KenKen, Math Guess, Venn Sets, Sum Snake, Base Shift Blitz, Operator Mix,
Inequality Dash, Target 24, Chain Calc, Fibonacci Merge, Balance Scale, Math
Path, Venn Numbers, Calculation Sprint, Binary Speed, Countdown Math, Matrix
Multiplier, Algebraic Balance, Math Maze, Matrix Matcher, Crypto-Arithmetic,
Modulo Path, Digit Swap Equations, Graph Plotter, Base Conversion, Vector
Vector, Mental Calendar, Mental Abacus — and Collatz, whose 3n+1 rule is
unguessable without being told it.

They are hidden, not deleted: one list in `lib/config/senior_mode.dart`.
</details>

---

## By the numbers

| | |
| --- | --- |
| Games in the build | 326 |
| Visible in this fork | 297 |
| On the board | 23 |
| Maths · Memory · Attention · Words · Logic · Shapes | 34 · 54 · 54 · 50 · 44 · 38 |
| Drawings | 241 (161 of them cut cleanly into six) |
| Quiz questions | 3,842, with 265 pictured |
| Hand-written choice questions | 774 |
| Film songs in अंताक्षरी | 88 |

---

## If you want to run this for someone of your own

The app is called **फुरसतगंज · Fursatganj** — a quarter made of leisure, in
the naming pattern of the towns he knows, and a real one in Amethi district.
`values/strings.xml` carries the Latin form and `values-hi/strings.xml` the
Devanagari, so whoever installs it reads one and he reads the other, from the
same build.

Fork it for someone of your own and there are two things to change:

1. **`app_name`** in `android/app/src/main/res/values/strings.xml` and
   `values-hi/strings.xml`. Pick something that names the time of life rather
   than the condition. Nothing with *senior*, *elder*, *memory*, *brain* or
   *care* in it — the person holding the phone reads that name every day, and
   they know what is happening to them.
2. **`applicationId`** in `android/app/build.gradle.kts`, currently
   `io.github.nitinvjain.fursatganj`. Two apps cannot share an id, and it
   cannot be changed after people have installed it without breaking every
   update. `namespace` just above it is deliberately still upstream's: it is
   only the package of the generated R class, no user ever sees it, and
   changing it means moving MainActivity.kt to match.

**Sign it with your own key before the first APK leaves your machine.**
`build.gradle.kts` falls back to `signingConfigs.getByName("debug")` when
`android/key.properties` is absent, and the Android debug key is public and
identical everywhere. Worse, the day you introduce a real key, every existing
install has to be removed to upgrade — which takes their name, their points
and their hidden-games list with it.

And be aware that handing someone an APK is conveying under the GPL: they are
owed the corresponding source, the licence text, and a note that it has been
changed. A link to your fork covers all three.

---

## Credit

Everything that makes this app work was written by
[**sidhant947**](https://github.com/sidhant947) and the contributors to
[Puzzle](https://github.com/sidhant947/Puzzle) — 326 games, the engine, the
design system, and localisation into twenty-four languages. This fork adds a
set of screens, some drawings and a lot of Hindi, and stands entirely on that.

## License

GNU General Public License v3.0, the same as upstream. See [LICENSE](LICENSE).
