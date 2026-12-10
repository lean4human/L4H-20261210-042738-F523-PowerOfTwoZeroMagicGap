# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Three-dimensional zero-magic-gap subspaces in power-of-two qudit dimensions

## Original statement

    Prove that for every integer $m\ge 2$ there is a complex-linear isometry $V:\mathbb{C}^3\to\mathbb{C}^{2^m}$ whose average stabilizer entropy gap is exactly zero, $\Delta M(V)=0$. Equivalently, the image of $V$ is a three-dimensional subspace with zero average magic gap for the single-qudit Weyl–Heisenberg structure.

## Source or original work

    Simone Cepollaro, Gianluca Cuffaro, Matthew B. Weiss, Stefano Cusumano, Alioscia Hamma and Seth Lloyd, Stabilizer Entropy of Subspaces, arXiv:2512.23013v1 (28 December 2025). DOI 10.48550/arXiv.2512.23013. §V.A, p. 14, paragraph following the description of BFGS optimization, and §IX, p. 24, paragraph beginning “Some numerical data still reveal unexpected patterns”.

## Definitions and assumptions

    Use the single-qudit Weyl–Heisenberg operators in both dimensions $3$ and $d_B=2^m$. In the cyclic basis indexed by $\mathbb{Z}/d\mathbb{Z}$, let $X_d|k\rangle=|k+1\bmod d\rangle$, $Z_d|k\rangle=e^{2\pi i k/d}|k\rangle$, and $\tau_d=-e^{\pi i/d}$. Take the representatives $0,\ldots,d-1$ in the displacement formula and let $T_\sigma$ permute the four tensor factors. Write $V^\dagger V=I_3$ for the isometry condition. The gap is the Haar average over pure qutrit states of the extrinsic minus intrinsic linear stabilizer entropy. With the notation of Eqs. (III.4) and (III.7)–(III.9) it is given by the following formulas.
    
    $$
    \begin{aligned}
    D_a^{(d)}&=\tau_d^{a_1a_2}X_d^{a_1}Z_d^{a_2}, \qquad
    Q_d=\frac{1}{d^2}\sum_{a\in(\mathbb{Z}/d\mathbb{Z})^2}
      (D_a^{(d)}\otimes (D_a^{(d)})^\dagger)^{\otimes 2},\\
    A_{4,d}&=\frac{1}{24\binom{d+3}{4}}\sum_{\sigma\in S_4}T_\sigma,\\
    \Delta M(V)&=3\operatorname{Tr}(Q_3A_{4,3})-
      d_B\operatorname{Tr}\!\left(Q_{d_B}V^{\otimes4}A_{4,3}(V^\dagger)^{\otimes4}\right).
    \end{aligned}
    $$
