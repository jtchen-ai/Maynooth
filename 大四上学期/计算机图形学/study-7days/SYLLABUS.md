# Syllabus: CS426FZ Computer Graphics (7-Day Roadmap)

Strategy: `teach_first` (intuition + interactive sandbox → core rules & exam traps → worked derivation stepper → spaced recall → anti-clue exam quiz & Feynman check)

## Day 1: Graphics Foundations, Applications & Display Hardware
- Lesson: [`lessons/day01-foundations-devices.html`](./lessons/day01-foundations-devices.html)
- Objective: Distinguish Raster vs Vector and Interactive vs Passive graphics, explain all 8 application areas (especially Entertainment & GUI), classify I/O devices, and draw/explain CRT (Raster vs Random Scan), Color CRT (Beam-Penetration vs Shadow-Mask), LCD, LED, DVST, Plasma, and 3D Displays.
- Materials: `Computer Graphics-CS426-Lectures-1.pdf` (pp. 1–92), `2024-CS426FZ-January.pdf` (Q1a, Q1b, Q1c).

| ID | Objective | Type | Status | Evidence / Next Review |
| :--- | :--- | :--- | :--- | :--- |
| D1.1 | Interactive vs Passive graphics & Raster vs Vector with examples | `concept` | `todo` | Exam Q1(a) anchor |
| D1.2 | 8 application areas of CG (CAD, Entertainment, GUI elements, Visualization) | `memory` | `todo` | Exam Q1(b) anchor |
| D1.3 | Input/Output devices (Manual vs Direct; Impact vs Non-Impact; Plotters) | `memory` | `todo` | Lecture 1 pp. 59–76 |
| D1.4 | Display devices: CRT, Color CRT, LCD, LED, **DVST components**, Plasma, 3D | `concept` | `todo` | Exam Q1(c) anchor |

## Day 2: Color Models, Digital Images, 2D vs 3D & 2D Transformations
- Lesson: [`lessons/day02-color-images-2d-transforms.html`](./lessons/day02-color-images-2d-transforms.html)
- Objective: Contrast RGB (additive) vs CMYK (subtractive) color models, explain pixel representation & image formats, distinguish 2D vs 3D with diagrams, and compute 2D Translation, Scaling, Rotation (CCW/CW), and all 4 2D Reflections using both coordinate equations and 3×3 homogeneous matrices.
- Materials: `Computer Graphics-CS426-Lectures-2.pdf` (pp. 1–54), `2024-CS426FZ-January.pdf` (Q1d, Q2a).

| ID | Objective | Type | Status | Evidence / Next Review |
| :--- | :--- | :--- | :--- | :--- |
| D2.1 | Additive RGB vs Subtractive CMYK vectors & image file formats (JPEG/PNG/GIF/TIFF) | `memory` | `todo` | Lecture 2 pp. 2–14 |
| D2.2 | 2D vs 3D representations with comparison table & exam diagrams | `concept` | `todo` | Exam Q1(d) anchor |
| D2.3 | 2D Translation & 2D Scaling derivations and worked coordinate problems | `procedure` | `todo` | Exam Q2(a) anchor |
| D2.4 | 2D Rotation (trig proof, CCW `+θ` vs CW `−θ`) & 4 types of 2D Reflection (3×3 matrices) | `procedure` | `todo` | Lecture 2 pp. 32–54 |

## Day 3: Homogeneous Coordinates & 3D Transformations
- Lesson: [`lessons/day03-3d-transforms-homogeneous.html`](./lessons/day03-3d-transforms-homogeneous.html)
- Objective: Explain why 4×4 homogeneous coordinates unify affine transformations, and accurately compute 3D Translation, 3D Scaling, 3D X/Y/Z-axis Rotations (respecting the `Ry` sign flip), and 3D XY/XZ/YZ-plane Reflections on multi-vertex 3D objects.
- Materials: `Computer Graphics-CS426-Lectures-2.pdf` (pp. 55–89), `2024-CS426FZ-January.pdf` (Q2b, Q2c).

