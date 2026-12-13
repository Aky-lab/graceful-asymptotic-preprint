import Std

/- Appendix A.2. Exact finite density sums for 128 three-arm trees
   and one path. The common slope assigned to ordinary packets is 1.
   This checks the arithmetic, not the limiting passage or matching. -/
namespace Fork

def slope (i : Nat) : Rat := 16384 / ((128 - 3*i : Nat) : Rat)^2

def armEdges : Rat :=
  ((List.range 32).map fun i => 1 / (slope i + slope (i+1))).sum

def armVertices : Rat :=
  ((List.range 32).map fun i => 1 / slope (i+1)).sum

def A : Rat := 128 * (2 * armEdges + 2/7) + 999999/2
def shortB : Rat := 64 * (1 + 2/5 + 2 * armVertices)
def B : Rat := shortB + 500000

-- For independent slope increments in [0,10^-9], each slope
-- sum starts at least at 2, so the new denominator is at most
-- 1+10^-9 times the original.
def lowerA : Rat := A / (1 + 1/1000000000)

set_option maxHeartbeats 8000000
set_option maxRecDepth 8192
theorem surplus :
    499999 < A ∧ A < 505000 ∧ 4 < A - B ∧
    B / A < 1 - 7/1000000 ∧ shortB / lowerA < 9/1000 ∧
    B / lowerA + 10/100000000 < 1 - 5/1000000 := by
  decide +kernel

theorem transfer (W : Nat) (hw : 20000 ≤ W) :
    2000 * (100000000 + 11) * (2*W+1) < 9 * W * 1000000000000 := by
  omega

end Fork
