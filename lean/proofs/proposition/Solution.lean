-- trureturing-ref: 5c944556f920f3b2806b458e82866ad0544e7b5b
import Target
import D5.S3.StatisticalMechanics.CellularAutomata.Rule41OnCellCount

open D5.S3.StatisticalMechanics.CellularAutomata.Rule41OnCellCount (rule41 onCount claim)
open D5.S0.Automata.RuleThirtyTwentyTwoMersenneSignRefutation (row)

private theorem rule41Row_eq (n : ℕ) (x : ℤ) :
    A266614.row A266614.rule41 n x = row rule41 n x := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
      rw [A266614.row, row, ih, ih, ih]
      rfl

private theorem rule41Count_eq (n : ℕ) : A266614.onCount n = onCount n := by
  unfold A266614.onCount onCount
  congr 1
  ext x
  simp only [Finset.mem_filter, rule41Row_eq]

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  simp only [rule41Count_eq]
  exact D5.S3.StatisticalMechanics.CellularAutomata.Rule41OnCellCount.result
