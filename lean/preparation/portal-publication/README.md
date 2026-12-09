# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Agyingi–Gaba Problem 8.2 on exact transfinite Kleene stabilization stages

## Original statement

    Determine which countable ordinals $\alpha$ occur as the first fixed stage of transfinite Kleene iteration from the least element of a bounded $q$-hyperconvex $T_0$-quasi-metric space $(X,d)$ under a nonexpansive self-map $T:X\to X$. In particular, prove the proposed complete classification that every countable ordinal, including zero, occurs.

## Source or original work

    Collins Amburo Agyingi and Yaé Ulrich Gaba, Smyth completeness and nonexpansive iteration in q-hyperconvex T₀-quasi-metric spaces, arXiv:2611.32417v2 (30 November 2026). §8, Problem 8.2, printed p. 18. Example 6.4, pp. 13–14. Definitions in §2, pp. 2–4, and Corollary 3.5.

## Definitions and assumptions

    The distance $d:X\times X\to[0,\infty)$ has zero diagonal, satisfies the triangle inequality, and $d(x,y)=d(y,x)=0$ implies $x=y$. Boundedness means that one finite real bound applies to all ordered pairs. The space is $q$-hyperconvex if for every family of centers $c_i$ and nonnegative finite real radii $r_i,s_i$ satisfying $d(c_i,c_j)\le r_i+s_j$ for every ordered pair, a point $z$ exists with $d(c_i,z)\le r_i$ and $d(z,c_i)\le s_i$ for every $i$. The specialization order $x\le_d y\iff d(x,y)=0$ is a complete lattice by Corollary 3.5. Nonexpansiveness means $d(Tx,Ty)\le d(x,y)$ for all ordered pairs. Define $x_0=\bot$, $x_{\beta+1}=T(x_\beta)$ and $x_\lambda=\sup_{\beta<\lambda}x_\beta$ at every nonzero limit ordinal. The first fixed stage is exactly $\alpha$ if $T(x_\alpha)=x_\alpha$ and $T(x_\beta)\ne x_\beta$ for every $\beta<\alpha$. The ordinal is countable when its set of predecessors is countable.
