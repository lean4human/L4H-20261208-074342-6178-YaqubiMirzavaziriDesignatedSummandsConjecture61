import Mathlib.Combinatorics.Enumerative.Partition.GenFun
import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.SetTheory.Cardinal.Finite

/- The marked partition and tuple definitions follow TrureTuring (Apache-2.0),
   D5/S3/Combinatorics/Partitions/DesignatedSummands.lean at
   0df1cb3a6635a0965c8f659a18e9ed68d84e67a8. -/

/-- Choose one actual occurrence of each distinct part size. -/
def YaqubiMirzavaziri61.MarkedPartition (m : ℕ) :=
  Σ p : m.Partition, (i : p.parts.toFinset) → Fin (p.parts.count i.1)

/-- Ordered marked partitions with total size `m`. Empty components are allowed. -/
def YaqubiMirzavaziri61.MarkedTuple (k m : ℕ) :=
  Σ sizes : (Finset.range k).finsuppAntidiag m,
    (i : Finset.range k) → YaqubiMirzavaziri61.MarkedPartition (sizes.1 i.1)

/-- The count `A_k(m)` in Definition 2.1. -/
noncomputable def YaqubiMirzavaziri61.A (k m : ℕ) : ℕ :=
  Nat.card (YaqubiMirzavaziri61.MarkedTuple k m)

/-- Yaqubi–Mirzavaziri, arXiv:2611.05623v1, Conjecture 6.1. -/
def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 0 < k → ∀ e : ℕ,
    (∀ n : ℕ, 2 ^ e ∣ YaqubiMirzavaziri61.A k (4 * n + 3)) ↔
      e ≤ (if k % 16 = 2 then 3 else padicValNat 2 (YaqubiMirzavaziri61.A k 3))
