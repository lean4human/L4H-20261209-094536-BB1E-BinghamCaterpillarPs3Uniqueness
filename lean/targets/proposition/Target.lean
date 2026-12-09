import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Basic.Complex.Basic
import Mathlib.Combinatorics.SimpleGraph.Coloring.Vertex
import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Sigma
import Mathlib.Data.PNat.Basic

open scoped BigOperators

/-- A finite sequence of positive parts indexed by the spine. -/
abbrev BinghamUniqueness.Parts (l : ℕ) := Fin l → ℕ+

/-- Slot zero is the spine vertex. Each other slot is an attached leaf. -/
abbrev BinghamUniqueness.Vertex {l : ℕ} (a : BinghamUniqueness.Parts l) :=
  (i : Fin l) × Fin (a i).val

def BinghamUniqueness.edgeRel {l : ℕ} (a : BinghamUniqueness.Parts l)
    (u v : BinghamUniqueness.Vertex a) : Prop :=
  (u.1 = v.1 ∧ u.2.val = 0 ∧ v.2.val ≠ 0) ∨
  (u.2.val = 0 ∧ v.2.val = 0 ∧ u.1.val + 1 = v.1.val)

/-- The undirected graph in Definition 2.1. -/
def BinghamUniqueness.caterpillar {l : ℕ} (a : BinghamUniqueness.Parts l) :
    SimpleGraph (BinghamUniqueness.Vertex a) :=
  SimpleGraph.fromRel (BinghamUniqueness.edgeRel a)

/-- The singleton (1), or a nonempty composition with both endpoints at least two. -/
def BinghamUniqueness.admissible {l : ℕ} (a : BinghamUniqueness.Parts l) : Prop :=
  (l = 1 ∧ ∀ i, a i = 1) ∨
    (1 ≤ l ∧ ∀ i : Fin l, i.val = 0 ∨ i.val + 1 = l → 2 ≤ (a i).val)

/-- The ordinary principal specialization from equation (2.1). -/
noncomputable def BinghamUniqueness.ordinary {V : Type*} [Fintype V]
    (G : SimpleGraph V) (k : ℕ) : Polynomial ℂ :=
  ∑ c : G.Coloring (Fin k), Polynomial.X ^ (∑ v : V, (c v).val)

def BinghamUniqueness.alpha (j : ℕ+) : BinghamUniqueness.Parts 5 :=
  fun i => if i.val = 0 then 5 else if i.val = 1 then j else
    if i.val = 2 then j else if i.val = 3 then 4 else 3

def BinghamUniqueness.beta (j : ℕ+) : BinghamUniqueness.Parts 5 :=
  fun i => if i.val = 0 then 4 else if i.val = 1 then j else
    if i.val = 2 then j else if i.val = 3 then 5 else 3

def BinghamUniqueness.baseA : BinghamUniqueness.Parts 3 := ![5, 4, 3]
def BinghamUniqueness.baseB : BinghamUniqueness.Parts 3 := ![4, 5, 3]

/-- Isomorphism of the two caterpillar pairs, allowing the members to be exchanged. -/
def BinghamUniqueness.pairIso {la lb lc ld : ℕ}
    (a : BinghamUniqueness.Parts la) (b : BinghamUniqueness.Parts lb)
    (c : BinghamUniqueness.Parts lc) (d : BinghamUniqueness.Parts ld) : Prop :=
  (Nonempty (BinghamUniqueness.caterpillar a ≃g BinghamUniqueness.caterpillar c) ∧
    Nonempty (BinghamUniqueness.caterpillar b ≃g BinghamUniqueness.caterpillar d)) ∨
  (Nonempty (BinghamUniqueness.caterpillar a ≃g BinghamUniqueness.caterpillar d) ∧
    Nonempty (BinghamUniqueness.caterpillar b ≃g BinghamUniqueness.caterpillar c))

def BinghamUniqueness.listed {la lb : ℕ}
    (a : BinghamUniqueness.Parts la) (b : BinghamUniqueness.Parts lb) : Prop :=
  BinghamUniqueness.pairIso a b BinghamUniqueness.baseA BinghamUniqueness.baseB ∨
    ∃ j : ℕ+, BinghamUniqueness.pairIso a b (BinghamUniqueness.alpha j) (BinghamUniqueness.beta j)

open BinghamUniqueness

/-- Bingham et al., Remark 3.11, second question, over every positive total size. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ la lb : ℕ, ∀ a : Parts la, ∀ b : Parts lb,
    admissible a → admissible b →
    (∑ i, (a i).val) = n → (∑ i, (b i).val) = n →
    ordinary (caterpillar a) 2 ≠ ordinary (caterpillar b) 2 →
    ordinary (caterpillar a) 3 = ordinary (caterpillar b) 3 → listed a b
