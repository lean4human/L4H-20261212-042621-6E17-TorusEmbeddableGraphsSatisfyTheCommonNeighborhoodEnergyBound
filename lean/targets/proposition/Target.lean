import Mathlib

abbrev wishpoolTorus : Type :=
  ↥(Metric.sphere (0 : ℂ) 1) × ↥(Metric.sphere (0 : ℂ) 1)

/-- A drawing by distinct vertex points and simple arcs whose interiors are disjoint
from the vertex points and from one another. Each edge is indexed once, in increasing order. -/
def wishpoolEmbedsInTorus {n : ℕ} (g : SimpleGraph (Fin n)) : Prop :=
  let Edge := {e : Fin n × Fin n // e.1 < e.2 ∧ g.Adj e.1 e.2}
  let Interval := ↥(Set.Icc (0 : ℝ) 1)
  let left : Interval := ⟨0, by simp⟩
  let right : Interval := ⟨1, by simp⟩
  ∃ (vertex : Fin n → wishpoolTorus) (arc : Edge → Interval → wishpoolTorus),
    Function.Injective vertex ∧
    (∀ e, Continuous (arc e) ∧ Function.Injective (arc e) ∧
      arc e left = vertex e.val.1 ∧ arc e right = vertex e.val.2) ∧
    (∀ (e : Edge) (t : Interval), t.val ∈ Set.Ioo (0 : ℝ) 1 →
      ∀ v, arc e t ≠ vertex v) ∧
    (∀ (e f : Edge) (s t : Interval), e ≠ f →
      s.val ∈ Set.Ioo (0 : ℝ) 1 → t.val ∈ Set.Ioo (0 : ℝ) 1 → arc e s ≠ arc f t)

noncomputable def wishpoolCNMatrix {V : Type} [Fintype V] (g : SimpleGraph V) :
    Matrix V V ℝ := by
  classical
  exact fun i j => if i = j then 0 else
    ((Finset.univ.filter (fun k => k ≠ i ∧ k ≠ j ∧ g.Adj i k ∧ g.Adj j k)).card : ℝ)

private theorem wishpoolCNMatrixIsHermitian {V : Type} [Fintype V] (g : SimpleGraph V) :
    (wishpoolCNMatrix g).IsHermitian := by
  classical
  apply Matrix.IsHermitian.ext
  intro i j
  simp [wishpoolCNMatrix, eq_comm, and_comm, and_left_comm]

noncomputable def wishpoolCNEnergy {V : Type} [Fintype V] (g : SimpleGraph V) : ℝ := by
  classical
  let spectrum : Multiset ℝ := Finset.univ.val.map
    (RCLike.ofReal ∘ (wishpoolCNMatrixIsHermitian g).eigenvalues)
  exact (spectrum.map abs).sum

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (g : SimpleGraph (Fin n)), wishpoolEmbedsInTorus g →
    wishpoolCNEnergy g ≤ wishpoolCNEnergy (⊤ : SimpleGraph (Fin n))
