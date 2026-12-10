import Target

open Polynomial

theorem wishpool_solution : wishpool_target_prop := by
  intro n A
  classical
  let V := Fin n → ℝ
  let a : Module.End ℝ V := A.mulVecLin
  let M := Module.AEval ℝ V a
  have htor : Module.IsTorsion ℝ[X] M :=
    Module.AEval.isTorsion_of_finiteDimensional ℝ V a
  obtain ⟨ι, hi, p, hp, e, ⟨D⟩⟩ := Module.equiv_directSum_of_isTorsion htor
  let Q (i : ι) := ℝ[X] ⧸ Ideal.span {p i ^ e i}
  let W := (i : ι) → Q i
  let F : M ≃ₗ[ℝ[X]] W := D.trans (DirectSum.linearEquivFunOnFintype ℝ[X] ι Q)
  let E : V ≃ₗ[ℝ] W := (Module.AEval.of ℝ V a).trans (F.restrictScalars ℝ)
  have hE (v : V) : E (a v) = (X : ℝ[X]) • E v := by
    change F (Module.AEval.of ℝ V a (a • v)) =
      (X : ℝ[X]) • F (Module.AEval.of ℝ V a v)
    rw [← Module.AEval.X_smul_of a v, map_smul]
  -- Transport multiplication on the finite product of cyclic quotient rings.
  let L : V →ₗ[ℝ] Module.End ℝ V :=
    { toFun := fun v => E.symm.conj (LinearMap.mulLeft ℝ (E v))
      map_add' := by
        intro v w
        ext x
        simp [LinearEquiv.conj_apply, add_mul]
      map_smul' := by
        intro r v
        ext x
        simp [LinearEquiv.conj_apply, smul_mul_assoc] }
  have hL (v x : V) : E (L v x) = E v * E x := by
    change E ((E.symm.conj (LinearMap.mulLeft ℝ (E v))) x) = _
    simp [LinearEquiv.conj_apply]
  have hinj : Function.Injective L := by
    intro v w h
    apply E.injective
    have h' := congrArg (fun f : Module.End ℝ V => E (f (E.symm 1))) h
    simpa [hL] using h'
  let B : V →ₗ[ℝ] Matrix (Fin n) (Fin n) ℝ :=
    Matrix.toLin'.symm.toLinearMap.comp L
  have hB (v : V) : Matrix.toLin' (B v) = L v := by
    simp [B]
  have hcomm (v : V) : A * B v = B v * A := by
    apply Matrix.toLin'.injective
    rw [Matrix.toLin'_mul, Matrix.toLin'_mul, hB]
    apply LinearMap.ext
    intro x
    change a (L v x) = L v (a x)
    apply E.injective
    rw [hE, hL, hL, hE, mul_smul_comm]
  let C := B.codRestrict (KOCentralizer A) (fun v => by
    change (LinearMap.mulLeft ℝ A - LinearMap.mulRight ℝ A) (B v) = 0
    simp [hcomm v])
  have hC : Function.Injective C := by
    intro v w h
    apply hinj
    rw [← hB v, ← hB w]
    exact congrArg Matrix.toLin' (congrArg Subtype.val h)
  simpa [V] using LinearMap.finrank_le_finrank_of_injective hC
