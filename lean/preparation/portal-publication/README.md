# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Overlap-Three Product Formula for the Permutation Pattern 135289467

## Original statement

    Let $\pi=(1,3,5,2,8,9,4,6,7)$. For each integer $j\ge 1$, put $n_j=9+6(j-1)$ and let $A_j$ count the permutations $\sigma$ of $\{1,\ldots,n_j\}$ satisfying
    $$
    \sigma_{6t+a}<\sigma_{6t+b}\quad\Longleftrightarrow\quad\pi_a<\pi_b
    \qquad(0\le t<j,\ 1\le a,b\le9),
    $$
    for integer indices $t,a,b$. These windows start at $1+6t$, so successive prescribed windows overlap in three positions. Extra occurrences of $\pi$ at other starts are allowed.
    
    Do the following identities hold, with the recurrence required for every integer $j\ge 3$?
    
    $$
    A_1=1,\qquad A_2=30,\qquad
    A_j=\left(121\binom{j-3}{0}+168\binom{j-3}{1}+72\binom{j-3}{2}\right)A_{j-1}
    \quad (j\ge 3).
    $$

## Source or original work

    Natasha Blitvić, Mohammed Slim Kammoun, Einar Steingrímsson, Permutations, Pattern Covers, Posets and Positivity: Part I: Patterns and Posets, arXiv:2610.29846v1 (21 October 2026). DOI 10.48550/arXiv.2610.29846. §7, item 10, p. 49, the example of 135289467 with overlap 3.

## Definitions and assumptions

    The pattern and overlap are fixed. The count is defined for positive integers $j$ on the full symmetric group of degree $9+6(j-1)$, with every strict comparison required in each prescribed window.
