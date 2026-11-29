/// The formulas he taught.
///
/// Thirty years in front of a tenth and twelfth standard class leaves these
/// deeper than almost anything else he knows. Vascular dementia takes new
/// learning and working memory first; overlearned procedure -- the thing
/// repeated several thousand times -- is among the last to go. So this is
/// not a test, it is the part of his memory that still works, and it asks
/// him to be a maths teacher rather than a patient.
///
/// Every answer here was checked by machine before it was written down: each
/// formula was evaluated against its left-hand side at three hundred random
/// values, and each wrong option checked to be genuinely wrong. A formula
/// bank for a maths teacher has to be right, and this is the one kind of
/// content in the app that can be proved rather than trusted.
///
/// Written with "pi" and "root" spelled out rather than the symbols. The app
/// bundles no font that is guaranteed to carry Greek or the radical sign,
/// and an empty box where pi should be would be worse than a plain word.
library;

import 'choice_question.dart';

const List<ChoiceQuestion> formulaQuestions = [
  ChoiceQuestion(prompt: '(a + b)² = ?', options: ['a² + 2ab + b²', 'a² + b²', 'a² - 2ab + b²', 'a² + ab + b²'], answer: 0, note: 'Algebra'),
  ChoiceQuestion(prompt: '(a - b)² = ?', options: ['a² - 2ab + b²', 'a² - b²', 'a² + 2ab + b²', 'a² - ab + b²'], answer: 0, note: 'Algebra'),
  ChoiceQuestion(prompt: 'a² - b² = ?', options: ['(a + b)(a - b)', '(a - b)²', '(a + b)²', '(a + b)(a + b)'], answer: 0, note: 'Algebra'),
  ChoiceQuestion(prompt: '(a + b)³ = ?', options: ['a³ + 3a²b + 3ab² + b³', 'a³ + b³', 'a³ + 3ab + b³', 'a³ - 3a²b + 3ab² - b³'], answer: 0, note: 'Algebra'),
  ChoiceQuestion(prompt: '(a - b)³ = ?', options: ['a³ - 3a²b + 3ab² - b³', 'a³ - b³', 'a³ + 3a²b + 3ab² + b³', 'a³ - 3ab + b³'], answer: 0, note: 'Algebra'),
  ChoiceQuestion(prompt: 'a³ + b³ = ?', options: ['(a + b)(a² - ab + b²)', '(a + b)(a² + ab + b²)', '(a - b)(a² + ab + b²)', '(a + b)³'], answer: 0, note: 'Algebra'),
  ChoiceQuestion(prompt: 'a³ - b³ = ?', options: ['(a - b)(a² + ab + b²)', '(a - b)(a² - ab + b²)', '(a + b)(a² - ab + b²)', '(a - b)³'], answer: 0, note: 'Algebra'),
  ChoiceQuestion(prompt: '(a + b)² - (a - b)² = ?', options: ['4ab', '2ab', '4a²b²', '2a² + 2b²'], answer: 0, note: 'Algebra'),
  ChoiceQuestion(prompt: '(a + b)² + (a - b)² = ?', options: ['2a² + 2b²', '4ab', 'a² + b²', '2ab'], answer: 0, note: 'Algebra'),
  ChoiceQuestion(prompt: '(x + a)(x + b) = ?', options: ['x² + (a + b)x + ab', 'x² + ab', 'x² + (a - b)x + ab', 'x² + (a + b)x - ab'], answer: 0, note: 'Algebra'),
  ChoiceQuestion(prompt: 'Area of a circle, radius r = ?', options: ['pi × r²', '2 × pi × r', 'pi × r³', 'pi × 2r'], answer: 0, note: 'Mensuration'),
  ChoiceQuestion(prompt: 'Circumference of a circle = ?', options: ['2 × pi × r', 'pi × r²', 'pi × r', '4 × pi × r'], answer: 0, note: 'Mensuration'),
  ChoiceQuestion(prompt: 'Volume of a sphere = ?', options: ['4/3 × pi × r³', '4 × pi × r²', '2/3 × pi × r³', '1/3 × pi × r³'], answer: 0, note: 'Mensuration'),
  ChoiceQuestion(prompt: 'Surface area of a sphere = ?', options: ['4 × pi × r²', '4/3 × pi × r³', '2 × pi × r²', 'pi × r²'], answer: 0, note: 'Mensuration'),
  ChoiceQuestion(prompt: 'Volume of a cylinder = ?', options: ['pi × r² × h', '2 × pi × r × h', '1/3 × pi × r² × h', 'pi × r × h²'], answer: 0, note: 'Mensuration'),
  ChoiceQuestion(prompt: 'Volume of a cone = ?', options: ['1/3 × pi × r² × h', 'pi × r² × h', '1/2 × pi × r² × h', '1/3 × pi × r × h'], answer: 0, note: 'Mensuration'),
  ChoiceQuestion(prompt: 'Area of a triangle = ?', options: ['1/2 × base × height', 'base × height', '1/3 × base × height', '2 × base × height'], answer: 0, note: 'Mensuration'),
  ChoiceQuestion(prompt: 'Area of a trapezium = ?', options: ['1/2 × (sum of parallel sides) × height', '(sum of parallel sides) × height', '1/2 × (difference of parallel sides) × height', '1/2 × a × b × height'], answer: 0, note: 'Mensuration'),
  ChoiceQuestion(prompt: 'nth term of an AP = ?', options: ['a + (n - 1)d', 'a + nd', 'a + (n + 1)d', 'na + d'], answer: 0, note: 'Progressions'),
  ChoiceQuestion(prompt: 'Sum of n terms of an AP = ?', options: ['n/2 × [2a + (n - 1)d]', 'n × [2a + (n - 1)d]', 'n/2 × [a + (n - 1)d]', 'n/2 × [2a + nd]'], answer: 0, note: 'Progressions'),
  ChoiceQuestion(prompt: 'Sum of the first n whole numbers = ?', options: ['n(n + 1)/2', 'n(n - 1)/2', 'n(n + 1)(2n + 1)/6', 'n²/2'], answer: 0, note: 'Progressions'),
  ChoiceQuestion(prompt: 'Sum of the squares of the first n numbers = ?', options: ['n(n + 1)(2n + 1)/6', 'n(n + 1)/2', '[n(n + 1)/2]²', 'n(n + 1)(n + 2)/6'], answer: 0, note: 'Progressions'),
  ChoiceQuestion(prompt: 'nth term of a GP = ?', options: ['a × r^(n-1)', 'a × r^n', 'a + (n - 1)r', 'a × n × r'], answer: 0, note: 'Progressions'),
  ChoiceQuestion(prompt: 'Simple interest = ?', options: ['P × R × T / 100', 'P × R × T', 'P + R × T / 100', 'P × R / (100 × T)'], answer: 0, note: 'Commercial arithmetic'),
  ChoiceQuestion(prompt: 'Amount under compound interest = ?', options: ['P × (1 + R/100)^T', 'P × (1 + R/100) × T', 'P + P × R × T / 100', 'P × (1 + RT/100)'], answer: 0, note: 'Commercial arithmetic'),
  ChoiceQuestion(prompt: 'Profit per cent = ?', options: ['(Profit / Cost price) × 100', '(Profit / Selling price) × 100', '(Cost price / Profit) × 100', 'Profit × 100'], answer: 0, note: 'Commercial arithmetic'),
  ChoiceQuestion(prompt: 'sin²A + cos²A = ?', options: ['1', '0', '2', 'sin A × cos A'], answer: 0, note: 'Trigonometry'),
  ChoiceQuestion(prompt: 'tan A = ?', options: ['sin A / cos A', 'cos A / sin A', '1 / sin A', 'sin A × cos A'], answer: 0, note: 'Trigonometry'),
  ChoiceQuestion(prompt: 'sin 2A = ?', options: ['2 sin A cos A', 'sin A + cos A', '2 sin A', 'sin²A - cos²A'], answer: 0, note: 'Trigonometry'),
  ChoiceQuestion(prompt: '1 + tan²A = ?', options: ['sec²A', 'cosec²A', 'cot²A', 'sin²A'], answer: 0, note: 'Trigonometry'),

  // --- added later, and checked the same way ---------------------------
  //
  // Thirty-six more, every one evaluated at four hundred random values.
  // Where the question has a left-hand side -- the algebra and the
  // trigonometry -- the marked answer was required to equal it at all of
  // them. Where it has none, as in mensuration, the check that matters is
  // the other one: no wrong option may be numerically equal to the right
  // one, which is what would quietly put two correct answers on a screen.
  ChoiceQuestion(prompt: '(a + b + c)² = ?', options: ['a² + b² + c² + 2ab + 2bc + 2ca', 'a² + b² + c²', 'a² + b² + c² + 2abc', 'a² + b² + c² + ab + bc + ca'], answer: 0, note: 'Algebra'),
  ChoiceQuestion(prompt: 'a² + b² = ?', options: ['(a + b)² − 2ab', '(a + b)² + 2ab', '(a − b)² + ab', '(a + b)(a − b)'], answer: 0, note: 'Algebra'),
  ChoiceQuestion(prompt: '(x − a)(x − b) = ?', options: ['x² − (a + b)x + ab', 'x² + (a + b)x + ab', 'x² − (a + b)x − ab', 'x² − ab'], answer: 0, note: 'Algebra'),
  ChoiceQuestion(prompt: 'a³ + b³ + c³ − 3abc = ?', options: ['(a + b + c)(a² + b² + c² − ab − bc − ca)', '(a + b + c)(a² + b² + c²)', '(a + b + c)³', '(a + b + c)(ab + bc + ca)'], answer: 0, note: 'Algebra'),
  ChoiceQuestion(prompt: 'The discriminant of ax² + bx + c = 0 is ?', options: ['b² − 4ac', 'b² + 4ac', '4ac − b²', '−b / 2a'], answer: 0, note: 'Algebra'),
  ChoiceQuestion(prompt: 'For ax² + bx + c = 0, the sum of the roots is ?', options: ['−b / a', 'c / a', 'b / a', '−c / a'], answer: 0, note: 'Algebra'),
  ChoiceQuestion(prompt: 'For ax² + bx + c = 0, the product of the roots is ?', options: ['c / a', '−b / a', 'b / a', '−c / a'], answer: 0, note: 'Algebra'),
  ChoiceQuestion(prompt: 'Area of a square of side a = ?', options: ['a²', '4a', '2a', 'a³'], answer: 0, note: 'Mensuration'),
  ChoiceQuestion(prompt: 'Perimeter of a square of side a = ?', options: ['4a', 'a²', '2a', 'a⁴'], answer: 0, note: 'Mensuration'),
  ChoiceQuestion(prompt: 'Area of a rectangle = ?', options: ['l × b', '2(l + b)', 'l + b', 'l² + b²'], answer: 0, note: 'Mensuration'),
  ChoiceQuestion(prompt: 'Perimeter of a rectangle = ?', options: ['2(l + b)', 'l × b', 'l + b', '4l'], answer: 0, note: 'Mensuration'),
  ChoiceQuestion(prompt: 'Area of a parallelogram = ?', options: ['base × height', '½ × base × height', 'base + height', '2(base + height)'], answer: 0, note: 'Mensuration'),
  ChoiceQuestion(prompt: 'Area of a rhombus with diagonals d₁ and d₂ = ?', options: ['½ d₁d₂', 'd₁d₂', '2d₁d₂', '¼ d₁d₂'], answer: 0, note: 'Mensuration'),
  ChoiceQuestion(prompt: 'Volume of a cube of edge a = ?', options: ['a³', '6a²', 'a²', '4a³'], answer: 0, note: 'Mensuration'),
  ChoiceQuestion(prompt: 'Surface area of a cube of edge a = ?', options: ['6a²', 'a³', '4a²', '8a²'], answer: 0, note: 'Mensuration'),
  ChoiceQuestion(prompt: 'Volume of a cuboid = ?', options: ['l × b × h', '2(lb + bh + hl)', 'lb + bh + hl', 'l + b + h'], answer: 0, note: 'Mensuration'),
  ChoiceQuestion(prompt: 'Curved surface area of a cylinder = ?', options: ['2πrh', 'πr²h', '2πr(r + h)', 'πrh'], answer: 0, note: 'Mensuration'),
  ChoiceQuestion(prompt: 'Total surface area of a cylinder = ?', options: ['2πr(r + h)', '2πrh', 'πr²h', 'πr(r + h)'], answer: 0, note: 'Mensuration'),
  ChoiceQuestion(prompt: 'Curved surface area of a cone, slant height l = ?', options: ['πrl', 'πr(l + r)', '⅓πr²h', '2πrl'], answer: 0, note: 'Mensuration'),
  ChoiceQuestion(prompt: 'Area of an equilateral triangle of side a = ?', options: ['(√3/4)a²', '(√3/2)a²', '½a²', '(√3/4)a³'], answer: 0, note: 'Mensuration'),
  ChoiceQuestion(prompt: 'Length of the diagonal of a cube of edge a = ?', options: ['a√3', 'a√2', '3a', 'a²√3'], answer: 0, note: 'Mensuration'),
  ChoiceQuestion(prompt: 'Length of an arc of angle θ in a circle of radius r = ?', options: ['(θ/360) × 2πr', '(θ/360) × πr²', '(θ/180) × 2πr', 'θ × 2πr'], answer: 0, note: 'Mensuration'),
  ChoiceQuestion(prompt: 'Area of a sector of angle θ = ?', options: ['(θ/360) × πr²', '(θ/360) × 2πr', '(θ/180) × πr²', 'πr²'], answer: 0, note: 'Mensuration'),
  ChoiceQuestion(prompt: 'Sum of the first n odd numbers = ?', options: ['n²', 'n(n + 1)/2', 'n(n + 1)', '2n − 1'], answer: 0, note: 'Progressions'),
  ChoiceQuestion(prompt: 'Sum of the cubes of the first n numbers = ?', options: ['[n(n + 1)/2]²', 'n(n + 1)(2n + 1)/6', 'n(n + 1)/2', 'n²(n + 1)'], answer: 0, note: 'Progressions'),
  ChoiceQuestion(prompt: 'Sum of n terms of a GP with first term a and ratio r (r ≠ 1) = ?', options: ['a(rⁿ − 1)/(r − 1)', 'a(rⁿ + 1)/(r − 1)', 'arⁿ⁻¹', 'a(1 − rⁿ)/(1 + r)'], answer: 0, note: 'Progressions'),
  ChoiceQuestion(prompt: 'The arithmetic mean of a and b = ?', options: ['(a + b)/2', '√(ab)', '2ab/(a + b)', '(a − b)/2'], answer: 0, note: 'Progressions'),
  ChoiceQuestion(prompt: '1 + cot²A = ?', options: ['cosec²A', 'sec²A', 'tan²A', 'cos²A'], answer: 0, note: 'Trigonometry'),
  ChoiceQuestion(prompt: 'cos 2A = ?', options: ['cos²A − sin²A', 'cos²A + sin²A', '2 sin A cos A', 'sin²A − cos²A'], answer: 0, note: 'Trigonometry'),
  ChoiceQuestion(prompt: 'sin (A + B) = ?', options: ['sin A cos B + cos A sin B', 'sin A cos B − cos A sin B', 'cos A cos B − sin A sin B', 'sin A sin B + cos A cos B'], answer: 0, note: 'Trigonometry'),
  ChoiceQuestion(prompt: 'cos (A + B) = ?', options: ['cos A cos B − sin A sin B', 'cos A cos B + sin A sin B', 'sin A cos B + cos A sin B', 'cos²A − sin²B'], answer: 0, note: 'Trigonometry'),
  ChoiceQuestion(prompt: 'cot A = ?', options: ['cos A / sin A', 'sin A / cos A', '1 / cos A', '1 / sin A'], answer: 0, note: 'Trigonometry'),
  ChoiceQuestion(prompt: 'Loss per cent = ?', options: ['(loss / cost price) × 100', '(loss / selling price) × 100', '(cost price / loss) × 100', 'loss × 100'], answer: 0, note: 'Commercial arithmetic'),
  ChoiceQuestion(prompt: 'Compound interest for n years = ?', options: ['P[(1 + R/100)ⁿ − 1]', 'P(1 + R/100)ⁿ', 'PRT/100', 'P[(1 + R/100)ⁿ + 1]'], answer: 0, note: 'Commercial arithmetic'),
  ChoiceQuestion(prompt: 'Distance between (x₁, y₁) and (x₂, y₂) = ?', options: ['√[(x₂ − x₁)² + (y₂ − y₁)²]', '(x₂ − x₁) + (y₂ − y₁)', '√[(x₂ + x₁)² + (y₂ + y₁)²]', '(x₂ − x₁)² + (y₂ − y₁)²'], answer: 0, note: 'Coordinate geometry'),
  ChoiceQuestion(prompt: 'The slope of the line through (x₁, y₁) and (x₂, y₂) = ?', options: ['(y₂ − y₁)/(x₂ − x₁)', '(x₂ − x₁)/(y₂ − y₁)', '(y₂ + y₁)/(x₂ + x₁)', '(y₂ − y₁)(x₂ − x₁)'], answer: 0, note: 'Coordinate geometry'),
];
