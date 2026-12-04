# Syllabus: CS417FZ Numerical Computation (7-Day Roadmap)

Strategy: `teach_first` (visual mathematical intuition → exact course theorems & conventions → interactive calculation stepper → spaced recall → anti-clue exam drill & Feynman derivation check)

## Day 1: Fundamentals — Horner, Binary, Floating-Point, Errors & Cancellation (`Chp0`)
- Lesson: [`lessons/day01-errors-binary-horner.html`](./lessons/day01-errors-binary-horner.html)
- Objective: Evaluate polynomials via nested multiplication & operation counts, convert binary↔decimal (including repeating binary fractions), apply IEEE-754 & `ε_mach`, compute absolute/relative errors & multivariable error bounds, count significant digits accurately, and reformulate expressions to prevent loss of significance.
- Materials: `Chp0.pdf`, `review_keypoints.pptx` (#1–#4), `2023-Jan Q1(a–f)`, `2023-Autumn Q1(a–c)`, `2024-Jan Q1(a–d)`.

| ID | Objective | Type | Status | Evidence / Next Review |
| :--- | :--- | :--- | :--- | :--- |
| D1.1 | Horner nested multiplication & arithmetic operation count | `procedure` | `todo` | 2023-Jan Q1(a)(b) |
| D1.2 | Binary ↔ Decimal conversion (integers, fractions, repeating binary) | `procedure` | `todo` | All 3 past exams Q1 |
| D1.3 | Error bounds, condition numbers, multivariable `|ΔF|` & significant digits | `procedure` | `todo` | 2023-Aut Q1(b)(c), 2024-Jan Q1(c) |
| D1.4 | Avoiding catastrophic cancellation (conjugates, trig, log, quadratic) | `concept` | `todo` | 2023-Jan Q1(e)(f), 2024-Jan Q1(d) |

## Day 2: Solving Nonlinear Equations — Bisection, Fixed-Point & Newton (`Chp1`)
- Lesson: [`lessons/day02-roots-bisection-fpi-newton.html`](./lessons/day02-roots-bisection-fpi-newton.html)
- Objective: Prove root existence/uniqueness via IVT & `f'(x)`, compute Bisection steps using `(b0−a0)/2^(n+1) < 0.5×10^(-p)`, analyze & design locally/quadratically convergent FPI formulas (`|g'(r)| < 1`, `g'(r) = 0`), execute Newton's Method (3 steps), analyze multiplicity-`m` roots & Modified Newton, and explain Secant & root sensitivity.
- Materials: `Chp1.pdf`, `review_keypoints.pptx` (#5–#7), `2023-Jan Q2(a–e)`, `2023-Autumn Q2(a), Q3(c)`, `2024-Jan Q1(e), Q2(a–c)`.

| ID | Objective | Type | Status | Evidence / Next Review |
| :--- | :--- | :--- | :--- | :--- |
| D2.1 | IVT root bracketing & Bisection error bound `(b0−a0)/2^(n+1)` | `procedure` | `todo` | 2023-Jan Q2(a)(b), 2024-Jan Q1(e) |
| D2.2 | Fixed-Point Iteration contraction, `|g'(r)| < 1` & fastest convergence | `concept` | `todo` | 2023-Jan Q2(c)(d), 2024-Jan Q2(a)(b) |
| D2.3 | Designing quadratic FPI (`φ'(r) = 0`) & Newton's Method 3-step hand trace | `procedure` | `todo` | 2023-Aut Q2(a), Q3(c), 2024-Jan Q2(c) |
| D2.4 | Convergence order `p`, multiplicity `m` (`S=(m−1)/m`), Modified Newton & Secant | `concept` | `todo` | Chp1 pp. 33–57 |

## Day 3: Systems of Linear Equations — LU, Pivoting, Jacobi & Gauss-Seidel (`Chp2`)
- Lesson: [`lessons/day03-linear-systems-lu-iterative.html`](./lessons/day03-linear-systems-lu-iterative.html)
- Objective: Solve linear systems via Gaussian Elimination & LU Factorization (`Ly=b`, `Ux=y`), test existence of LU without row swaps (leading principal minors), apply Partial Pivoting & `PA=LU`, formulate & iterate Jacobi, Gauss-Seidel, and SOR methods, and prove convergence via Strict Diagonal Dominance & Spectral Radius `ρ(B) < 1`.
- Materials: `Chp2.pdf`, `2023-Jan Q3(a–c)`, `2023-Autumn Q3(a)`, `2024-Jan Q3(a–b)`.

| ID | Objective | Type | Status | Evidence / Next Review |
| :--- | :--- | :--- | :--- | :--- |
| D3.1 | LU Factorization (`A = LU`) & two-step forward/backward substitution | `procedure` | `todo` | All 3 past exams Q3(a) |
| D3.2 | Existence of LU without row swap, swamping & `PA = LU` partial pivoting | `concept` | `todo` | 2023-Jan Q3(b) + Chp2.4 |
| D3.3 | Jacobi & Gauss-Seidel iteration formulas & 2-step hand execution | `procedure` | `todo` | All 3 past exams Q3 |
| D3.4 | Convergence test: Strict Diagonal Dominance → Spectral Radius `ρ(B) < 1` & SOR | `concept` | `todo` | 2024-Jan Q3(b), 2023-Aut Q3(a)(ii) |

## Day 4: Polynomial Interpolation & Cubic Splines (`Chp3`)
- Lesson: [`lessons/day04-interpolation-splines.html`](./lessons/day04-interpolation-splines.html)
- Objective: Prove uniqueness of degree `≤ n−1` interpolating polynomials, construct Lagrange & Newton's Divided Difference polynomials (without unnecessary expansion) to estimate target values, bound interpolation error & explain Runge phenomenon, and verify/formulate Natural Cubic Splines (`C²` continuity).
- Materials: `Chp3.pdf`, `review_keypoints.pptx` (#10–#11), `2023-Jan Q2(f)`, `2023-Autumn Q4(c)`, `2024-Jan Q3(c)`.

| ID | Objective | Type | Status | Evidence / Next Review |
| :--- | :--- | :--- | :--- | :--- |
| D4.1 | Main Theorem of Interpolation & Lagrange basis `l_j(x)` | `procedure` | `todo` | 2023-Jan Q2(f) + Chp3.1 |
| D4.2 | Newton's Divided Difference recursive table, symmetry & derivative identity | `procedure` | `todo` | 2023-Aut Q4(c), 2024-Jan Q3(c) |
| D4.3 | Remainder theorem `f^(n)(ξ)/n! · ω_n(x)` & Runge Phenomenon | `concept` | `todo` | Chp3.2 pp. 42–45 |
| D4.4 | Natural Cubic Splines (`S, S', S''` continuity + `S''(x1)=S''(xn)=0`) | `concept` | `todo` | Chp3.4 pp. 48–71 |

## Day 5: Least Squares, Data Linearization & QR Factorization (`Chp4`)
- Lesson: [`lessons/day05-least-squares-qr.html`](./lessons/day05-least-squares-qr.html)
- Objective: Form and solve Normal Equations `A^T A x = A^T b` for inconsistent systems, linear/polynomial/basis models, and vector-subspace projections, linearize nonlinear curves (`y = c1 e^(c2 t)`, `y = c1 t^(c2)`, `y = ln(a/(bx+1))`), and perform Gram-Schmidt & Householder QR factorization (`R̂ x = Q̂^T b`).
- Materials: `Chp4.pdf`, `review_keypoints.pptx` (#12), `2023-Jan Q3(d)`, `2023-Autumn Q3(b), Q4(b)`.

| ID | Objective | Type | Status | Evidence / Next Review |
| :--- | :--- | :--- | :--- | :--- |
| D5.1 | Normal Equations `Φ^T Φ c = Φ^T f` & geometric orthogonal projection | `procedure` | `todo` | 2023-Jan Q3(d), 2023-Aut Q4(b) |
| D5.2 | Nonlinear data linearization (exponential, power, `y = ln(a/(bx+1))`) | `procedure` | `todo` | 2023-Autumn Q3(b) |
| D5.3 | Classical & Modified Gram-Schmidt QR (`A = Q̂ R̂` → `R̂ x = Q̂^T b`) | `procedure` | `todo` | Chp4.3.1–4.3.2 |
| D5.4 | Householder reflectors `H = I − 2vv^T/(v^T v)` orthogonal triangularization | `concept` | `todo` | Chp4.3.3 |

## Day 6: Numerical Differentiation & Integration (`Chp5`)
- Lesson: [`lessons/day06-diff-integration-quadrature.html`](./lessons/day06-diff-integration-quadrature.html)
- Objective: Derive & apply forward, backward, and 3-point centered 1st/2nd finite-difference formulas with truncation error bounds, balance truncation vs rounding error (`h_best ≈ ε_mach^(1/3)`), apply Trapezoid, Simpson's, and Composite Newton-Cotes quadrature with error terms, determine Degree of Precision, and execute Gaussian Quadrature (`2n−1`) with interval mapping.
- Materials: `Chp5.pdf`, `review_keypoints.pptx` (#13–#14), `2023-Autumn Q4(a)`.

| ID | Objective | Type | Status | Evidence / Next Review |
| :--- | :--- | :--- | :--- | :--- |
| D6.1 | Finite differences (2-pt forward, 3-pt centered 1st & 2nd) & error terms | `procedure` | `todo` | 2023-Autumn Q4(a)(i)(ii) |
| D6.2 | Truncation vs rounding error trade-off (`h_best = (3ε_mach/M)^(1/3)`) | `concept` | `todo` | Chp5.1.2 pp. 8–11 |
| D6.3 | Trapezoid, Simpson's, Composite rules, Cotes weights & Degree of Precision | `procedure` | `todo` | 2023-Autumn Q4(a)(iii) + Chp5.2 |
| D6.4 | Gaussian Quadrature (Legendre roots, degree `2n−1`, `[a,b]→[−1,1]`) | `concept` | `todo` | Chp5.5 pp. 42–55 |

## Day 7: ODEs (IVPs & BVPs) & 3-Year Past Exam Capstone (`Chp6`)
- Lesson: [`lessons/day07-odes-bvps-past-exams.html`](./lessons/day07-odes-bvps-past-exams.html)
- Objective: Solve 1st-order linear ODEs analytically via integrating factors, execute Euler, Explicit Trapezoid, Taylor, and RK4 IVP solvers (with LTE/GTE orders), reduce higher-order ODEs to 1st-order systems, handle stiff ODEs with Backward Euler, discretize 2nd-order BVPs via central difference into `Ax = b`, and run a timed 2-hour 4-choose-3 past-exam capstone.
- Materials: `Chp6.pdf`, `review_keypoints.pptx` (#15–#16), `2023-Jan Q4(a–c)`, `2023-Autumn Q2(b)`, `2024-Jan Q4(a–b)` + Full 3-Year Capstone.

| ID | Objective | Type | Status | Evidence / Next Review |
| :--- | :--- | :--- | :--- | :--- |
| D7.1 | Lipschitz uniqueness, analytical integrating factor, Euler & Explicit Trapezoid + LTE/GTE | `procedure` | `todo` | All 3 past exams IVP |
| D7.2 | Higher-order ODE → 1st-order system + Trapezoid/Euler & RK4 / Backward Euler (Stiff) | `procedure` | `todo` | 2023-Jan Q4(b) + Chp6.3–6.6 |
| D7.3 | 2nd-order BVP central-difference discretization into `Ax = b` & solve | `procedure` | `todo` | 2023-Jan Q4(c), 2024-Jan Q4(b) |
| D7.4 | Full 3-Year CS417FZ 2-hour timed exam strategy (best 3 of 4) | `design` | `todo` | 2023-Jan / 2023-Aut / 2024-Jan |
