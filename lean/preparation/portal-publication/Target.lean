import Mathlib

def wishpool_target_prop : Prop :=
  let binomial (a p : ℤ) : ℚ :=
    if p < 0 then 0
    else
      (Finset.range p.toNat).prod (fun k => (a : ℚ) - (k : ℚ)) /
        (Nat.factorial p.toNat : ℚ)
  let determinant (α β γ δ : ℤ) (n : ℕ) : ℚ :=
    let entries : Matrix (Fin n) (Fin n) ℚ := Matrix.of fun i j =>
      let row : ℤ := i.val
      let column : ℤ := 3 * (j.val : ℤ)
      (3 : ℚ) ^ (row + β) * binomial (row + column + γ) (column + α) +
        binomial (-row + column + δ) (column + α)
    Matrix.det entries
  let risingFactorial (a : ℚ) (count : ℕ) : ℚ :=
    (Finset.range count).prod fun k => a + (k : ℚ)
  let xi (x : ℕ) : ℚ :=
    (Finset.range (x - 1)).prod fun k =>
      let i := k + 2
      let denominatorFactorial : ℚ := Nat.factorial (3 * i - 3)
      3 * (Nat.factorial (i - 1) : ℚ) * (Nat.factorial (4 * i - 4) : ℚ) *
          (Nat.factorial (4 * i - 3) : ℚ) /
        (2 * denominatorFactorial ^ (2 : ℕ) * (Nat.factorial (3 * i - 2) : ℚ))
  let muTwo (x : ℕ) : ℚ :=
    if (3 : ℤ) ∣ (x : ℤ) - 2 then 2 else 1
  let product (n : ℕ) : ℚ :=
    (Finset.range n).prod fun k =>
      let i := k + 1
      (2 : ℚ) ^ ((i : ℤ) - 2) * (Nat.factorial (4 * i - 2) : ℚ) /
        (3 * (Nat.factorial (3 * i - 2) : ℚ) * risingFactorial ((i : ℚ) / 3) i)
  ∀ x n : ℕ, 1 ≤ n → x ≤ n →
    determinant 1 (x : ℤ) (1 - (x : ℤ)) (1 - 3 * (x : ℤ)) n =
      2 * muTwo x * xi x * (-1 : ℚ) ^ ((x + 2) / 3) * product n