| ID | Objective | Type | Status | Evidence / Next Review |
| :--- | :--- | :--- | :--- | :--- |
| D3.1 | Homogeneous coordinate representation (column-vector convention & matrix composition) | `concept` | `todo` | Unifies Translation + linear maps |
| D3.2 | 3D Translation & 3D Scaling multi-vertex hand calculation | `procedure` | `todo` | Exam Q2(c) exact anchor |
| D3.3 | 3D Principal-Axis Rotations (`Rx`, `Ry`, `Rz`) and sign-pattern mastery | `procedure` | `todo` | Lecture 2 pp. 70–81 |
| D3.4 | 3D Reflections across `xy`, `xz`, `yz` planes with diagrams & 4×4 matrices | `procedure` | `todo` | Exam Q2(b) exact anchor |

## Day 4: Output Primitives, Region Filling & Line Drawing Algorithms
- Lesson: [`lessons/day04-primitives-lines-filling.html`](./lessons/day04-primitives-lines-filling.html)
- Objective: Distinguish Point/Line/Polyline/Polygon primitives, compare Seed Fill (Flood Fill vs Boundary Fill) with Scan-Line Fill using diagrams, and hand-trace DDA, Bresenham's, and Mid-Point line drawing algorithms cleanly on any endpoints.
- Materials: `Computer Graphics-CS426-Lectures-3.pdf` (pp. 1–59), `CS426FZ-Assignment-3.pdf`, `CS426FZ-Assignment-4.pdf`, `2024-CS426FZ-January.pdf` (Q3a, Q3b, Q3c).

| ID | Objective | Type | Status | Evidence / Next Review |
| :--- | :--- | :--- | :--- | :--- |
| D4.1 | Output primitives (Polyline vs Polygon) & Seed Fill (Flood/Boundary) vs Scan-Line Fill | `concept` | `todo` | Exam Q3(a) anchor |
| D4.2 | DDA Line Drawing algorithm (3 slope cases `m<1`, `m>1`, `m=1`) & worked trace | `procedure` | `todo` | Exam Q3(b) anchor |
| D4.3 | Bresenham's Line Drawing algorithm (`p0 = 2Δy − Δx`) & `(9,18)→(14,22)` trace | `procedure` | `todo` | Exam Q3(c) exact anchor |
| D4.4 | Mid-Point Line Drawing algorithm (Pitteway & Van Aken: `Δd = 2(Δy−Δx)`) | `procedure` | `todo` | Lecture 3 pp. 49–59 |

## Day 5: Window/Viewport & Clipping Algorithms (Point, Line, Polygon, Text)
- Lesson: [`lessons/day05-clipping-algorithms.html`](./lessons/day05-clipping-algorithms.html)
- Objective: Explain Window vs Viewport, write & trace the Point Clipping algorithm, execute Cohen-Sutherland (`TBRL`), Liang-Barsky, and Midpoint Subdivision line clipping, trace Sutherland-Hodgman & Weiler-Atherton polygon clipping, and diagram all 3 Text Clipping strategies.
- Materials: `Computer Graphics-CS426-Lectures-4.pdf` (pp. 1–69), `CS426FZ-Assignment-5.pdf`, `2024-CS426FZ-January.pdf` (Q4a, Q4b).

| ID | Objective | Type | Status | Evidence / Next Review |
| :--- | :--- | :--- | :--- | :--- |
| D5.1 | Window vs Viewport & Point Clipping (4 inequalities + algorithm) | `procedure` | `todo` | Exam Q4(b) anchor |
| D5.2 | Cohen-Sutherland (`TBRL` 9 zones, `OR`/`AND`, boundary intersections) | `procedure` | `todo` | Assignment 5 + Lecture 4 pp. 19–30 |
| D5.3 | Liang-Barsky parametric clipping (`pk, qk, t1, t2`) & Midpoint Subdivision | `procedure` | `todo` | Lecture 4 pp. 32–41 |
| D5.4 | Polygon Clipping (Sutherland-Hodgman 4 cases vs Weiler-Atherton) & Text Clipping (3 modes) | `concept` | `todo` | Exam Q4(a) anchor |

