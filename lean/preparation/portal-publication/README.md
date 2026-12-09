# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do the listed pairs exhaust the caterpillar collisions in principal specialization? (Bingham et al., Remark 3.11)

## Original statement

    Let $n\ge1$ and let $\alpha,\beta$ be admissible compositions of $n$. Suppose their ordinary second principal specializations differ and their ordinary third principal specializations agree as polynomials.
    
    $$
    P_2(\alpha)\ne P_2(\beta)
    \qquad\text{and}\qquad
    P_3(\alpha)=P_3(\beta).
    $$
    
    Writing $[C]$ for the graph-isomorphism class of $C$, must the unordered pair $\{[C_\alpha],[C_\beta]\}$ be one of the following?
    
    $$
    \{[C_{(5,4,3)}],[C_{(4,5,3)}]\}
    \quad\text{or}\quad
    \{[C_{(5,j,j,4,3)}],[C_{(4,j,j,5,3)}]\}
    \quad\text{for some }j\in\mathbb Z_{>0}\,?
    $$

## Source or original work

    Aram Bingham, Kyle Celano, Patricia Commins, Rosa Orellana, Jianping Pan and Mary Claire Simone, Principal specializations of the t-chromatic symmetric function, arXiv:2610.31785v1 (2026). §3.2, Remark 3.11, second question (p. 9, with the base pair introduced on p. 8).

## Definitions and assumptions

    An admissible composition $\alpha=(\alpha_1,\ldots,\alpha_\ell)$ has $\ell\ge1$ positive integer parts summing to $n$. It is $(1)$ or has $\alpha_1,\alpha_\ell\ge2$. The caterpillar $C_\alpha$ has a spine path on $\ell$ vertices. Its $i$th spine vertex has $\alpha_i-1$ attached leaves. For $k=2,3$, use the ordinary principal specialization of the chromatic symmetric function, defined by summing over every proper coloring with colors in the indicated palette.
    
    $$
    P_k(\alpha)=\operatorname{ps}_k(X_{C_\alpha})(q)
    =\sum_{\substack{\kappa:V(C_\alpha)\to\{0,\ldots,k-1\}\\\kappa\ \mathrm{proper}}}
    q^{\sum_{v\in V(C_\alpha)}\kappa(v)}
    \in\mathbb C[q].
    $$
    
    A coloring is proper when adjacent vertices receive different colors.
