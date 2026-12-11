# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    An explicit common eigenbasis for Lee’s Onsager psi family

## Original statement

    Find an explicit basis of $V$ consisting of common eigenvectors of all the operators $\psi_{k+1}$ for $k\in\mathbb N$.
    
    The Lean target specifies one construction in an arbitrary coordinate basis $e_0,\ldots,e_{n-1}$, where $n=\dim_F V$. Write $T_k$ for the action of $\psi_{k+1}$ in these coordinates and put $m=2n^2$. Compute $T_0,\ldots,T_{m-1}$ by the defining recursion. For $0\leq k<m$, let $S_k$ be the set of distinct roots of the characteristic polynomial of $T_k$ in $F$. For every tuple $\boldsymbol{a}=(a_0,\ldots,a_{m-1})$ with $a_k\in S_k$, form
    $$
    q_{k,a_k}(X)=\prod_{b\in S_k\setminus\{a_k\}}(X-b),
    \qquad
    P_{\boldsymbol{a}}=\prod_{k=0}^{m-1}\frac{q_{k,a_k}(T_k)}{q_{k,a_k}(a_k)}.
    $$
    The matrix product is taken in increasing order of $k$, and an empty product is the identity. For each tuple retain $P_{\boldsymbol{a}}e_j$ exactly when it lies outside the span of the earlier columns $P_{\boldsymbol{a}}e_i$ with $0\leq i<j$. Prove that the retained columns, indexed by tuple and column, are linearly independent, span $V$, and that every retained column is an eigenvector of $T_k$ for every $k\geq 0$.

## Source or original work

    Jae-Ho Lee, Some attractive bases for the Onsager Lie algebra, arXiv version one, November 2026. Section Eleven, Problem Eleven Point Two, third part, page twenty-five.

## Definitions and assumptions

    Let $F$ be an algebraically closed field of characteristic zero and let $V$ be an arbitrary nonzero finite-dimensional irreducible module over the Onsager Lie algebra $\mathcal O$ over $F$. The algebra has generators $A,B$ with the Dolan–Grady relations
    $$
    [A,[A,[A,B]]]=4[A,B],\qquad [B,[B,[B,A]]]=4[B,A].
    $$
    Use the commutator bracket when these generators act on $V$. Set $A_0=A$ and $B_0=B$. For every $k\in\mathbb N=\{0,1,2,\ldots\}$, the family in the question is defined by
    $$
    \begin{aligned}
    \psi_{k+1} &= \tfrac12 A_k+\tfrac12 B_k-\tfrac14[A_k,B],\\
    A_{k+1} &= \tfrac12[\psi_{k+1},A]-\psi_{k+1},\\
    B_{k+1} &= \tfrac12[B,\psi_{k+1}]-\psi_{k+1}.
    \end{aligned}
    $$
    Assume that for every $k\in\mathbb N$ the eigenspaces over $F$ of the action of $\psi_{k+1}$ span $V$.