## Day 6: Rendering Techniques, Illumination, Reflection & Shading Models
- Lesson: [`lessons/day06-rendering-lighting-shading.html`](./lessons/day06-rendering-lighting-shading.html)
- Objective: Contrast Real-Time vs Offline rendering, explain Z-Buffer, Scan-Line (AEL), Hidden Line, and Ray Tracing with diagrams, distinguish Texture Mapping, Bump Mapping, and Motion Blur, classify 3 Light Sources, compute Ambient/Diffuse/Specular reflection, and compare Flat, Gouraud, and Phong shading.
- Materials: `Computer Graphics-CS426-Lectures-5.pdf` (pp. 1–20, 42–59), `CS426FZ-Assignment-Question2.pdf`, `2024-CS426FZ-January.pdf` (Q4d, Q5a, Q5b, Q5c, Q5d).

| ID | Objective | Type | Status | Evidence / Next Review |
| :--- | :--- | :--- | :--- | :--- |
| D6.1 | Rendering types & Z-Buffer (2 arrays), Scan-Line (AEL), Hidden Line, Ray Tracing | `concept` | `todo` | Exam Q5(b), Q5(c) anchors |
| D6.2 | Rendering features: Shading, Texture Mapping, Bump Mapping, Motion Blur | `concept` | `todo` | Exam Q5(d) anchor |
| D6.3 | Lighting factors & 3 Light Sources (Point, Parallel, Distributed) | `memory` | `todo` | Exam Q5(a) anchor |
| D6.4 | Ambient, Diffuse (Lambertian), Specular (Phong) equations + Flat/Gouraud/Phong shading | `procedure` | `todo` | Exam Q4(d) anchor |

## Day 7: Animation, Cameras, GPUs, Software Stack & 2024 Past Exam Capstone
- Lesson: [`lessons/day07-animation-camera-gpu-exam.html`](./lessons/day07-animation-camera-gpu-exam.html)
- Objective: Explain Animation functions (Morphing, Panning, Zooming, Fractals), Camera models (Thin-Lens vs Pinhole) & 6 components, Graphics Cards & GPU standards (CUDA/OpenCL/OpenACC/OpenMP), OpenGL (`gl`/`glu`/`glut`)/Blender/Unity, and execute a full timed 2-hour `2024-CS426FZ-January` mock exam strategy.
- Materials: `Computer Graphics-CS426-Lectures-5.pdf` (pp. 21–41), `Computer Graphics-CS426-Lectures-6.pdf` (pp. 1–56), `CS426FZ-Assignment-Question1.pdf`, `2024-CS426FZ-January.pdf` (Full Q1–Q5).

| ID | Objective | Type | Status | Evidence / Next Review |
| :--- | :--- | :--- | :--- | :--- |
| D7.1 | Computer Animation (5 visual changes, 7 apps, Morphing/Panning/Zooming/Fractals) | `concept` | `todo` | Lecture 5 pp. 21–41 |
| D7.2 | Camera models (Thin-Lens vs Pinhole) & 6 components (Aperture, Shutters, Prime vs Zoom Lens) | `memory` | `todo` | Lecture 6 pp. 2–18 |
| D7.3 | Graphics Cards (Integrated/Discrete, VGA/HDMI/DVI) & GPU/API stack (CUDA/OpenCL/OpenGL/Blender/Unity) | `design` | `todo` | Lecture 6 pp. 19–56 |
| D7.4 | Full `2024-CS426FZ-January` 2-hour timed exam walkthrough & question-selection strategy | `design` | `todo` | Complete Q1 + 2 of Q2–Q5 |
