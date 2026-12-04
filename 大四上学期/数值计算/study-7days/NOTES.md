# CS417FZ Study Notes & 7-Day Schedule

## Learner Preferences
- **Pacing**: 7 days, 1 chapter per day (`Chp0`→Day 1 … `Chp6 + 3 Past Papers`→Day 7), each in a dedicated standalone interactive HTML lesson.
- **Language**: Bilingual — English theorem/exam stems + concise Chinese derivations, intuition, and calculator-precision checklists.
- **Strategy**: `teach_first` — visual convergence/error sandbox first, then exact course theorems, worked hand-calculation steppers, spaced recall, and anti-clue exam quizzes.

## Exam Pattern (Verified Across All 3 Past Papers: 2023-Jan, 2023-Autumn, 2024-Jan)
- **Time**: 2 hours | **Scientific Calculator Allowed** | No formula sheet | No log books.
- **Format**: **4 equal-mark questions (Q1–Q4); answer at least 3 — your mark is based on your BEST 3 answers!**
- **Critical Course Conventions & Traps to Remember**:
  1. Bisection step count uses `(b0 − a0) / 2^(n+1) < 0.5 × 10^(-p)` (gives `n = 20` on `[0,1]` or `[1,2]` for 6 decimal places).
  2. Significant figures require `|x* − x| ≤ 0.5 × 10^(-k)` (so `20.15` approximating `20.144932` has error `0.005068 > 0.005` → **3** sig figs, not 4!).
  3. Always honor **"Keep 4/5 significant digits"** and **"Do not simplify the polynomial"** (for Newton interpolation) to avoid wasting time or losing precision marks.
  4. RK4 denominator is `h / 6 · (s1 + 2s2 + 2s3 + s4)` (`Chp6 p. 47`; ignore the typo on `Chp6 p. 51`).

## 7-Day Checklist
- [ ] Day 1: Fundamentals — Horner, Binary, Floating-Point, Errors & Cancellation (`lessons/day01-errors-binary-horner.html`)
- [ ] Day 2: Nonlinear Equations — Bisection, Fixed-Point & Newton (`lessons/day02-roots-bisection-fpi-newton.html`)
- [ ] Day 3: Linear Systems — LU, Partial Pivoting, Jacobi & Gauss-Seidel (`lessons/day03-linear-systems-lu-iterative.html`)
- [ ] Day 4: Polynomial Interpolation & Natural Cubic Splines (`lessons/day04-interpolation-splines.html`)
- [ ] Day 5: Least Squares, Data Linearization & QR Factorization (`lessons/day05-least-squares-qr.html`)
- [ ] Day 6: Numerical Differentiation & Integration (`lessons/day06-diff-integration-quadrature.html`)
- [ ] Day 7: ODEs (IVP/BVP) & 3-Year Past Exam Capstone (`lessons/day07-odes-bvps-past-exams.html`)
