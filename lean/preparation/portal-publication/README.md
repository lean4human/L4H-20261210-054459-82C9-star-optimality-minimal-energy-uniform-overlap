# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sarkis–Prośniak–Nigro–Tkatchenko conjecture on star optimality for minimal-energy uniform overlap

## Original statement

    Let $\lambda_{\min}=\min_{1\le k\le N}\varepsilon_k$. The minimal-energy uniform overlap of $G$ is
    $$
    w_{\min}(G)=\sum_{k:\,\varepsilon_k=\lambda_{\min}}(\mathbf{1}^{\mathsf T}u_k)^2
    =\mathbf{1}^{\mathsf T}P_{\min}\mathbf{1},
    $$
    where $P_{\min}$ is the orthogonal projector onto the entire $\lambda_{\min}$-eigenspace. Let $S_N=K_{1,N-1}$ be the star on $N$ vertices.
    
    Does every such $G$ satisfy
    $$
    w_{\min}(G)\le w_{\min}(S_N)=\frac{N}{2}-\sqrt{N-1}\,?
    $$

## Source or original work

    Sarkis, Prośniak, Nigro and Tkatchenko pose this conjecture in Star Topology Optimizes the Charging Power of Quantum Batteries, arXiv:2603.10853v1, §III.C, Conjecture 1, equation (24), p. 5. The minimal-energy overlap and the star value are given on p. 4, around equation (23).

## Definitions and assumptions

    Let $G$ be a finite simple undirected unweighted graph on $N$ vertices with at least one edge. Let $A$ be its adjacency matrix, $\mathbf{1}\in\mathbb R^N$ the all-ones vector, and $(u_k)_{k=1}^N$ an orthonormal eigenbasis of $A$ with corresponding eigenvalues $(\varepsilon_k)_{k=1}^N$.
