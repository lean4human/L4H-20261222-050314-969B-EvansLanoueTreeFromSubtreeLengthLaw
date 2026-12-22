# Evans and Lanoue's question on recovering a weighted tree from the law of its random subtree lengths

## Original statement

Let $T$ and $T'$ be finite reduced trees, that is trees with no vertex of degree two, with positive edge lengths and at least two leaves. If $L_T=L_{T'}$, are $T$ and $T'$ isomorphic by a bijection of the vertices that preserves edge lengths?

## Source or original work

Fangyuan Lin, What random subtree lengths reveal about trees, arXiv version 1, Section 1.1, Question 1.2; Steven N. Evans and Daniel Lanoue, Question 1.1.

## Definitions and assumptions

$L_T$ is the joint distribution of $(W_2,\dots,W_n)$, where $W_k$ is the total length of the smallest subtree containing the first $k$ leaves of a uniformly random order of the $n$ leaves of $T$. The Lean target asserts the affirmative answer.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Section 1 opening and Section 1.1, the problem setting and Question 1.2

https://arxiv.org/pdf/2612.02091v1

Paper 6b29e964c2d5ca259e1da989 / 6 / s1-1

SHA-256: 03e4d8690a055c46b01784e97ad68a369a3f4f210f72d162da3ef2418eaf8396

Page 3, Section 1.1, Question 1.2

Question 1.2 ([7, Question 1.1]). Does L_T determine every reduced tree with positive edge lengths up to isomorphism?
