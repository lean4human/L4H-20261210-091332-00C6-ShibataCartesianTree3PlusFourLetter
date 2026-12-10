# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does an infinite 3+-Cartesian-tree-square-free word exist over four letters?

## Original statement

    Does there exist a one-sided infinite word on $\Sigma_4$ in which every pair of consecutive factors of the same length $h\ge 3$ has different Cartesian-tree shapes?
    
    $$
    \exists w:\mathbb N\to\Sigma_4,\quad
    \forall i,h\in\mathbb N,\quad h\ge 3\ \Longrightarrow\
    \operatorname{CT}(w[i..i+h))\ne\operatorname{CT}(w[i+h..i+2h)).
    $$
    
    The threshold is on the half-length. The forbidden factors have total length $2h\ge 6$.

## Source or original work

    Hiroki Shibata, Takuya Mieno, Dominik Köppl, and Shunsuke Inenaga, Relaxation of Square-Freeness, arXiv:2607.00674v2 (14 July 2026). Table 1, Cartesian-Tree Equivalence, row σ = 4 and column ℓ = 3 (PDF p. 2). The caption defines the question mark in this cell as a case that remains open. Table 2, Cartesian-Tree Equivalence, column ℓ = 3 (PDF p. 11). The σ = 4 dash inherits infiniteness from the waved ∞ at σ = 3, which marks an experimental conjecture.

## Definitions and assumptions

    Let $\Sigma_4=\{0<1<2<3\}$ and let $w[i..j)$ denote the factor at positions $i,\ldots,j-1$ of a word indexed by $\mathbb N=\{0,1,\ldots\}$. Define $\operatorname{CT}$ of the empty word to be the empty tree. For a nonempty word choose the leftmost occurrence of its minimum as the root, and recursively form the left and right subtrees from the factors before and after that position. Compare the resulting ordered binary tree shapes with the original letter labels erased.
