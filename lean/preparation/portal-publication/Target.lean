import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (K : Type*) [Field K] [CharZero K] [IsAlgClosed K] [DecidableEq K]
    (n : ℕ) (A B : Matrix (Fin n) (Fin n) K),
    0 < n →
    let bracket := fun (X Y : Matrix (Fin n) (Fin n) K) => X * Y - Y * X
    bracket A (bracket A (bracket A B)) = (4 : K) • bracket A B →
    bracket B (bracket B (bracket B A)) = (4 : K) • bracket B A →
    (∀ W : Submodule K (Fin n → K),
      (∀ v : Fin n → K, v ∈ W → A.mulVec v ∈ W ∧ B.mulVec v ∈ W) →
        W = ⊥ ∨ W = ⊤) →
    let nextPsi := fun (X Y : Matrix (Fin n) (Fin n) K) =>
      (2 : K)⁻¹ • X + (2 : K)⁻¹ • Y - (4 : K)⁻¹ • bracket X B
    let family : ℕ → Matrix (Fin n) (Fin n) K × Matrix (Fin n) (Fin n) K :=
      fun k => Nat.rec (A, B) (fun _ previous =>
        let P := nextPsi previous.1 previous.2
        ((2 : K)⁻¹ • bracket P A - P, (2 : K)⁻¹ • bracket B P - P)) k
    let psi := fun k : ℕ => nextPsi (family k).1 (family k).2
    (∀ k : ℕ,
      Submodule.span K {v : Fin n → K | ∃ a : K, (psi k).mulVec v = a • v} = ⊤) →
    let bound := 2 * n ^ 2
    let spectrum := fun k : Fin bound => (psi k.val).charpoly.roots.toFinset
    let projectedColumn := fun (index : (Fin bound → K) × Fin n) =>
      let factors : List (Matrix (Fin n) (Fin n) K) := List.ofFn fun k : Fin bound =>
        let a := index.1 k
        let polynomial := ((spectrum k).erase a).prod
          (fun b : K => (Polynomial.X : Polynomial K) - Polynomial.C b)
        (polynomial.eval a)⁻¹ • Polynomial.aeval (psi k.val) polynomial
      factors.prod.mulVec (fun j : Fin n => if j = index.2 then 1 else 0)
    let selected : Set ((Fin bound → K) × Fin n) :=
      {index | (∀ k : Fin bound, index.1 k ∈ spectrum k) ∧
        projectedColumn index ∉ Submodule.span K
          {v | ∃ j : Fin n, j < index.2 ∧ projectedColumn (index.1, j) = v}}
    let vectors := fun index : ↥selected => projectedColumn index.val
    LinearIndependent K vectors ∧
      Submodule.span K (Set.range vectors) = ⊤ ∧
      ∀ (index : ↥selected) (k : ℕ), ∃ a : K, (psi k).mulVec (vectors index) = a • vectors index
