# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The exact denominator of half-plane nested-arch probabilities

## Original statement

    For a positive integer $k$, let $F_k$ be the event that the consecutive boundary points labelled $1,\ldots,2k$ are paired by interface paths in fully nested order. Thus, for each $i=1,\ldots,k$, point $i$ is paired with point $2k+1-i$.
    
    Prove that for every integer $k\ge 1$ there is an odd integer $a_k$ such that
    $$
    \mathbb P_{\mathcal H}(F_k)=\frac{a_k}{2^{2k^2+k}}.
    $$
    Equivalently, the probability in lowest terms has denominator $2^{2k^2+k}$.

## Source or original work

    Akyazi-Zavadski, Berestycki and Chhita, On Romik’s rationality conjectures for critical percolation, 2026. Conjecture One dot Four, Equation One dot Three, printed page four.

## Definitions and assumptions

    Use the completely packed $\mathrm{O}(1)$ loop model on the upper half-plane square lattice $\mathcal H$ with vertex set $\mathbb Z\times\mathbb Z_{\ge 0}$. Independently in each square, choose one of two local arc pairings with probability $1/2$. One joins the bottom midpoint to the left midpoint and the top midpoint to the right midpoint. The other joins the bottom midpoint to the right midpoint and the top midpoint to the left midpoint. Glue arcs at shared edge midpoints. Label the boundary midpoint $(j-\tfrac12,0)$ by $j\in\mathbb Z$, using horizontal translation invariance to set the origin. Write $\mathbb P_{\mathcal H}$ for this probability law.
