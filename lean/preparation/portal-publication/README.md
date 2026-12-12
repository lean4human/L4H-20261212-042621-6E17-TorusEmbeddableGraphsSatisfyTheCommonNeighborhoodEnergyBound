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

## Source attribution

Authors: Rajat Kanti Nath, Walaa Nabil Taha Fasfous, Kinkar Chandra Das, Yilun Shang

Location: Section Four, Conjecture One, printed page eleven, for graphs embeddable in the torus.

Nath, Fasfous, Das, and Shang posed the conjecture and gave the complete-graph benchmark. Their Theorems Fifteen and Sixteen establish the planar and genus-one cases for commuting graphs of finite nonabelian groups.
Nath、Fasfous、Das 和 Shang 提出猜想并给出完全图的比较基准。他们在定理十五和定理十六中证明了有限非阿贝尔群的交换图为平面图或恰好属一时的情形。

Previous manuscript commit: `2923e934a8b39fabb29697fa6d021a6c9fb1e929`

## 中文题面

设 $G=(V,E)$ 是有限简单无向图，顶点数为 $n=|V|$。它的共同邻域矩阵 $C(G)$ 是实对称矩阵，满足
$$
C(G)_{uv}=
\begin{cases}
0, & u=v,\\
|N_G(u)\cap N_G(v)|, & u\ne v,
\end{cases}
$$
其中 $N_G(u)$ 是 $u$ 的邻点集。按重数计入特征值，定义共同邻域能量 $E_{\mathrm{CN}}(G)=\sum_{i=1}^{n}|\lambda_i(C(G))|$。猜想断言，每个可嵌入环面的此类图 $G$ 都满足
$$
E_{\mathrm{CN}}(G)\le E_{\mathrm{CN}}(K_n),
$$
其中 $K_n$ 是有 $n$ 个顶点的完全图。 当 $n\ge 1$ 时，完全图的能量为 $E_{\mathrm{CN}}(K_n)=2(n-1)(n-2)$。 当 $n=0$ 时，两边的能量均为零。

## 中文假设

环面为 $S^1\times S^1$。嵌入将不同顶点放在不同点上，并以连接相应端点的简单连续弧表示各边。边弧的内部避开所有顶点，且两两不交。记 $\gamma(G)$ 为图 $G$ 能够嵌入的可定向曲面的最小属，则可嵌入环面等价于 $\gamma(G)\le 1$，其中包括 $\gamma(G)=0$ 的平面图。原文以 “toroidal” 专指 $\gamma(G)=1$，因此猜想一所列的两类图合起来正是可嵌入环面的图。
