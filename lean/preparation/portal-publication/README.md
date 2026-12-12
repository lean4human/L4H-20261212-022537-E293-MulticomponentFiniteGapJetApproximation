# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Finite-gap jet approximation for multicomponent BKM systems with a linear parameter polynomial

## Original statement

    Does the jet-approximation result of Quaschner and Steneker for one-component BKM systems with a degree-one parameter polynomial extend to multicomponent systems?
    
    For every number of components $n\ge 2$, every parameter polynomial $m(\mu)=a\mu+b$ with $a\ne 0$, every flow parameter $\lambda\in\mathbb{K}\cup\{\infty\}$, and every order $k\ge 0$, consider the initial spatial jets
    $$j=\bigl(\partial_x^\ell u^i(0,0)\bigr)_{0\le \ell\le k,\ 1\le i\le n}\in\mathbb{K}^{(k+1)n}.$$
    For $\mathbb{K}=\mathbb{R}$, is there a nonempty Euclidean-open set of such jets each realized by a finite-gap solution of the chosen BKM flow? For $\mathbb{K}=\mathbb{C}$, is there a Zariski-open dense set with that property? The open set may depend on the system, the flow parameter and the order. The number of gaps and the reduction data may depend on the prescribed jet.

## Source or original work

    Alexey V. Bolsinov, Andrey Yu. Konyaev, and Vladimir S. Matveev. Research problems on relations of Integrable Systems, Liouville Foliations, and Nijenhuis Geometry. arXiv version one, November 2026. Section Six, page forty-six, Problem Forty-Two, the question about extending the degree-one result to multicomponent systems.

## Definitions and assumptions

    Use the single-block BKM family of the paper, in first companion coordinates. Write $\sigma(\mu,u)=\mu^n-u^1\mu^{n-1}-\cdots-u^n$. At a finite flow parameter require $\sigma(\lambda,u)\ne 0$ on the local profile. For real data with $m(\lambda)=0$, also require $\sigma(\lambda,u)>0$ as dictated by the constraint in the flow equation.
    
    Here a finite-gap solution is a local solution from Theorem Two dot Two and its reconstruction algorithm. Choose $N\ge 1$ and a monic $c(\mu)$ of degree $2N+n$. The construction at infinity uses $N\ge 2$. For finite $\lambda$, require $c(\lambda)>0$ in the real case and $c(\lambda)\ne 0$ in the complex case. In the reduction let $W(\mu)=\mu^N+w_1\mu^{N-1}+\cdots+w_N$ and let $M$ be its first companion matrix. Use the phase domain where $m(M)$ is invertible. The coefficients $U_i$ are specified by $c(M)m(M)^{-1}=\sum_{i=0}^{N-1}U_i M^{N-1-i}$. The spatial phase curve solves Hamilton's equations for $H=\tfrac12 g^{-1}(p,p)+U_0$ with the companion-coordinate metric of the paper, starting at a point with $F_\mu=0$ for every $\mu$. The integral here is $F_\mu=\tfrac12 g^{-1}(M_\mu^\ast p,p)-\sum_{i=0}^{N-1}U_i\mu^{N-1-i}$, with $M_\mu=-\operatorname{adj}(\mu I-M)$ and $M_\mu^\ast$ its transpose. Reconstruct the profile through
    $$\sigma(\mu,u)W(\mu)^2-m(\mu)Q(\mu)=c(\mu),\qquad \deg Q\le 2N-1.$$
    The spatial profile is taken at time zero. The theorem extends the spatial Hamiltonian curve to the local solution using the commuting time flow. A nonempty Euclidean ball and the nonvanishing locus of a nonzero polynomial in the complex jet coordinates express the two open-set requirements in the Lean target.
