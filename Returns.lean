import Std

/- Local checks for Appendix F. false is U, true is V.
   The numerical switch preserves the endpoints and both inventories.
   No hypothesis about the existence of the initial graceful tree is certified. -/
namespace Returns

abbrev Path := List (Bool × Nat)

def alternate (side : Bool) : List Nat → Path
  | [] => []
  | i :: rest => (side, i) :: alternate (!side) rest

def old : List Path :=
  (List.range 5).map fun i =>
    alternate (i != 0 && i != 4) [i, i, i+5, i+5, i+10, i+10]

def replacement : List Path :=
  [alternate false [0,0,2,5,3,6,10,10],
   alternate true [1,5,13,11],
   alternate true [2,8,11,12],
   alternate true [3,1,4,7,7,6,9,13],
   alternate false [4,8,9,12,14,14]]

def insert (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: insert x ys

def sort (xs : List Nat) := xs.foldr insert []

def band (side : Bool) (paths : List Path) : List Nat :=
  sort ((paths.flatten.filter fun x => x.1 == side).map Prod.snd)

def sums (paths : List Path) : List Nat :=
  sort (paths.flatMap fun p => (p.zip p.tail).map fun z => z.1.2 + z.2.2)

def ends (paths : List Path) := paths.map fun p => (p.head?, p.getLast?)

theorem switchCheck :
    band true replacement = List.range 15 ∧
    band false replacement = List.range 15 ∧
    ends replacement = ends old ∧
    sums replacement = sums old ∧
    replacement.map List.length = [8,4,4,8,6] := by decide

theorem transferCapacity (w x : Int) (hw : 12 ≤ w)
    (lo : -(w+w/2) ≤ x) (hi : x ≤ w+w/2) :
    -6*(w/3) ≤ x ∧ x ≤ 6*(w/3) := by omega

-- At a cut, an end of offset u moves to the rung with offset l-u.
theorem cutStep (l u F : Int) (h : 1 ≤ u) (hu : u < l) :
    F < F+l-u ∧ F+l-u < F+l ∧
    (F-u) + (F+l-u) = 2*F+l-2*u := by omega

-- Prefix transfers realize the individual deficits with no endpoint residue.
def changes (start : Int) : List Int → List Int
  | [] => []
  | x :: xs => (x-start) :: changes x xs

def prefixes (start : Int) : List Int → List Int
  | [] => []
  | x :: xs => (start+x) :: prefixes (start+x) xs

theorem exactTransfers (xs : List Int) (start : Int) :
    changes start (prefixes start xs) = xs := by
  induction xs generalizing start with
  | nil => rfl
  | cons x xs ih =>
    simp [prefixes, changes, ih]
    omega

theorem hallComplement (t s : Nat) (hs : (t+1)/2 < s) (ht : s ≤ t) :
    t-s+1 ≤ (t+1)/2 ∧ t-s < t-s+1 := by omega

-- Every chain has at least 190 return paths after prefix rounding.
theorem allocations (T D upto prev q r : Int)
    (ht : 0 < T) (big : 400*T < D*(upto-prev))
    (right : D*upto - (1+2*q)*T ≤ T)
    (left : -T ≤ D*prev - (1+2*r)*T) : 190 ≤ q-r := by
  rw [Int.mul_sub] at big
  apply Classical.byContradiction
  intro h
  have bound := Int.mul_le_mul_of_nonneg_right
    (show 1+2*q ≤ 1+2*r+378 by omega) (show 0 ≤ T by omega)
  rw [Int.add_mul (1+2*r) 378 T] at bound
  omega

end Returns
