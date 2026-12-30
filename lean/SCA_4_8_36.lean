/-
  Alizade Laboratory SP11
  A sequence covering array of strength 4 on 8 symbols with 36 rows.
  Every ordered choice of 4 different symbols appears, in that order,
  in at least one of the 36 rows. Symbols 1..8 are written here as 0..7.
  This file proves that the 36 rows have the property. It does not prove
  that 36 is the smallest possible number.
-/

def rows : List (List (Fin 8)) :=
  [[6, 5, 0, 1, 7, 2, 4, 3],
   [6, 3, 1, 2, 7, 0, 5, 4],
   [3, 5, 1, 7, 2, 0, 4, 6],
   [6, 4, 2, 0, 7, 1, 3, 5],
   [5, 4, 0, 7, 1, 2, 3, 6],
   [4, 3, 2, 7, 0, 1, 5, 6],
   [2, 1, 4, 6, 7, 0, 5, 3],
   [0, 2, 5, 6, 7, 1, 3, 4],
   [3, 4, 0, 7, 6, 5, 2, 1],
   [1, 0, 3, 6, 7, 2, 4, 5],
   [5, 3, 2, 7, 6, 4, 1, 0],
   [4, 5, 1, 7, 6, 3, 0, 2],
   [5, 3, 0, 1, 4, 6, 2, 7],
   [3, 4, 1, 2, 5, 6, 0, 7],
   [7, 1, 6, 5, 2, 0, 3, 4],
   [4, 5, 2, 0, 3, 6, 1, 7],
   [7, 0, 6, 4, 1, 2, 5, 3],
   [7, 2, 6, 3, 0, 1, 4, 5],
   [7, 1, 4, 3, 0, 2, 6, 5],
   [7, 2, 5, 4, 1, 0, 6, 3],
   [4, 6, 1, 0, 3, 5, 2, 7],
   [7, 0, 3, 5, 2, 1, 6, 4],
   [3, 6, 0, 2, 5, 4, 1, 7],
   [5, 6, 2, 1, 4, 3, 0, 7],
   [2, 0, 6, 4, 3, 5, 7, 1],
   [0, 1, 6, 5, 4, 3, 7, 2],
   [2, 7, 4, 3, 5, 6, 0, 1],
   [1, 2, 6, 3, 5, 4, 7, 0],
   [1, 7, 3, 5, 4, 6, 2, 0],
   [0, 7, 5, 4, 3, 6, 1, 2],
   [2, 1, 5, 3, 0, 7, 6, 4],
   [0, 2, 3, 4, 1, 7, 6, 5],
   [5, 6, 7, 0, 3, 4, 2, 1],
   [1, 0, 4, 5, 2, 7, 6, 3],
   [4, 6, 7, 2, 5, 3, 1, 0],
   [3, 6, 7, 1, 4, 5, 0, 2]]

theorem rows_count : rows.length = 36 := by decide

/-- Every row is an ordering of all 8 symbols. -/
theorem rows_are_orderings : ∀ r ∈ rows, r.length = 8 ∧ r.Nodup := by decide +kernel

/-- Every ordered choice of 4 different symbols appears in some row. -/
theorem rows_cover :
    ∀ a b c d : Fin 8, [a, b, c, d].Nodup → ∃ r ∈ rows, [a, b, c, d].Sublist r := by
  decide +kernel

#print axioms rows_cover
