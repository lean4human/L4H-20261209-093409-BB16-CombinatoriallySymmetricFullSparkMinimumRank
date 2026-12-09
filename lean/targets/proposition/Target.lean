import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Data.Finset.Max
import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Order.Bounds.Defs

open scoped BigOperators


variable {V : Type} [Fintype V] [DecidableEq V]
variable (G : SimpleGraph V) [DecidableRel G.Adj]

/-- The off-diagonal nonzero entries are exactly the edges of `G`. -/
def DeaettFullSpark.HasGraphPattern (A : Matrix V V ℝ) : Prop :=
  ∀ i j, i ≠ j → (A i j ≠ 0 ↔ G.Adj i j)

/-- Every subset of columns of size equal to the rank is linearly independent. -/
def DeaettFullSpark.IsFullSpark (A : Matrix V V ℝ) : Prop :=
  ∀ C : Finset V, C.card = A.rank → LinearIndependent ℝ (fun j : C => A.col j)

def DeaettFullSpark.feasibleRanks : Set ℕ :=
  {r | ∃ A : Matrix V V ℝ,
    DeaettFullSpark.HasGraphPattern G A ∧ DeaettFullSpark.IsFullSpark A ∧ A.rank = r}

def DeaettFullSpark.closedNeighborhood (v : V) : Finset V :=
  insert v (G.neighborFinset v)

def DeaettFullSpark.closedNeighborhoodOfSet (B : Finset V) : Finset V :=
  B.biUnion (DeaettFullSpark.closedNeighborhood G)

def DeaettFullSpark.BlockInequalities (k : ℕ) : Prop :=
  ∀ blocks : Finset (Finset V),
    (↑blocks : Set (Finset V)).PairwiseDisjoint id →
    (∀ B ∈ blocks, B.Nonempty) → 2 ≤ blocks.card →
    k * (blocks.card - 1) ≤
      ∑ B ∈ blocks, ((DeaettFullSpark.closedNeighborhoodOfSet G B).card - B.card)

noncomputable def DeaettFullSpark.admissibleNullities : Finset ℕ := by
  classical
  exact (Finset.range (Fintype.card V + 1)).filter fun k =>
    (∀ v, k ≤ G.degree v) ∧ DeaettFullSpark.BlockInequalities G k

noncomputable def DeaettFullSpark.maximumAdmissibleNullity : ℕ :=
  (DeaettFullSpark.admissibleNullities G).sup id

noncomputable def DeaettFullSpark.minimumRankFormula : ℕ := by
  classical
  exact if G = ⊥ then 0 else Fintype.card V - DeaettFullSpark.maximumAdmissibleNullity G


/-- Deaett–Furst–Hutchens–Mitchell, arXiv:2611.01102v1, §6, p. 21.
The proposed formula gives an attained minimum for real full-spark graph matrices. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj],
    IsLeast (DeaettFullSpark.feasibleRanks G) (DeaettFullSpark.minimumRankFormula G)
