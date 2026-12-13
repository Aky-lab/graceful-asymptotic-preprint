import Std

/- Counts assume the two subtrees and the ordinary links already realize
   their indicated inventories. The last term is the cut link. -/
namespace CutTip

def uses (n size cut d : Nat) (link : Prop) [Decidable link] : Nat :=
  (if size < d ∧ d < n then 1 else 0) +
  (if 0 < d ∧ d < size ∧ ¬ link then 1 else 0) +
  (if link then 1 else 0) + (if d = cut then 1 else 0)

def regular (D H d : Nat) : Prop := ∃ i : Nat, 0 < i ∧ i < H ∧ d = D * i

theorem spectrum (n D H e d : Nat) (hd : 0 < D)
    (lo : 0 < d) (hi : d < n) [Decidable (regular D H d)] :
    uses n (D*H+2*e) (D*H+2*e) d (regular D H d) = 1 := by
  have bound : regular D H d → d < D*H := by
    rintro ⟨i, _, h, rfl⟩
    exact Nat.mul_lt_mul_of_pos_left h hd
  unfold uses
  grind

theorem old_join (n s e : Nat) (hs : 0 < s) (he : 0 < e) :
    uses n (s+2*e) s s False = 2 ∧ uses n (s+2*e) s (s+2*e) False = 0 := by
  unfold uses
  grind

theorem low_tip (l h j e r : Int) :
    (l + h - j + e + r) - (l - 1 - (j - 1 + e - r)) = h + 2*e := by
  omega

theorem high_tip (l h j e r : Int) :
    (l + h + 2*e + (j + r + e)) - (l + j + e + r) = h + 2*e := by
  omega

theorem shift_identity (k E e R b : Int) :
    (-2*k-1)*(-1-e-R-b)+(2*k-1)*(R+b-e)-2*e-(1-E+e-2*k*k)
      = E-e+k+2*k*k+4*k*b+k*(4*R+1) := by
  grind

end CutTip
