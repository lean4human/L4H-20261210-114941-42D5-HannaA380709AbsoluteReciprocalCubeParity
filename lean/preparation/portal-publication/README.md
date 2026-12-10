# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s parity conjecture for OEIS A380709

## Original statement

    Let $A(x)=\sum_{n\ge 0}a(n)x^n$ be the ordinary generating series for OEIS A380709, specified by the formal equation
    $$
    A(x)=1+x\bigl(\operatorname{Abs}(A(x)^{-1})\bigr)^3.
    $$
    
    Show that the equation has a solution in $\mathbb{Z}[[x]]$ with $A(0)=1$ and that, for every such solution and every nonnegative integer $n$,
    $$
    a(n)\equiv\binom{4n-1}{n}\pmod{2}.
    $$
    At $n=0$ the binomial coefficient is interpreted as $\binom{-1}{0}=1$.

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A380709 (author line dated 9 February 2025). A380709, COMMENTS, the sole conjecture. See the entry title for the defining equation, OFFSET for the initial index, and EXAMPLE (“RELATED SERIES”) and PROG for coefficientwise absolute value.

## Definitions and assumptions

    For an integer formal power series $\sum_{j\ge 0}b_jx^j$, define $\operatorname{Abs}(\sum_{j\ge 0}b_jx^j)=\sum_{j\ge 0}|b_j|x^j$. The reciprocal $A(x)^{-1}$ is the multiplicative inverse of $A(x)$ in $\mathbb{Z}[[x]]$, which exists because $A(0)=1$. Take the coefficientwise absolute values of the reciprocal before cubing the resulting series.
