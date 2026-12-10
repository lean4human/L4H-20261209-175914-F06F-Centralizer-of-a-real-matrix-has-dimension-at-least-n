import Mathlib

-- Source §2: real centralizer $\mathcal Z(A)=\{F: AF=FA\}$, as a real subspace of matrices.
def KOCentralizer {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) :
    Submodule ℝ (Matrix (Fin n) (Fin n) ℝ) :=
  LinearMap.ker (LinearMap.mulLeft ℝ A - LinearMap.mulRight ℝ A)

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (A : Matrix (Fin n) (Fin n) ℝ), n ≤ Module.finrank ℝ (KOCentralizer A)
