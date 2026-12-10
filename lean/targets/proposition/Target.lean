import Mathlib.Data.Fintype.Pi
import Mathlib.SetTheory.Cardinal.Finite

/-- A packed word of length n with exactly k distinct letters.
The positive letter a is represented by the zero-based index a - 1. -/
abbrev cayley88RankedWord (n k : ℕ) := {w : Fin n → Fin k // Function.Surjective w}

abbrev cayley88Word (n : ℕ) := Σ k : ℕ, cayley88RankedWord n k

/-- The largest positive letter, with value zero for the empty word. -/
def cayley88MaxLetter {n : ℕ} (w : cayley88Word n) : ℕ := w.1

def cayley88SameOrder {m n a k : ℕ} (p : Fin m → Fin a) (w : Fin n → Fin k)
    (positions : Fin m → Fin n) : Prop :=
  ∀ i j : Fin m, i < j →
    ((w (positions i) < w (positions j) ↔ p i < p j) ∧
     (w (positions i) = w (positions j) ↔ p i = p j))

/-- A scattered occurrence preserves strict comparisons and equalities. -/
def cayley88Contains {m n a k : ℕ} (p : Fin m → Fin a) (w : Fin n → Fin k) : Prop :=
  ∃ positions : Fin m → Fin n, StrictMono positions ∧ cayley88SameOrder p w positions

noncomputable def cayley88RankAvoiders {m : ℕ} (n k : ℕ) (p : cayley88Word m) :
    Finset (Fin n → Fin k) := by
  classical
  exact Finset.univ.filter fun w => Function.Surjective w ∧ ¬ cayley88Contains p.2.1 w

noncomputable def cayley88RankAvoiderCount {m : ℕ} (n k : ℕ) (p : cayley88Word m) : ℕ :=
  (cayley88RankAvoiders n k p).card

noncomputable def cayley88AvoiderCount {m : ℕ} (n : ℕ) (p : cayley88Word m) : ℕ :=
  Nat.card {w : Σ k : ℕ, Fin n → Fin k // Function.Surjective w.2 ∧ ¬ cayley88Contains p.2.1 w.2}

def cayley88ExactMaximumClaim : Prop :=
  ∀ (m : ℕ) (p q : cayley88Word m), cayley88MaxLetter p ≤ cayley88MaxLetter q →
    ∀ (n k : ℕ), cayley88RankAvoiderCount n k q ≤ cayley88RankAvoiderCount n k p

def cayley88UnrestrictedClaim : Prop :=
  ∀ (m : ℕ) (p q : cayley88Word m), cayley88MaxLetter p ≤ cayley88MaxLetter q →
    ∀ n : ℕ, cayley88AvoiderCount n q ≤ cayley88AvoiderCount n p

/-- At least one reading of the weak maximum comparison holds universally. -/
def wishpool_target_prop : Prop := cayley88ExactMaximumClaim ∨ cayley88UnrestrictedClaim
