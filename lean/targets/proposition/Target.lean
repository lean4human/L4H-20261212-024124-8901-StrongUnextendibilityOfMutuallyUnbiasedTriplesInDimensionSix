import Mathlib

def wishpool_target_prop : Prop :=
  let overlap : (Fin 6 → ℂ) → (Fin 6 → ℂ) → ℂ :=
    fun x y =>
      Finset.univ.sum (fun coordinate : Fin 6 =>
        star (x coordinate) * y coordinate)
  ∀ bases : Fin 3 → Fin 6 → Fin 6 → ℂ,
    (∀ (b : Fin 3) (i j : Fin 6),
      overlap (bases b i) (bases b j) = (if i = j then (1 : ℂ) else 0)) →
    (∀ (b c : Fin 3), b ≠ c → ∀ i j : Fin 6,
      Complex.normSq (overlap (bases b i) (bases c j)) = (1 : ℝ) / 6) →
    ¬ ∃ v : Fin 6 → ℂ,
      overlap v v = (1 : ℂ) ∧
      ∀ (b : Fin 3) (i : Fin 6),
        Complex.normSq (overlap (bases b i) v) = (1 : ℝ) / 6
