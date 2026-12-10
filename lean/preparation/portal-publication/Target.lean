import Mathlib

open Matrix Finset

noncomputable def batteryLeastAdjEigenvalue {n : ℕ}
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] : ℝ :=
  let hA : (G.adjMatrix ℝ).IsHermitian := isHermitian_iff_isSymm.mpr G.isSymm_adjMatrix
  ⨅ i : Fin n, hA.eigenvalues i

noncomputable def batteryAdjSpectralProjector {n : ℕ}
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (θ : ℝ) :
    Matrix (Fin n) (Fin n) ℝ :=
  let hA : (G.adjMatrix ℝ).IsHermitian := isHermitian_iff_isSymm.mpr G.isSymm_adjMatrix
  ∑ i with hA.eigenvalues i = θ, vecMulVec ⇑(hA.eigenvectorBasis i) ⇑(hA.eigenvectorBasis i)

noncomputable def batteryMinimalEnergyUniformOverlap {n : ℕ}
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] : ℝ :=
  ∑ i, ∑ j, batteryAdjSpectralProjector G (batteryLeastAdjEigenvalue G) i j

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)) [DecidableRel G.Adj], G.edgeSet.Nonempty →
    batteryMinimalEnergyUniformOverlap G ≤ (n : ℝ) / 2 - Real.sqrt ((n : ℝ) - 1)
