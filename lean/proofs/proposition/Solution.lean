-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Combinatorics.Apwenian.GuoHanGeneration

open D5.S0.Automata.DFAOStateLowerBound (DFAO)
open D5.S3.Combinatorics.Apwenian

theorem wishpool_solution : wishpool_target_prop := by
  intro u hAutomatic hApwenian
  obtain ⟨hBinary, Q, hFinite, machine, output, zeroDigit, hRun⟩ := hAutomatic
  let outputMachine : DFAO ℕ ℕ Q := { toDFA := machine, output := output }
  have hAutomatic' : GuoHanGeneration.IsBinaryAutomatic u :=
    ⟨hBinary, Q, hFinite, outputMachine, zeroDigit, hRun⟩
  obtain ⟨alphabet, hOne, morphism, v, hGenerated, hAlphabet, hParity, _⟩ :=
    GuoHanGeneration.result u hAutomatic' hApwenian
  let directive : ℕ → ℕ → List ℕ := fun _ => morphism.val
  have hLevel (j : ℕ) :
      guoHanLevel directive j = GuoHanGeneration.level directive j := by
    induction j with
    | zero => rfl
    | succ j ih => rw [guoHanLevel, GuoHanGeneration.level, ih]
  have hPrefix (j : ℕ) :
      guoHanLevelPrefix directive j = GuoHanGeneration.levelPrefix directive j := by
    induction j with
    | zero => rfl
    | succ j ih => rw [guoHanLevelPrefix, GuoHanGeneration.levelPrefix, ih, hLevel j]
  have hGenerates : guoHanGenerates directive v := by
    constructor
    · intro j
      rw [hPrefix j]
      exact hGenerated.1 j
    · intro n
      obtain ⟨j, hj⟩ := hGenerated.2 n
      refine ⟨j, ?_⟩
      rw [hPrefix j]
      exact hj
  exact ⟨alphabet, hOne, directive, fun _ => morphism.property,
    v, hGenerates, hAlphabet, hParity⟩
