# Kolmogorov Widths of Cartesian Squares Are Not Comparably Bounded Below

Lean 4 formalization and companion paper resolving
[MathOverflow 233102](https://mathoverflow.net/questions/233102) (asked by Jochen Wengenroth on
March 8, 2016) in the negative: for bounded linear operators $T : X \to Y$ between Banach spaces
and diagonal Cartesian squares $T \times T : X \times X \to Y \times Y$ under the maximum norm
$\|(x_1, x_2)\| = \max(\|x_1\|, \|x_2\|)$, there is no universal constant $c > 0$ satisfying
$\delta_{2n}(T \times T) \ge c\,\delta_n(T)$ for all $n \ge 0$, where $\delta_n(T)$ is the $n$-th
Kolmogorov width.

We construct, for every $n \ge 1$, a skew-symmetric orthogonal matrix $A \in M_{2n}(\mathbb{R})$
with $A^2 = -I_{2n}$ whose operator $T$ on $\ell^1_{2n}(\mathbb{R})$ satisfies
$\|T\| \le \sqrt{2n}$, $\delta_{2n}(T \times T) \le 1$, and
$\delta_n(T) \ge c_0 \sqrt{n / \log(n + 1)}$ for an explicit constant $c_0 > 0$ (sharp up to
$\sqrt{\log(n + 1)}$), while its complexification on $\ell^1_{2n}(\mathbb{C})$ satisfies
$\delta_n(T_{\mathbb{C}}) \le 1$. Taking a weighted block-diagonal sum of oversampled blocks also
yields a single compact operator $T$ on $\ell^1(\mathbb{N}, \mathbb{R})$ with
$\inf_{n \ge 1} \delta_{2n}(T \times T) / \delta_n(T) = 0$. The formalization includes a
self-contained proof of sub-Gaussian Haar concentration on $\mathrm{SO}(m)$ ($m \ge 4$) via a
reversible random planar-rotation Markov kernel and truncated Poisson sums, right-preconditioned
$(I + J_0^{\mathsf{T}} J_0)^{-1/2}$ Ky Fan second-moment estimates on $\mathrm{SO}(2n)$, and
Maurey's empirical Frobenius covering lemma. (Whether a positive constant exists when restricted
solely to complex Banach spaces remains open; see Remark 7.3 of the paper.)

## Contents

- `Mathoverflow233102.lean` — standalone self-contained proof (7,322 lines, 13 Mathlib imports,
  no `sorry`, `decide`, `native_decide`, or custom axioms).
- `Challenge.lean` — target definitions and theorem specifications for kernel-level verification.
- `Solution.lean` — entry point re-exporting `Mathoverflow233102`.
- `comparator.json` — configuration for `comparator` verification using only `propext`,
  `Quot.sound`, and `Classical.choice`.
- `paper/mathoverflow_233102.tex`, `paper/mathoverflow_233102.pdf` — companion mathematical paper.
- `formalization.yaml` — machine-readable formalization metadata.

## Public Declarations

All public declarations live in namespace `Mathoverflow233102`:

| Declaration | Paper | Role |
| :--- | :--- | :--- |
| `kolmogorovWidth` | Section 1.1 | The $n$-th Kolmogorov width $\delta_n(T)$ over any `RCLike` field |
| `l1MatrixOp` | Section 1.1 | Continuous $\mathbb{K}$-linear matrix operator on $\ell^1_m(\mathbb{K})$ |
| `exists_l1_kolmogorovWidth_product_gap` | Theorem 1.2 | Quantitative $\sqrt{n / \log(n + 1)}$ gap on $\ell^1_{2n}(\mathbb{R})$ for all $n \ge 1$ |
| `exists_l1_complexification_kolmogorovWidth_gap` | Theorem 1.3 | Real-versus-complexification width gap for $A^2 = -I_{2n}$ and all $n \ge 1$ |
| `exists_compact_l1_kolmogorovWidth_product_unbounded` | Theorem 1.4 | Single compact counterexample on $\ell^1(\mathbb{N}, \mathbb{R})$ |
| `mathoverflow_233102` | Theorem 1.1 | Negative resolution of MathOverflow 233102 |

## Building

Requires Lean `v4.35.0-rc2` (specified in `lean-toolchain`) and Mathlib `v4.35.0-rc2`:

```bash
lake exe cache get
lake build
```

## Authors and License

Shubham Milind Phal and Gemini (Google DeepMind). Licensed under Apache-2.0 (`LICENSE`).
