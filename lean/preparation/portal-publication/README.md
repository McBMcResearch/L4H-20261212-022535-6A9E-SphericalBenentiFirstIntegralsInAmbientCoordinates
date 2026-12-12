# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    First integrals of spherical BKM reductions in ambient coordinates

## Original statement

    Find formulas in ambient Cartesian position and momentum for all $N$ spherical Stäckel integrals $\widetilde I_0,\ldots,\widetilde I_{N-1}$. They are the coefficients of the polynomial $\mathcal I(t)=\sum_{j=0}^{N-1}\widetilde I_jt^{N-1-j}$ determined by
    $$
    \mathcal I(q_i)=\tfrac12 F(q_i)p_i^2+\widetilde U(q_i),\qquad 1\le i\le N.
    $$
    The formulas should hold for every allowed set of parameters and every point and momentum in the stated domain.
    
    For a polynomial $A$, let $\operatorname{rem}_{P_X}A$ denote its remainder on division by $P_X$. Form the matrix $M$ and column $b$ with
    $$
    M_{rs}=[t^r]\operatorname{rem}_{P_X}(Dt^s),\qquad
    b_r=[t^r]\operatorname{rem}_{P_X}B,\qquad 0\le r,s<N.
    $$
    Write $M[k\leftarrow b]$ for $M$ with column $k$ replaced by $b$. Prove that $\det M\ne 0$ and that an ambient formula is
    $$
    \begin{aligned}
    K_{X,Y}(t)
     &=\tfrac12\sum_{0\le\alpha<\beta\le N}
        (X_\alpha Y_\beta-X_\beta Y_\alpha)^2
        \prod_{\substack{0\le\gamma\le N\\\gamma\ne\alpha,\,\gamma\ne\beta}}(t-a_\gamma),\\
    \widetilde I_j
     &=[t^{N-1-j}]K_{X,Y}+\frac{\det M[N-1-j\leftarrow b]}{\det M},
     \qquad 0\le j<N.
    \end{aligned}
    $$
    The formula on the right uses only the ambient data and the fixed parameters. Its kinetic contribution to $\widetilde I_0$ is $\tfrac12\|Y\|^2$.

## Source or original work

    Alexey V. Bolsinov, Andrey Yu. Konyaev, Vladimir S. Matveev. Research problems on relations of Integrable Systems, Liouville Foliations, and Nijenhuis Geometry. arXiv:2611.39065v1 (2026). Section Five, subsection Two, pages thirty-seven and thirty-eight. The second sentence of Problem Thirty-Two, with the two preceding displayed equations and the coordinate identity that follows.

## Definitions and assumptions

    Let $N,n\ge 1$ be integers. In the $N$-gap Benenti reduction of an $n$-component BKM system, let $c,m\in\mathbb R[t]$, where $c$ is monic of degree $2N+n$ and $m\ne 0$ has degree at most $n$. For type IV use $\deg m<n$ and $[t^{2N+n-1}]c=0$. The original Stäckel system in equation (32) has kinetic factor $1$ and separated potential $c(t)/m(t)$.
    
    Choose real $a_0<\cdots<a_N$ and set $F(t)=-4\prod_{\alpha=0}^N(t-a_\alpha)$. Let $H(t)=\sum_{j=0}^{N-1} h_jt^{N-1-j}$ and $\widetilde H(t)=\sum_{j=0}^{N-1}\widetilde h_jt^{N-1-j}$ be the fixed level polynomials in equation (33), with real level parameters. Set $D=mF$ and $B=c-mH+D\widetilde H$. Equation (33) gives the new separated potential $\widetilde U(t)=B(t)/D(t)$ on its domain. The level parameters determine this potential. The integrals below are functions on the domain of the resulting spherical system.
    
    Let $X=(X_0,\ldots,X_N)\in S^N$ and let $Y\in\mathbb R^{N+1}$ satisfy $X\cdot Y=0$. Identify $Y$ with the cotangent momentum using the standard sphere metric. Work where the sphero-ellipsoidal coordinates satisfy $a_{i-1}<q_i<a_i$ and $m(q_i)\ne 0$ for all $1\le i\le N$. The paper's coordinate identity gives
    $$
    P_X(t)=\sum_{\alpha=0}^N X_\alpha^2\prod_{\substack{0\le\beta\le N\\\beta\ne\alpha}}(t-a_\beta)
          =\prod_{i=1}^N(t-q_i).
    $$
    On a coordinate chart with fixed signs of the $X_\alpha$, the canonical momentum is
    $$
    p_i=\sum_{\alpha=0}^N Y_\alpha\frac{\partial X_\alpha}{\partial q_i}
       =\frac12\sum_{\alpha=0}^N\frac{X_\alpha Y_\alpha}{q_i-a_\alpha}.
    $$
