import Mathlib

/-- Canonical binary digits in reading order, with two conventions for zero. -/
def guoHanBinaryInput (zeroDigit : Bool) (n : ℕ) : List ℕ :=
  if n = 0 then if zeroDigit then [0] else [] else (Nat.digits 2 n).reverse

/-- A finite automaton with an output map computes the binary sequence. -/
def guoHanIsBinaryAutomatic (u : ℕ → ℕ) : Prop :=
  (∀ n, u n < 2) ∧
    ∃ (Q : Type) (_ : Fintype Q) (machine : DFA ℕ Q) (output : Q → ℕ),
      ∃ zeroDigit : Bool, ∀ n, output (machine.eval (guoHanBinaryInput zeroDigit n)) = u n

/-- The initial value and recurrence of an apwenian sequence. -/
def guoHanIsApwenian (u : ℕ → ℕ) : Prop :=
  u 0 = 1 ∧ ∀ n, u n % 2 = (u (2 * n + 1) + u (2 * n + 2)) % 2

/-- Successive words built by applying the indicated morphism to each letter. -/
def guoHanLevel (directive : ℕ → ℕ → List ℕ) : ℕ → List ℕ
  | 0 => [1]
  | j + 1 => (guoHanLevel directive j).flatMap (directive j)

/-- The first j whole levels concatenated in their original order. -/
def guoHanLevelPrefix (directive : ℕ → ℕ → List ℕ) : ℕ → List ℕ
  | 0 => []
  | j + 1 => guoHanLevelPrefix directive j ++ guoHanLevel directive j

/-- The concatenated levels give arbitrarily long exact prefixes of v. -/
def guoHanGenerates (directive : ℕ → ℕ → List ℕ) (v : ℕ → ℕ) : Prop :=
  (∀ j, List.ofFn (fun i : Fin (guoHanLevelPrefix directive j).length => v i) =
    guoHanLevelPrefix directive j) ∧
  ∀ n, ∃ j, n < (guoHanLevelPrefix directive j).length

/-- Guo and Han, Conjecture 1. The directive may vary from level to level. -/
def wishpool_target_prop : Prop :=
  ∀ u : ℕ → ℕ, guoHanIsBinaryAutomatic u → guoHanIsApwenian u →
    ∃ alphabet : Finset ℕ, 1 ∈ alphabet ∧
      ∃ directive : ℕ → ℕ → List ℕ,
        (∀ j a, a ∈ alphabet →
          (directive j a).length = 2 ∧
          (∀ b ∈ directive j a, b ∈ alphabet) ∧
          (directive j a).sum % 2 = a % 2) ∧
        ∃ v : ℕ → ℕ, guoHanGenerates directive v ∧
          (∀ n, v n ∈ alphabet) ∧ (∀ n, v n % 2 = u n)
