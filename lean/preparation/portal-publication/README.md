# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Nath and coauthors’ CN-energy conjecture for graphs embeddable in the torus

## Original statement

    Let $G=(V,E)$ be a finite simple undirected graph with $n=|V|$ vertices. Its common-neighborhood matrix $C(G)$ is real symmetric, with
    $$
    C(G)_{uv}=
    \begin{cases}
    0, & u=v,\\
    |N_G(u)\cap N_G(v)|, & u\ne v,
    \end{cases}
    $$
    where $N_G(u)$ is the set of neighbors of $u$. Define the CN energy by $E_{\mathrm{CN}}(G)=\sum_{i=1}^{n}|\lambda_i(C(G))|$, counting eigenvalues with multiplicity. The conjecture is that every such $G$ embeddable in the torus satisfies
    $$
    E_{\mathrm{CN}}(G)\le E_{\mathrm{CN}}(K_n),
    $$
    where $K_n$ is the complete graph on $n$ vertices. For $n\ge 1$, the complete-graph energy is $E_{\mathrm{CN}}(K_n)=2(n-1)(n-2)$. For $n=0$, both energies are zero.

## Source or original work

    Rajat Kanti Nath, Walaa Nabil Taha Fasfous, Kinkar Chandra Das, and Yilun Shang. Common Neighborhood Energy of Commuting Graphs of Finite Groups. Symmetry 13, issue 9, article 1651, 2021. Section Four, Conjecture One, printed page eleven, for graphs embeddable in the torus.

## Definitions and assumptions

    The torus is $S^1\times S^1$. An embedding places vertices at distinct points and draws edges as simple continuous arcs joining their endpoints. The interiors of the arcs avoid all vertex points and are pairwise disjoint. With $\gamma(G)$ denoting the minimum orientable genus of a surface in which $G$ embeds, torus embeddability means $\gamma(G)\le 1$. This includes planar graphs with $\gamma(G)=0$. The paper uses “toroidal” for $\gamma(G)=1$, so the two classes in its disjunction together are exactly the graphs embeddable in the torus.
