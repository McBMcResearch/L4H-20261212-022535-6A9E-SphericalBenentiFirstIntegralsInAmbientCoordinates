import Mathlib

def wishpool_target_prop : Prop := (
by
  classical
  exact
    ∀ (N n : ℕ), 0 < N → 0 < n →
    ∀ (isTypeIV : Bool) (c m oldLevel newLevel : Polynomial ℝ),
      c.Monic → c.natDegree = 2 * N + n → m ≠ 0 → m.natDegree ≤ n →
      (isTypeIV = true → m.natDegree < n ∧ c.coeff (2 * N + n - 1) = 0) →
      oldLevel.natDegree < N → newLevel.natDegree < N →
    ∀ (a x y : Fin (N + 1) → ℝ) (q : Fin N → ℝ),
      StrictMono a →
      (∀ i : Fin N, a i.castSucc < q i ∧ q i < a i.succ) →
      Finset.sum Finset.univ (fun α => x α ^ 2) = 1 →
      Finset.sum Finset.univ (fun α => x α * y α) = 0 →
      (∀ i, m.eval (q i) ≠ 0) →
      let factor := fun α : Fin (N + 1) => Polynomial.X - Polynomial.C (a α)
      let coordinatePolynomial : Polynomial ℝ :=
        Finset.sum Finset.univ fun α =>
          Polynomial.C (x α ^ 2) * Finset.prod (Finset.univ.erase α) factor
      coordinatePolynomial =
        Finset.prod Finset.univ (fun i => Polynomial.X - Polynomial.C (q i)) →
      let kineticFactor : Polynomial ℝ := Polynomial.C (-4) * Finset.prod Finset.univ factor
      let denominator := m * kineticFactor
      let numerator := c - m * oldLevel + denominator * newLevel
      let coefficientMatrix : Matrix (Fin N) (Fin N) ℝ :=
        fun r s =>
          (Polynomial.modByMonic (denominator * Polynomial.X ^ s.val) coordinatePolynomial).coeff r.val
      let rhs : Fin N → ℝ := fun r =>
        (Polynomial.modByMonic numerator coordinatePolynomial).coeff r.val
      let ambientPotentialCoefficient := fun k : ℕ =>
        let replaced : Matrix (Fin N) (Fin N) ℝ :=
          fun r s => if s.val = k then rhs r else coefficientMatrix r s
        replaced.det / coefficientMatrix.det
      let ambientKineticPolynomial : Polynomial ℝ :=
        Finset.sum Finset.univ fun α =>
          Finset.sum (Finset.univ.filter (fun β : Fin (N + 1) => α < β)) fun β =>
            Polynomial.C ((x α * y β - x β * y α) ^ 2 / 2) *
              Finset.prod ((Finset.univ.erase α).erase β) factor
      let separatedMomentum : Fin N → ℝ := fun i =>
        (Finset.sum Finset.univ (fun α => x α * y α / (q i - a α))) / 2
      let integralPolynomial : Polynomial ℝ :=
        Finset.sum Finset.univ fun i =>
          let others := Finset.univ.erase i
          let value :=
            kineticFactor.eval (q i) * (separatedMomentum i) ^ 2 / 2 +
              numerator.eval (q i) / denominator.eval (q i)
          Polynomial.C (value / Finset.prod others (fun j => q i - q j)) *
            Finset.prod others (fun j => Polynomial.X - Polynomial.C (q j))
      coefficientMatrix.det ≠ 0 ∧
        ambientKineticPolynomial.coeff (N - 1) =
          Finset.sum Finset.univ (fun α => y α ^ 2) / 2 ∧
        ∀ j : Fin N,
          integralPolynomial.coeff (N - 1 - j.val) =
            ambientKineticPolynomial.coeff (N - 1 - j.val) +
              ambientPotentialCoefficient (N - 1 - j.val)
)
