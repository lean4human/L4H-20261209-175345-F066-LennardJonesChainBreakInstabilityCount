import Mathlib

open scoped BigOperators
open Matrix

/-- The definitions follow the cited fixed TrureTuring declaration. -/

noncomputable def LennardJonesBreakCount.ljPotential (r : ℝ) : ℝ := r ^ (-12 : ℤ) - 2 * r ^ (-6 : ℤ)

noncomputable def LennardJonesBreakCount.inflectionPoint : ℝ := (13 / 7 : ℝ) ^ ((1 : ℝ) / 6)

noncomputable def LennardJonesBreakCount.bondLength {m : ℕ} (d : ℝ) (u : Fin (m + 2) → ℝ) (j : Fin (m + 1)) : ℝ :=
  d + u j.succ - u j.castSucc

noncomputable def LennardJonesBreakCount.force {m : ℕ} (d : ℝ) (u : Fin (m + 2) → ℝ) (n : Fin m) : ℝ :=
  deriv LennardJonesBreakCount.ljPotential (LennardJonesBreakCount.bondLength d u n.succ) -
    deriv LennardJonesBreakCount.ljPotential (LennardJonesBreakCount.bondLength d u n.castSucc)

noncomputable def LennardJonesBreakCount.jacobian {m : ℕ} (d : ℝ) (u : Fin (m + 2) → ℝ) :
    Matrix (Fin m) (Fin m) ℝ := fun n q =>
  let c : Fin (m + 1) → ℝ := fun j =>
    deriv (deriv LennardJonesBreakCount.ljPotential) (LennardJonesBreakCount.bondLength d u j)
  if n = q then -c n.castSucc - c n.succ
  else if (n : ℕ) + 1 = (q : ℕ) then c n.succ
  else if (q : ℕ) + 1 = (n : ℕ) then c q.succ
  else 0

def wishpool_target_prop : Prop :=
  ∀ (m : ℕ), 1 ≤ m → ∀ (d : ℝ), 0 < d →
    ∀ (u : Fin (m + 2) → ℝ), u 0 = 0 → u (Fin.last _) = 0 →
      (∀ n, LennardJonesBreakCount.force d u n = 0) → (∀ j, 0 < LennardJonesBreakCount.bondLength d u j) →
        ∀ k : ℕ, 1 ≤ k →
          (Finset.univ.filter (fun j =>
            LennardJonesBreakCount.inflectionPoint < LennardJonesBreakCount.bondLength d u j)).card = k →
            ∀ h : (LennardJonesBreakCount.jacobian d u).IsHermitian,
              k - 1 ≤ (Finset.univ.filter (fun i => 0 < h.eigenvalues i)).card ∧
                (Finset.univ.filter (fun i => 0 < h.eigenvalues i)).card ≤ k
