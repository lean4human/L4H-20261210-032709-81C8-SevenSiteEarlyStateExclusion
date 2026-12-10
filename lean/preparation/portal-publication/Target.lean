import Mathlib

open scoped Matrix.Norms.L2Operator

/- The path Hamiltonian and propagator conventions follow TrureTuring at
   60e05b8f00446405fcf3d4251896a4c004852ef7. -/

/-- The Jacobi matrix of a weighted path with real vertex potentials. -/
noncomputable def SevenSiteESE.hamiltonian {m : ℕ}
    (r : Fin m → ℝ) (q : Fin (m + 1) → ℝ) :
    Matrix (Fin (m + 1)) (Fin (m + 1)) ℂ :=
  Matrix.of fun i j =>
    if i = j then (q i : ℂ)
    else if h : (i : ℕ) + 1 = j then (r ⟨i, by have := j.isLt; omega⟩ : ℂ)
    else if h : (j : ℕ) + 1 = i then (r ⟨j, by have := i.isLt; omega⟩ : ℂ)
    else 0

theorem SevenSiteESE.hamiltonian_isHermitian {m : ℕ}
    (r : Fin m → ℝ) (q : Fin (m + 1) → ℝ) :
    (SevenSiteESE.hamiltonian r q).IsHermitian := by
  change Matrix.conjTranspose (SevenSiteESE.hamiltonian r q) = SevenSiteESE.hamiltonian r q
  apply Matrix.ext
  intro i j
  rw [Matrix.conjTranspose_apply]
  by_cases hEq : i = j
  · subst j
    simp [SevenSiteESE.hamiltonian, Matrix.of_apply]
  · by_cases hForward : (i : ℕ) + 1 = j
    · have hBackward : (j : ℕ) + 1 ≠ i := by omega
      simp [SevenSiteESE.hamiltonian, Matrix.of_apply, hEq, Ne.symm hEq, hForward, hBackward]
    · by_cases hBackward : (j : ℕ) + 1 = i <;>
        simp [SevenSiteESE.hamiltonian, Matrix.of_apply, hEq, Ne.symm hEq, hForward, hBackward]

/-- The time evolution operator at time `t`. -/
noncomputable def SevenSiteESE.propagator {V : Type*} [Fintype V] [DecidableEq V]
    (J : Matrix V V ℂ) (t : ℝ) : Matrix V V ℂ :=
  NormedSpace.exp (t • ((-Complex.I) • J))

/-- The adjoint evolution has squared entry modulus one, expressing perfect state transfer
from `a` to `b` for a Hermitian Hamiltonian. -/
def SevenSiteESE.hasPST {V : Type*} [Fintype V] [DecidableEq V]
    (J : Matrix V V ℂ) (t : ℝ) (a b : V) : Prop :=
  Complex.normSq (SevenSiteESE.propagator J (-t) a b) = 1

/-- Escobar and Garcia's Conjecture 4.1 on early state exclusion in seven-site chains. -/
def wishpool_target_prop : Prop :=
  ∀ (r : Fin 6 → ℝ) (q : Fin 7 → ℝ) (T : ℝ), (∀ j, 0 < r j) →
    let J := SevenSiteESE.hamiltonian r q
    let eigenvalues := (SevenSiteESE.hamiltonian_isHermitian r q).eigenvalues
    (∀ k, ∃ l, eigenvalues l = -eigenvalues k) →
    0 < T → SevenSiteESE.hasPST J T 0 (Fin.last 6) →
    (∀ t, 0 < t → t < T → ¬ SevenSiteESE.hasPST J t 0 (Fin.last 6)) →
    ((¬ ∃ τ, 0 < τ ∧ τ < T ∧ SevenSiteESE.propagator J τ 0 0 = 0) ↔
      ∃ k₀, 0 < eigenvalues k₀ ∧
        (∀ k, 0 < eigenvalues k → eigenvalues k₀ ≤ eigenvalues k) ∧
        ∀ k, 0 < eigenvalues k → ∃ n : ℤ, eigenvalues k = n * eigenvalues k₀)
