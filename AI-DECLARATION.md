---
version: "0.1.2"
level: auto
processes:
  design: pair
  implementation: auto
  documentation: auto
  testing: pair
  review: pair
  deployment: none
---

This format is based on [AI-DECLARATION.md](https://ai-declaration.md/en/0.1.2).

> **This file has been rewritten for the fork.** Upstream's declaration is
> below, unchanged, and it is accurate about upstream's work. It is not
> accurate about this fork, and leaving it in place would have been a
> misrepresentation — upstream states that no online LLM was ever used, and
> most of what this fork adds was written by one.

---

## This fork

Most of what this fork adds — the board screen, the twenty-three games on it,
the 241 drawings, the 27 marks, the question banks, the Hindi table, the
README — was written by **Claude Opus 5** (Anthropic), an online frontier
model, working in a conversation with NJ over several weeks. This is a
hosted model, not a local one, and the code was not reviewed line by line
before it shipped.

### What it did, honestly

- **Design — pair.** NJ set the brief: no timers, no fail states, no scores to
  compare day to day, difficulty locked, everything large, Hindi first, one
  Back route. The model proposed what to build inside it; NJ accepted, redirected
  or rejected. Several features were rejected outright and removed again —
  text-to-speech, and the first interaction model for the jigsaw.
- **Implementation — auto.** Essentially all of the fork's new Dart was written
  by the model. The drawings are code, authored in a Python pen that emitted
  both an SVG to look at and the Dart to ship, so that what was approved on a
  contact sheet is what renders.
- **Documentation — auto.** The README, the commit messages and the source
  comments are the model's.
- **Testing — pair, and this is the weak point.** The model had no Flutter SDK
  and no analyzer. Nothing it wrote was ever compiled or run before NJ built
  it. In place of that it used Python twins of the game logic, HTML and SVG
  renders of the layouts, and structural checkers over the Dart. Those catch
  arithmetic, distribution and layout faults; they do not catch compile errors.
  **Three releases were broken on NJ's machine** — a missing import, a
  `library;` directive below the imports, and a `CrossAxisAlignment.stretch`
  inside a sliver that rendered a blank white screen. Every real build, and
  every APK, was NJ's.
- **Review — pair.** NJ reviewed the behaviour on the device and sent faults
  back. No independent code review by a second human.
- **Deployment — none.** NJ's, entirely. The model was given read-only access
  to a sandbox clone and never pushed to this repository; it handed over
  `.patch` files, which NJ applied, built and shipped himself.

### What that means for you

If you are reading this because you are thinking of running this build for
someone in your family: the games were built with care and a lot of
deliberate thought about one particular person, and they have been used
daily by him. They have also never been seen by a compiler before NJ's
laptop, and the test suite is `test/` as upstream left it. Treat it
accordingly.

---

## Upstream's declaration

What follows is from [sidhant947/Puzzle](https://github.com/sidhant947/Puzzle)
and describes the original project, which is the great majority of this app.

### Notes

- First to all , which llm was used , it is - Local LLM is used via [Ollama](https://ollama.com/) paired with [OpenCode](https://opencode.ai/). No online LLM was ever used in project development.

#### What LLM/AI is used for

- Design - pair: LLM chooses colors for themes/skins , font size and font weight selection to fit all age groups preferences .
- Implementation - copilot: LLM generated code which implemented to make logic better and also gives new ideas to explore to random game generation differently which can shorten the generation time and require less computing power so low end phones can have faster puzzle generation and not crash due to hardware limitations.
- Documentation - auto:  All Translations are done via LLM. Weblate application was rejected for some reason during start of development so LLM used for all translations , ~/docs/ & ~/assets/. 
- Testing - copilot: LLM helps in generating test cases based on the puzzle generation file. Tests are executed by human , not LLM.
- Review - none:  No LLM used.
- Deployment - none:  No LLM used.

#### Expectations for contributors

If you use AI to help write a contribution, **please just declare it first**. PR which can be done easily with simple logic will be rejected as LLM puts a lot of overthinking , which was never necessary for specific problem PR trying to solve. 
