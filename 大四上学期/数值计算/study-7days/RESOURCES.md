# CS417FZ Numerical Computation Resources

## Local User Materials (Primary Course Ground Truth)
- [`Chp0.pdf`](../Chp0.pdf) — Fundamentals: Horner nested multiplication, Binary↔Decimal, IEEE-754 & `ε_mach`, absolute/relative errors, condition numbers, multivariable error propagation, significant digits, loss of significance. → **Day 1**
- [`Chp1.pdf`](../Chp1.pdf) — Solving Equations: IVT, Bisection Method & `(b0−a0)/2^(n+1)`, Contractive Mapping & Fixed-Point Iteration, Linear/Quadratic Convergence, Newton's Method, Multiplicity `m` & Modified Newton, Secant Method, Root Sensitivity. → **Day 2**
- [`Chp2.pdf`](../Chp2.pdf) — Linear Systems: Forward/Backward Substitution, Gaussian Elimination, LU Factorization & leading principal minors, Partial Pivoting & `PA=LU`, Jacobi, Gauss-Seidel, SOR, Strict Diagonal Dominance & Spectral Radius `ρ(B) < 1`. → **Day 3**
- [`Chp3.pdf`](../Chp3.pdf) — Interpolation: Main Theorem, Lagrange form, Newton's Divided Differences & remainder, Runge Phenomenon, Natural Cubic & Quadratic Splines. → **Day 4**
- [`Chp4.pdf`](../Chp4.pdf) — Least Squares: Normal Equations `Φ^T Φ c = Φ^T f`, Column-Space Projection, Polynomial & Spline Fitting, Nonlinear Data Linearization, Gram-Schmidt (Classical & Modified) & Householder QR Factorization. → **Day 5**
- [`Chp5.pdf`](../Chp5.pdf) — Numerical Differentiation & Integration: 2-pt & 3-pt Finite Differences, Rounding vs Truncation Optimal `h_best`, Trapezoid/Simpson/Newton-Cotes & Composite rules, Degree of Precision, Gaussian Quadrature. → **Day 6**
- [`Chp6.pdf`](../Chp6.pdf) — Ordinary Differential Equations: Slope Fields, Lipschitz Uniqueness & IVP Condition Number `e^(L(t−a))`, 1st-Order Linear Integrating Factor, Euler, Explicit Trapezoid, Taylor Order `k`, Higher-Order Systems, Midpoint & RK4 (note slide p. 51 typo corrected to `h/6(s1+2s2+2s3+s4)`), Stiff ODEs & Backward Euler, Equilibrium Stability. → **Day 7**
- [`review_keypoints.pptx`](../review_keypoints.pptx) — Official 16-point instructor exam review checklist. → **Mapped across Days 1–7**
- [`2023-CS417FZ -January.pdf`](../Exam%20Papers/2023-CS417FZ%20-January.pdf), [`2023-CS417FZ-Autumn.pdf`](../Exam%20Papers/2023-CS417FZ-Autumn.pdf), [`2024-CS417FZ-January.pdf`](../Exam%20Papers/2024-CS417FZ-January.pdf) — Official 3 past exam papers (2h, answer best 3 of 4). → **Embedded in Days 1–7**

## Knowledge (Course Reference Textbook)
- Timothy Sauer, *Numerical Analysis* (2nd/3rd Edition, Pearson) — Primary textbook matching the lecture numbering (`Chp0`–`Chp6`), notation, and worked problems (`P5`, `P43`, `P149`, `P200`, `P252`, `P291`, `P335`).

## Printable Course Reference
- [`reference/cs417-exam-cheatsheet.html`](./reference/cs417-exam-cheatsheet.html) — Compressed, printable exam-day formula, error-bound, and convergence-test cheatsheet.

## Gaps
- Finite-difference BVP (`x'' = f(t, x)`) appears on both `2023-Jan Q4(c)` and `2024-Jan Q4(b)` using Chp5's central difference `x''(t_i) ≈ (x_{i-1} − 2x_i + x_{i+1})/h²` combined with Chp2's linear system solver — explicitly covered in depth on **Day 7** even though `Chp6.pdf` ends at Section 6.6!
- Slide 4 of `review_keypoints.pptx` had empty extracted text (corresponds to items #8–#9: LU factorization & Jacobi/Gauss-Seidel iterative methods, fully verified from `Chp2.pdf` and all 3 past papers).
