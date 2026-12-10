# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cerbai–Claesson–Ernst–Golab Conjecture 8.8 on maxima and Cayley avoidance counts

## Original statement

    Let $A_n(p)$ count the length-$n$ Cayley permutations avoiding a pattern $p$, and let $A_{n,k}(p)$ count those with maximum letter exactly $k$. Cerbai, Claesson, Ernst and Golab’s Conjecture 8.8 compares patterns of the same length with $\max(p)\le \max(q)$. Its prose refers to total avoidance counts, and its displayed notation uses a single subscript where the paper’s exact-maximum notation takes both a maximum and a length.
    
    Does at least one of the following universal comparisons hold? In each comparison, quantify over every common pattern length $m$ and every pair of Cayley patterns $p,q$ of length $m$ satisfying $\max(p)\le\max(q)$.
    
    1. For every host length $n$ and every common exact host maximum $k$, $A_{n,k}(p)\ge A_{n,k}(q)$.
    2. For every host length $n$, $A_n(p)\ge A_n(q)$.

## Source or original work

    Giulio Cerbai, Anders Claesson, Dana C. Ernst and Hannah Golab, Pattern-avoiding Cayley permutations via combinatorial species, Australasian Journal of Combinatorics 94(2) (2026), 267–299. §8, Conjecture 8.8, printed p. 296 (PDF page 30). The same-length assumption appears on p. 295. §4, p. 280, defines containment and total counts and records the unequal counts for 1342 and 1423. §8, p. 293, defines counts at a fixed exact maximum.

## Definitions and assumptions

    A Cayley permutation of length $n$ and maximum $k$ is a word that uses each letter of $\{1,\ldots,k\}$ and no others. A pattern of length $m$ occurs if there are $m$ strictly increasing positions whose letters have the same strict comparisons and equalities as the pattern. All length and maximum indices are nonnegative integers. The empty word has maximum zero. An impossible length and maximum combination has count zero.
