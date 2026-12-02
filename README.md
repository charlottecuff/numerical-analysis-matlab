# Numerical Analysis: Polynomial Interpolation in MATLAB

MATLAB work from my **numerical analysis** module (NA-DS, BSc Mathematics and Computer Science, Nottingham Trent University), covering how to approximate functions with polynomials and how to bound the error.

> Weekly lab exercises and the start of a coursework assignment. Some exercises follow examples from the lecture notes.

## Topics

| Folder | What it covers |
|---|---|
| `week 1/` | **Linear interpolation:** estimating `log10(7)` from nearby data points and writing P₁(x) in standard form |
| `week 2/` | **Lagrange interpolation:** building P₂(x), and bounding the interpolation error using higher derivatives |
| `week 3/` | **Chebyshev points:** interpolating at Chebyshev nodes to reduce error, divided differences, and comparing the true error of a quadratic approximation of eˣ on [0, 2] with the theoretical error bound |
| `coursework/` | Generating a data table from a parameter `r`, and finding the cubic interpolating polynomial P₃(x) for f(x) = (1 + r)·x·sin(x) |

## Running it

Open the folder in MATLAB and run any script, for example:
```matlab
cd coursework
coursework_script
```

## Skills shown
- Translating numerical methods from mathematical notation into code
- Analysing and bounding approximation error
- Vectorised MATLAB (element-wise operations, plotting)

---

**Charlotte Cuff**, BSc Mathematics and Computer Science (2:1), Nottingham Trent University · [Portfolio](https://charlottecuff.github.io)
