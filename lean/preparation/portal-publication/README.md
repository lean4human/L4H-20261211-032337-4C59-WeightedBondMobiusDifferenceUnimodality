# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Conjecture 4.15 on unimodality of the weighted bond Möbius difference

## Original statement

    Let $G$ be any finite graph with $n$ vertices and $k$ connected components, and set $d=n-k$. The original conjecture asserts that the palindromic polynomial
    $$
    D_G(t)=(-1)^{n-k}\mu_G(t)-h_{P_G}(t)
    $$
    is unimodal and has strictly positive coefficients at every index from $0$ through $d$. Thus, if $D_G(t)=\sum_{j=0}^d a_jt^j$, it asserts that there is an index $c$ with $0\le c\le d$ such that
    $$
    0<a_0\le \cdots \le a_c\ge \cdots \ge a_d>0.
    $$
    
    The printed strict-positivity assertion has a forest counterexample. For the one-vertex graph $K_1$, the weighted bond poset has a single element and $P_{K_1}$ is a point. Both polynomials are $1$, so $D_{K_1}(t)=0$ and $a_0=0$. The forest equality recorded on page 19 yields the same obstruction for every forest.

## Source or original work

    Rafael S. González D’León and Michelle L. Wachs, Weighted bond posets and a new chromatic symmetric function, arXiv 2608.08692 version 1, 2026, Conjecture 4.15 on page 28.

## Definitions and assumptions

    The weighted bond poset $W\Pi_G$ consists of partitions of the vertex set into blocks inducing connected subgraphs, with each block $B$ carrying an integer weight in $\{0,\ldots,|B|-1\}$. The order refines the underlying partitions. When an upper block is the union of $\ell$ lower blocks, its weight minus the sum of their weights must lie in $\{0,\ldots,\ell-1\}$. The bottom element $\hat 0$ consists of singleton blocks of weight zero. The maximal elements are the weighted partitions whose blocks are the connected components of $G$. With $w(\pi)$ the total weight and $\mu_{W\Pi_G}$ the incidence Möbius function, define
    $$
    \mu_G(t)=\sum_{\pi\in\operatorname{Max}(W\Pi_G)} \mu_{W\Pi_G}(\hat 0,\pi)t^{w(\pi)}.
    $$
    
    The graph associahedron $P_G$ is the Minkowski sum of the coordinate simplices on the nonempty vertex sets inducing connected subgraphs of $G$. It has dimension $d=n-k$. With $f_i$ the number of its faces of dimension $i$, the paper uses the simple-polytope convention
    $$
    h_{P_G}(t)=\sum_{i=0}^d f_i(t-1)^i.
    $$

## Source attribution

Authors: Rafael S. González D’León, Michelle L. Wachs

Location: Conjecture 4.15 on page 28 of arXiv 2608.08692 version 1 of Weighted bond posets and a new chromatic symmetric function

Registration kind: `written-result`

Rafael S. González D’León and Michelle L. Wachs posed Conjecture 4.15 on page 28. Their path graph equality on page 19 makes the difference identically zero for the one-vertex path, which refutes the strict positivity clause under the page 20 convention. The paper credits N. Avila, S. A. Carrillo and Rafael S. González D’León with the earlier coefficientwise nonnegativity and general forest equality. Michael P. Carr and Satyan L. Devadoss give the face description by tubings.

Previous manuscript commit: `4fdf767d90a003a466d113e42c567f56af921f4d`

## 中文题面

设 $G$ 是任意有限图，有 $n$ 个顶点和 $k$ 个连通分量，并令 $d=n-k$。原猜想断言回文多项式
$$
D_G(t)=(-1)^{n-k}\mu_G(t)-h_{P_G}(t)
$$
是单峰的，且从 $0$ 到 $d$ 的每个系数都严格为正。也就是说，若 $D_G(t)=\sum_{j=0}^d a_jt^j$，则存在 $0\le c\le d$ 使得
$$
0<a_0\le \cdots \le a_c\ge \cdots \ge a_d>0.
$$

按印刷文本的严格正性要求，森林给出反例。对单顶点图 $K_1$，加权键偏序集只有一个元素，$P_{K_1}$ 是一个点。两个多项式均为 $1$，所以 $D_{K_1}(t)=0$ 且 $a_0=0$。第 19 页所记载的森林等式表明，每个森林都有这一障碍。
