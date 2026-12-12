# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Which finite graphs force an abelian Cayley degree more than two above their maximum degree?

## Original statement

    Which finite simple graphs $F$ are nontrivially degree-forcing at some level $d>\Delta(F)+2$?
    
    Prove the following classification. Put $d_0=\Delta(F)+3$ and use the coordinate basis $(e_i)$ of $\mathbb Z^{d_0}$. Fix one root in each connected component of $F$ and a walk from that root to each of its vertices. A pattern consists of an involution $\iota$ on all $d_0$ generator slots and a slot coloring $c$ of the oriented edges such that $c(v,u)=\iota(c(u,v))$. For each vertex $v$, let $x_v$ be the sum of the basis vectors of the colored steps on its rooted walk. Form the relation lattice
    $$R=\left\langle e_i+e_{\iota(i)},\ x_v-x_u-e_{c(u,v)} : i\text{ a slot},\ (u,v)\text{ an oriented edge}\right\rangle_{\mathbb Z}.$$
    
    A pattern passes if the images of all slots in $\mathbb Z^{d_0}/R$ are nonzero and pairwise distinct, the images of the $x_v$ are distinct within each connected component, and for every distinct nonadjacent pair $u,v$ in the same component the image of $x_v-x_u$ avoids every slot image. Show that $F$ is nontrivially degree-forcing at some level $d>\Delta(F)+2$ if and only if $\operatorname{rank}_{\mathbb Z}R=d_0$ for every passing pattern at degree $d_0$.

## Source or original work

    Rigobert Fokam Souop and Laurent Bitjoka, Degree deficiency, rigidity and a spectral obstruction for induced embeddings into abelian Cayley graphs, arXiv:2611.38617v1, 28 November 2026. DOI 10.48550/arXiv.2611.38617. Section Eight, Problem Three, first question. Section Two gives the conventions and the definition of induced embedding.

## Definitions and assumptions

    A graph $F$ is finite and simple. Its maximum degree is $\Delta(F)$, with value zero for the empty graph. A host of exact degree $d$ is a Cayley graph on a finite additive abelian group $A$ with connection set $S=-S\subseteq A\setminus\{0\}$ and $|S|=d$. Its edges join distinct vertices whose difference lies in $S$.
    
    The graph $F$ is nontrivially degree-forcing at level $d$ if $\Delta(F)\le d$ and some threshold $N$ excludes every finite connected graph $G$ with $|V(G)|\ge N$ that both contains an induced copy of $F$ and embeds as an induced subgraph of a host of exact degree $d$. The threshold may be taken at least two.

## Source attribution

Authors: Rigobert Fokam Souop, Laurent Bitjoka

Location: Section Eight, Problem Three, first question. 第八节问题三的第一问。

Rigobert Fokam Souop and Laurent Bitjoka posed the classification question and proved degree-specific results for the subdivided complete graph in Section Four. Trureturing proved the full relation-lattice classification in Lean. 原作者提出分类问题并在第四节证明一个细分完全图在若干度数上的结论。Trureturing 在 Lean 中证明了完整的关系格分类。

Previous manuscript commit: `9c7a61b432c430d1d82bd0e17ad1fe14c8bc16eb`

## 中文题面

哪些有限简单图 $F$ 在某个满足 $d>\Delta(F)+2$ 的级别具有非平凡度强制性？

证明下列分类判据。令 $d_0=\Delta(F)+3$，取 $\mathbb Z^{d_0}$ 的坐标基 $(e_i)$。在 $F$ 的每个连通分量中固定一个根，并为分量内的每个顶点固定一条从该根到该顶点的游走。一个模式包含全部 $d_0$ 个生成元槽位上的一个对合 $\iota$，以及满足 $c(v,u)=\iota(c(u,v))$ 的有向边槽位标号 $c$。对每个顶点 $v$，沿其根游走累加各步标号对应的基向量，得到 $x_v$。定义关系格
$$R=\left\langle e_i+e_{\iota(i)},\ x_v-x_u-e_{c(u,v)} : i\text{ 为槽位},\ (u,v)\text{ 为有向边}\right\rangle_{\mathbb Z}.$$

若所有槽位在 $\mathbb Z^{d_0}/R$ 中的像均非零且两两不同，每个连通分量内的 $x_v$ 的像两两不同，且同一分量内任意不同且不相邻的顶点 $u,v$ 都满足 $x_v-x_u$ 的像异于每个槽位的像，就称该模式通过检验。证明 $F$ 在某个满足 $d>\Delta(F)+2$ 的级别具有非平凡度强制性，当且仅当度数 $d_0$ 上每个通过检验的模式都满足 $\operatorname{rank}_{\mathbb Z}R=d_0$。
