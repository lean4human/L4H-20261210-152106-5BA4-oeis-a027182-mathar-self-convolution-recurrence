# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mathar’s recurrence conjecture for the self-convolution of four-diamondized Pascal rows

## Original statement

    For integers $n\ge 0$ and $0\le k\le n$, define the four-diamondized Pascal array of OEIS A027170 by
    $$
    \begin{aligned}
    t(n,k)&=\binom{n+2}{k+1}+\binom{n+1}{k}+\binom{n+1}{k+1}+\binom{n}{k},\\
    T(n,k)&=t(n,k)-t(0,0)+1.
    \end{aligned}
    $$
    For each $n\ge 1$, take the central coefficient of the square of the row polynomial to obtain the self-convolution sequence of OEIS A027182.
    $$
    g_n(X)=\sum_{k=0}^{n}T(n,k)X^k\in\mathbb N[X],
    \qquad a_n=[X^n]\,g_n(X)^2.
    $$
    Prove that for every integer $n\ge 6$,
    $$
    \begin{aligned}
    &2(n+2)a_n+(-17n-23)a_{n-1}+(47n+36)a_{n-2}\\
    &\quad+2(-22n-17)a_{n-3}+4(-n+20)a_{n-4}\\
    &\quad+8(2n-9)a_{n-5}+24(12n-47)=0.
    \end{aligned}
    $$

## Source or original work

    R. J. Mathar’s May 6, 2026 contribution to Clark Kimberling’s OEIS A027182 (revision 8), FORMULA. COMMENTS defines the sequence using the array in A027170 (revision 32).

## Definitions and assumptions

    The row entries use natural-number subtraction. The recurrence is an equality in $\mathbb Z$. The sequence starts at $n=1$, so all six terms are in its published range for $n\ge 6$.
