import T.WallFork
import T.Genuine

namespace MelissenBridge.FourContact
open Malfatti Triangle Variational
variable {T : Triangle} {n : ℕ} {P : Packing T n} {w : Fin 3} {i j k l : Fin n}

theorem pair_less (big : Large P) (ik : i ≠ k) (il : i ≠ l) (kl : k ≠ l) :
    (P.disc i).r^2 + (P.disc k).r^2 < 125*(P.disc l).r^2 :=
  lt_of_le_of_lt ((le_add_of_nonneg_right (sq_nonneg _)).trans (three P ik il kl)) (big _)

lemma no_fork_ord (opt : P.RigidOptimal) (big : Large P)
    (ik : i ≠ k) (il : i ≠ l) (kl : k ≠ l) (ord : (P.disc j).r ≤ (P.disc i).r)
    (aw : TouchesSide T (P.disc i) w) (bw : TouchesSide T (P.disc j) w)
    (cw : TouchesSide T (P.disc k) w) (dw : TouchesSide T (P.disc l) w)
    (ab : Touches (P.disc i) (P.disc j)) (ac : Touches (P.disc i) (P.disc k))
    (ad : Touches (P.disc i) (P.disc l)) (bc : Touches (P.disc j) (P.disc k))
    (bd : Touches (P.disc j) (P.disc l)) : False := by
  rcases fork_small (opt.r_pos _) (opt.r_pos _) (opt.r_pos _) (opt.r_pos _)
    ord aw bw cw dw ab ac ad bc bd (P.noOverlap kl) with e|e
  · exact (pair_less big ik il kl).not_ge e
  · exact (pair_less big il ik (Ne.symm kl)).not_ge e

theorem no_fork (opt : P.RigidOptimal) (big : Large P)
    (ik : i ≠ k) (il : i ≠ l) (jk : j ≠ k) (jl : j ≠ l) (kl : k ≠ l)
    (aw : TouchesSide T (P.disc i) w) (bw : TouchesSide T (P.disc j) w)
    (cw : TouchesSide T (P.disc k) w) (dw : TouchesSide T (P.disc l) w)
    (ab : Touches (P.disc i) (P.disc j)) (ac : Touches (P.disc i) (P.disc k))
    (ad : Touches (P.disc i) (P.disc l)) (bc : Touches (P.disc j) (P.disc k))
    (bd : Touches (P.disc j) (P.disc l)) : False := by
  rcases le_total (P.disc j).r (P.disc i).r with ord|ord
  · exact no_fork_ord opt big ik il kl ord aw bw cw dw ab ac ad bc bd
  · exact no_fork_ord opt big jk jl kl ord bw aw cw dw (Rigid.touches_symm ab) bc bd ac ad

end MelissenBridge.FourContact
