# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does the zero potential minimize the weighted fundamental spectral gap?

## Original statement

    Fix a positive concave weight $w$ on $[0,\pi]$. Let $\lambda_1(V,w)<\lambda_2(V,w)$ be the first two eigenvalues of the weighted Dirichlet problem
    
    $$-u''(x)+V(x)u(x)=\lambda w(x)u(x),\qquad u(0)=u(\pi)=0.$$
    
    Write $\Gamma[V,w]=\lambda_2(V,w)-\lambda_1(V,w)$. Does the zero potential minimize the fundamental spectral gap over the convex potential class in Definition 3.1? In the displayed form of Open Problem 3.3, is
    
    $$\Gamma[V,w]\geq\Gamma[0,w]$$
    
    for every admissible convex potential $V$?

## Source or original work

    Mohammed Ahrami, On the Fundamental Spectral Gap of Weighted Schrödinger Operators, arXiv:2605.24560v1 (2026). Section 3.2, Open Problem 3.3, p. 10.

## Definitions and assumptions

    Use the bounded measurable classes in Section 2 and Definitions 3.1–3.2. On $I=[0,\pi]$, the potential $V$ is convex and satisfies $0\leq V\leq M$ for some $1<M\leq\infty$. The weight $w$ is concave and satisfies $0<N_{<}\leq w\leq N_{>}<\infty$.
    
    For the min–max formulation use $C^1$ trial functions on $I$ that vanish at both endpoints and are extended by zero off $I$. For each $n\geq 1$, the $n$th eigenvalue is the greatest lower bound of the real numbers $r$ for which some $n$-dimensional real trial subspace satisfies
    
    $$\int_0^\pi\bigl(|u'(x)|^2+V(x)|u(x)|^2\bigr)\,dx\leq r\int_0^\pi w(x)|u(x)|^2\,dx$$
    
    for every $u$ in that subspace. The formal target asserts the existence of both positive, strictly increasing, unbounded min–max spectra, for $V$ and for the zero potential at the same $w$, and compares their gaps.
