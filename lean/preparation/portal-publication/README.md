# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Evans and Lanoue's question on recovering a weighted tree from the law of its random subtree lengths

## Original statement

    Let $T$ and $T'$ be finite reduced trees, that is trees with no vertex of degree two, with positive edge lengths and at least two leaves. If $L_T=L_{T'}$, are $T$ and $T'$ isomorphic by a bijection of the vertices that preserves edge lengths?

## Source or original work

    Fangyuan Lin, What random subtree lengths reveal about trees, arXiv version 1, Section 1.1, Question 1.2; Steven N. Evans and Daniel Lanoue, Question 1.1.

## Definitions and assumptions

    $L_T$ is the joint distribution of $(W_2,\dots,W_n)$, where $W_k$ is the total length of the smallest subtree containing the first $k$ leaves of a uniformly random order of the $n$ leaves of $T$. The Lean target asserts the affirmative answer.
