# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Minimum full-spark rank of a combinatorially symmetric graph matrix

## Original statement

    Find a closed formula for $\operatorname{nfsr}(G)$, the least rank of a real full-spark matrix in $\mathrm{CSym}(G)$.
    
    The proposed formula is $0$ if $G$ has no edges and $n-k_*$ otherwise. Here $n=|V|$ and $k_*$ is the largest integer $0\le k\le n$ satisfying $k\le\deg_G(v)$ for every $v\in V$ and
    $$
    k(t-1)\le \sum_{i=1}^{t}\bigl(|N_G[B_i]|-|B_i|\bigr)
    $$
    for every family of $t\ge2$ pairwise disjoint nonempty subsets $B_1,\ldots,B_t$ of $V$. Show that the formula gives a rank attained by some full-spark matrix in $\mathrm{CSym}(G)$ and that every full-spark matrix in $\mathrm{CSym}(G)$ has at least this rank.

## Source or original work

    Louis Deaett, Veronika Furst, John Hutchens, and Lon Mitchell, *A matroid characterization of the combinatorially symmetric maximum nullity of a graph*, arXiv:2611.01102v1 (2026), §6, final paragraph, printed and PDF p. 21.

## Definitions and assumptions

    Let $G=(V,E)$ be any finite simple graph. The set $\mathrm{CSym}(G)$ consists of matrices $A\in\mathbb R^{V\times V}$ with $A_{ij}\ne0$ exactly when $\{i,j\}\in E$ for distinct $i,j$. The diagonal is arbitrary. If $r=\operatorname{rank}(A)$, full spark means every $r$-element set of columns is linearly independent. The closed neighborhood $N_G[B]$ is the union of the closed neighborhoods of vertices in $B$. The subsets $B_i$ may leave vertices uncovered.
