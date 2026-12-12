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
