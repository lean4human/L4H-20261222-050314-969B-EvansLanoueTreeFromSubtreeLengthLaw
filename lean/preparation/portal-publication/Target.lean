import Mathlib

open Classical

/-- The leaves of a graph on `Fin m`: the vertices with exactly one neighbour. -/
noncomputable def leafSet {m : ℕ} (G : SimpleGraph (Fin m)) : Finset (Fin m) :=
  Finset.univ.filter fun v => (G.neighborSet v).ncard = 1

/-- The span length of a vertex set `A`: the total length of the edges `e` of `G` such that
`A` meets both components of `G` with `e` deleted, that is, the length of the smallest
subtree containing `A`. It is zero when `A` has at most one vertex. -/
noncomputable def spanLength {m : ℕ} (G : SimpleGraph (Fin m)) (len : Sym2 (Fin m) → ℝ)
    (A : Finset (Fin m)) : ℝ :=
  ∑ e ∈ Finset.univ.filter (fun e : Sym2 (Fin m) =>
      e ∈ G.edgeSet ∧ ∃ a ∈ A, ∃ b ∈ A, ¬ (G.deleteEdges {e}).Reachable a b), len e

/-- `W k` for a listing `f` of the leaves: the span length of the first `k` listed leaves. -/
noncomputable def spanAfter {m n : ℕ} (G : SimpleGraph (Fin m)) (len : Sym2 (Fin m) → ℝ)
    (f : Fin n → Fin m) (k : ℕ) : ℝ :=
  spanLength G len ((Finset.univ.filter fun i : Fin n => i.val < k).image f)

/-- The record `(W 2, ..., W n)` of a listing `f` of the `n` leaves, as a list of length `n - 1`. -/
noncomputable def lengthRecord {m n : ℕ} (G : SimpleGraph (Fin m)) (len : Sym2 (Fin m) → ℝ)
    (f : Fin n → Fin m) : List ℝ :=
  List.ofFn fun j : Fin (n - 1) => spanAfter G len f (j.val + 2)

/-- The listings of the leaves in some order: the injective maps from `Fin n` to the leaves,
where `n` is the number of leaves. -/
noncomputable def leafListings {m : ℕ} (G : SimpleGraph (Fin m)) :
    Finset (Fin (leafSet G).card → Fin m) :=
  Finset.univ.filter fun f => Function.Injective f ∧ ∀ i, f i ∈ leafSet G

/-- The length law: the probability that a uniformly random listing of the leaves produces
the record `x`. This is the joint distribution of `(W 2, ..., W n)`. -/
noncomputable def lengthLaw {m : ℕ} (G : SimpleGraph (Fin m)) (len : Sym2 (Fin m) → ℝ)
    (x : List ℝ) : ℝ :=
  (((leafListings G).filter fun f => lengthRecord G len f = x).card : ℝ) /
    ((leafListings G).card : ℝ)

/-- A reduced tree with positive edge lengths and at least two leaves: a tree with no vertex
of degree two, every edge of positive length. -/
def IsReducedWeightedTree {m : ℕ} (G : SimpleGraph (Fin m)) (len : Sym2 (Fin m) → ℝ) : Prop :=
  G.IsTree ∧ (∀ v, (G.neighborSet v).ncard ≠ 2) ∧ (∀ e ∈ G.edgeSet, 0 < len e) ∧
    2 ≤ (leafSet G).card

/-- An isomorphism of weighted trees: a bijection of the vertices that preserves adjacency in
both directions and the length of every edge. -/
def WeightedTreeIso {m m' : ℕ} (G : SimpleGraph (Fin m)) (len : Sym2 (Fin m) → ℝ)
    (G' : SimpleGraph (Fin m')) (len' : Sym2 (Fin m') → ℝ) : Prop :=
  ∃ φ : Fin m ≃ Fin m', (∀ u v, G'.Adj (φ u) (φ v) ↔ G.Adj u v) ∧
    ∀ u v, G.Adj u v → len' s(φ u, φ v) = len s(u, v)

/-- Question 1.2 of the selected edition (Question 1.1 of Evans and Lanoue): the length law
determines every reduced tree with positive edge lengths up to isomorphism. -/
def wishpool_target_prop : Prop :=
  ∀ (m m' : ℕ) (G : SimpleGraph (Fin m)) (G' : SimpleGraph (Fin m'))
    (len : Sym2 (Fin m) → ℝ) (len' : Sym2 (Fin m') → ℝ),
    IsReducedWeightedTree G len → IsReducedWeightedTree G' len' →
      lengthLaw G len = lengthLaw G' len' → WeightedTreeIso G len G' len'
