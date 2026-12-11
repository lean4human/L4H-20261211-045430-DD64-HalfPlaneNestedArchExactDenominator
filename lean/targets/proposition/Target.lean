import Mathlib

def wishpool_target_prop : Prop := by
  classical
  let Edge := Bool × ℤ × ℕ
  let localArcs (orientation : Bool) (x : ℤ) (y : ℕ) : List (Edge × Edge) :=
    let bottom : Edge := (false, x, y)
    let top : Edge := (false, x, y + 1)
    let left : Edge := (true, x, y)
    let right : Edge := (true, x + 1, y)
    if orientation then
      [(bottom, left), (top, right)]
    else
      [(bottom, right), (top, left)]
  let boxProbability (k n : ℕ) : ℝ :=
    let Face := Fin (2 * n + 1) × Fin (n + 1)
    let connected (configuration : Face → Bool) (u v : Edge) : Prop :=
      Relation.ReflTransGen
        (fun first second : Edge =>
          ∃ face : Face,
            let x : ℤ := (face.1.val : ℤ) - (n : ℤ)
            let arcs := localArcs (configuration face) x face.2.val
            (first, second) ∈ arcs ∨ (second, first) ∈ arcs)
        u v
    let successful := (Finset.univ : Finset (Face → Bool)).filter
      (fun configuration =>
        ∀ i : ℕ, 1 ≤ i → i ≤ k →
          connected configuration
            (false, (i : ℤ) - 1, 0)
            (false, 2 * (k : ℤ) - (i : ℤ), 0))
    (successful.card : ℝ) / (2 : ℝ) ^ ((2 * n + 1) * (n + 1))
  exact ∀ k : ℕ, 1 ≤ k → ∃ a : ℤ, Odd a ∧
    ∀ ε : ℝ, 0 < ε → ∃ cutoff : ℕ, ∀ n : ℕ, cutoff ≤ n →
      abs (boxProbability k n - (a : ℝ) / (2 : ℝ) ^ (2 * k ^ 2 + k)) < ε
