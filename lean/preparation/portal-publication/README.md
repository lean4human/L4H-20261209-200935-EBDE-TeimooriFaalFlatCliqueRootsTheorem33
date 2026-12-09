# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Real-rootedness of clique polynomials of K₄-free flat graphs (Teimoori Faal, Question 4.1)

## Original statement

    Must the clique polynomial $C(G,x)$ of every finite simple undirected $K_4$-free flat graph $G$ have only real zeros? Theorem 3.3 asserts this, and Question 4.1 asks for an algorithmic proof.

## Source or original work

    Hossein Teimoori Faal, On Clique Roots of Flat Graphs, arXiv:2112.09721v1 (17 December 2021), DOI 10.48550/arXiv.2112.09721. Question 4.1 is in §4 on p. 6 and refers to Theorem 3.3 on p. 5. The graph convention and equation (1) are on p. 1, Definition 2.1 is on p. 2, and flatness is defined in Definition 2.2 on p. 4.

## Definitions and assumptions

    A graph is $K_4$-free if it has no clique of size four. It is flat if each edge belongs to at most two triangles. For a finite graph $G$, let $c_j(G)$ count cliques of size $j$, let $c_0(G)=1$ count the empty clique, and let $\omega(G)$ be the largest clique size. Its clique polynomial is
    $$C(G,x)=\sum_{j=0}^{\omega(G)} c_j(G)x^j.$$
