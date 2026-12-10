# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sharp passive response and minimum loss rank at a fragmented exceptional point with a sole eigenvalue

## Original statement

    Fix $E\in\mathbb{C}$ with linewidth $\beta=-2\operatorname{Im}E>0$. Prescribe $b\ge 2$ positive Jordan block sizes $m_1,\ldots,m_b$, with $p=\max_j m_j\ge 2$ and $n=\sum_{j=1}^b m_j$.
    
    If $H\in\mathbb{C}^{n\times n}$ has sole eigenvalue $E$, exactly the prescribed multiset of Jordan block sizes, and positive semidefinite loss $\Gamma(H)=i(H-H^*)$, call $H$ admissible. In the resolvent $(zI-H)^{-1}$, denote the coefficient of $(z-E)^{-p}$ by $C_{-p}(H)$. The spectral response strength is $\xi(H)=\|C_{-p}(H)\|_2$.
    
    Show that for every admissible $H$, writing $N=H-EI$, the resolvent exists exactly for $z\ne E$ and satisfies
    $$
    (zI-H)^{-1}=\sum_{k=0}^{p-1}\frac{N^k}{(z-E)^{k+1}} \qquad (z\ne E).
    $$
    In particular $C_{-p}(H)=N^{p-1}\ne 0$. Establish the sharp bounds
    $$
    \xi(H)\le\beta^{p-1},\qquad \operatorname{rank}_{\mathbb{C}}\Gamma(H)\ge b.
    $$
    
    For every prescribed $E$ and partition as above, show that a single admissible $H$ attains both equalities. Thus the maximum response is attained at the minimum feasible loss rank $b$, and rank-one loss is infeasible in this setting.

## Source or original work

    Jan Wiersig, “Rank-One Loss Maximizes the Spectral Response Strength of Passive Full-Order Exceptional Points,” arXiv:2610.31268v1 (22 October 2026). Page 6, §VIII (Conclusion), final paragraph beginning “An interesting open direction is the extension to fragmented EPs [43, 44]”.

## Definitions and assumptions

    The adjoint $H^*$ and the operator norm $\|\cdot\|_2$ use the standard Euclidean inner product on $\mathbb{C}^n$. The prescribed chains span $\mathbb{C}^n$, and blocks of size $1$ are allowed. Matrix rank is over $\mathbb{C}$.
