import Mathlib

def wishpool_target_prop : Prop :=
  let realizes (K : Type) [RCLike K] (positive : K → Prop) (n k : ℕ)
      (a b : K) (flow : Option K) (jet : Fin (k + 1) → Fin n → K) : Prop :=
    let m : Polynomial K := Polynomial.C a * Polynomial.X + Polynomial.C b
    let sigma (u : Fin n → K) : Polynomial K :=
      Polynomial.X ^ n - Finset.univ.sum (fun i : Fin n =>
        Polynomial.C (u i) * Polynomial.X ^ (n - 1 - i.val))
    let inSystemDomain (u : Fin n → K) : Prop :=
      match flow with
      | none => True
      | some s => (sigma u).eval s ≠ 0 ∧ (m.eval s = 0 → positive ((sigma u).eval s))
    ∃ (d : ℕ) (c : Polynomial K),
      let N := d + 1
      let companion (w : Fin N → K) : Matrix (Fin N) (Fin N) K :=
        fun i j => if j.val = 0 then -w i else if j.val = i.val + 1 then 1 else 0
      let monicFromW (w : Fin N → K) : Polynomial K :=
        Polynomial.X ^ N + Finset.univ.sum (fun i : Fin N =>
          Polynomial.C (w i) * Polynomial.X ^ (d - i.val))
      let mMatrix (w : Fin N → K) : Matrix (Fin N) (Fin N) K :=
        a • companion w + b • (1 : Matrix (Fin N) (Fin N) K)
      let evaluateAtCompanion (w : Fin N → K) : Matrix (Fin N) (Fin N) K :=
        (Finset.range (2 * N + n + 1)).sum (fun j =>
          c.coeff j • (companion w) ^ j)
      let potential (w : Fin N → K) (i : Fin N) : K :=
        ((Matrix.det (mMatrix w))⁻¹ •
          (evaluateAtCompanion w * Matrix.adjugate (mMatrix w))) i (Fin.last d)
      let metric (w : Fin N → K) (i j : Fin N) : K :=
        if i.val + j.val + 1 < N then 0
        else if i.val + j.val + 1 = N then 1
        else if h : i.val + j.val - N < N then w ⟨i.val + j.val - N, h⟩ else 0
      let kinetic (w p v : Fin N → K) : K :=
        (1 / 2 : K) * Finset.univ.sum (fun i : Fin N =>
          Finset.univ.sum (fun j : Fin N => metric w i j * p i * v j))
      let hamiltonian (w p : Fin N → K) : K := kinetic w p p + potential w 0
      let integral (s : K) (w p : Fin N → K) : K :=
        let adjoint := (-(Matrix.adjugate
          (s • (1 : Matrix (Fin N) (Fin N) K) - companion w))).transpose
        kinetic w (adjoint.mulVec p) p -
          Finset.univ.sum (fun i : Fin N => potential w i * s ^ (d - i.val))
      c.Monic ∧ c.natDegree = 2 * N + n ∧
      (match flow with
        | none => 2 ≤ N
        | some s => ∃ scale : K, scale ≠ 0 ∧ positive scale ∧ scale ^ 2 = c.eval s) ∧
      ∃ (radius : ℝ) (w p : K → Fin N → K) (u : K → Fin n → K),
        0 < radius ∧
        AnalyticOnNhd K w {x | ‖x‖ < radius} ∧
        AnalyticOnNhd K p {x | ‖x‖ < radius} ∧
        AnalyticOnNhd K u {x | ‖x‖ < radius} ∧
        (∀ s : K, integral s (w 0) (p 0) = 0) ∧
        (∀ x : K, ‖x‖ < radius →
          inSystemDomain (u x) ∧ Matrix.det (mMatrix (w x)) ≠ 0 ∧
          (∃ quotient : Polynomial K, quotient.natDegree ≤ 2 * N - 1 ∧
            sigma (u x) * monicFromW (w x) ^ 2 - m * quotient = c) ∧
          ∀ i : Fin N,
            HasDerivAt (fun y => w y i)
              (deriv (fun h : K => hamiltonian (w x)
                (fun j => p x j + if j = i then h else 0)) 0) x ∧
            HasDerivAt (fun y => p y i)
              (-(deriv (fun h : K => hamiltonian
                (fun j => w x j + if j = i then h else 0) (p x)) 0)) x) ∧
        (∀ (j : Fin (k + 1)) (i : Fin n),
          iteratedDeriv j.val (fun x => u x i) 0 = jet j i)
  (∀ n : ℕ, 2 ≤ n → ∀ (a b : ℝ), a ≠ 0 → ∀ (flow : Option ℝ) (k : ℕ),
    ∃ (center : Fin (k + 1) → Fin n → ℝ) (radius : ℝ), 0 < radius ∧
      ∀ jet : Fin (k + 1) → Fin n → ℝ, ‖jet - center‖ < radius →
        realizes ℝ (fun z => 0 < z) n k a b flow jet) ∧
  (∀ n : ℕ, 2 ≤ n → ∀ (a b : ℂ), a ≠ 0 → ∀ (flow : Option ℂ) (k : ℕ),
    ∃ condition : MvPolynomial (Fin (k + 1) × Fin n) ℂ, condition ≠ 0 ∧
      ∀ jet : Fin (k + 1) → Fin n → ℂ,
        MvPolynomial.eval (fun i => jet i.1 i.2) condition ≠ 0 →
          realizes ℂ (fun _ => True) n k a b flow jet)
