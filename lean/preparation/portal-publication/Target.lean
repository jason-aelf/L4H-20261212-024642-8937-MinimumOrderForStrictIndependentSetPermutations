import Mathlib

def wishpool_target_prop : Prop :=
  let independent (n : ℕ) (G : SimpleGraph (Fin n)) (s : Finset (Fin n)) : Prop :=
    ∀ u ∈ s, ∀ v ∈ s, u ≠ v → ¬ G.Adj u v
  let independentSetCount (n : ℕ) (G : SimpleGraph (Fin n)) (k : ℕ) : ℕ :=
    Nat.card {s : Finset (Fin n) // s.card = k ∧ independent n G s}
  let realizes (m n : ℕ) (π : Equiv.Perm (Fin m)) : Prop :=
    ∃ G : SimpleGraph (Fin n),
      (∃ s : Finset (Fin n), independent n G s ∧ s.card = m) ∧
      (∀ s : Finset (Fin n), independent n G s → s.card ≤ m) ∧
      StrictMono (fun i : Fin m => independentSetCount n G ((π i).val + 1))
  ∃ minimumOrder : ℕ → ℕ,
    ∀ m : ℕ, 1 ≤ m →
      (∀ π : Equiv.Perm (Fin m), ∃ n : ℕ, n ≤ minimumOrder m ∧ realizes m n π) ∧
      (∃ π : Equiv.Perm (Fin m), ∀ n : ℕ, realizes m n π → minimumOrder m ≤ n)
