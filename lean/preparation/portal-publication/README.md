# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Odlyzko–Stanley growth dichotomy for Stanley sequences with two-element seeds

## Original statement

    For every positive integer $k$, does the Stanley sequence $S(k)=(a_n)_{n\ge 0}$ satisfy one of the following two growth laws?
    $$
    a_n\asymp n^{\log_2 3}
    \qquad\text{or}\qquad
    a_n\asymp \frac{n^2}{\log n}.
    $$
    Here $\log$ is the natural logarithm. For either comparison function $f$, the relation $a_n\asymp f(n)$ means there are positive real constants $c,C$ and an integer $N\ge 2$ such that $c f(n)\le a_n\le C f(n)$ for every $n\ge N$. The constants and threshold may depend on $k$.

## Source or original work

    Andrew M. Odlyzko and Richard P. Stanley, Some Curious Sequences Constructed with the Greedy Algorithm, January 1978, pages 1–3. The two constant-factor comparisons are stated together in the supplementary discussion of Erdős Problems 271.

## Definitions and assumptions

    Fix a positive integer $k$. Set $a_0=0$ and $a_1=k$. For each $n\ge 1$, let $a_{n+1}$ be the least integer $t>a_n$ such that adjoining $t$ to $\{a_0,\ldots,a_n\}$ creates no three-term arithmetic progression. Equivalently, $a_i+t\ne 2a_j$ for all integers $0\le i<j\le n$.
