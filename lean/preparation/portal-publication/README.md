# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Minimum vertex count for strict realization of all independent set permutations

## Original statement

    For each positive integer $m$, determine the smallest integer $M(m)$ such that for every permutation $\pi$ of $[m]$ there is a finite simple graph $G$ on at most $M(m)$ vertices with $\alpha(G)=m$ and
    $$
    i_{\pi(1)}(G)<i_{\pi(2)}(G)<\cdots<i_{\pi(m)}(G).
    $$
    
    Give the exact value of $M(m)$ as a function of $m$. Prove that the bound works for every permutation and that a permutation of $[m]$ requires at least $M(m)$ vertices.

## Source or original work

    Taylor Ball, David Galvin, Catherine Hyry and Kyle Weingartner, Independent set and matching permutations, Journal of Graph Theory, volume 99, pages 40–57, 2022. See Problem One dot Four and its restatement in Problem Four dot Three in the second arXiv version.

## Definitions and assumptions

    Write $[m]=\{1,\ldots,m\}$. An independent set of $G$ is a set of vertices with no edge between any two of its vertices. The independence number $\alpha(G)$ is the largest size of an independent set. For $1\le k\le m$, let $i_k(G)$ count the independent sets of size $k$. The graph $G$ may depend on $\pi$.
