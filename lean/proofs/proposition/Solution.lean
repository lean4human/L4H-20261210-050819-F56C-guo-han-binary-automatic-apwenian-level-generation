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
  exact ⟨alphabet, hOne, fun _ => morphism.val, fun _ => morphism.property,
    v, hGenerated, hAlphabet, hParity⟩
