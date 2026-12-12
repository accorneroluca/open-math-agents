import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic

namespace MixedLyapunov

noncomputable section
open scoped Matrix

abbrev M3 := Matrix (Fin 3) (Fin 3) ℝ

def sym (a b c e f g : ℝ) : M3 := !![a,e,f; e,b,g; f,g,c]

def system : M3 := !![-1,5,8; -36,-1,0; 0,0,-2]

def covariance : M3 := sym (4/12) (7/12) (1/12) (-1/12) (1/12) (2/12)

def solution : M3 :=
  sym (215945/1642032) (1686906/1642032) (34209/1642032)
    (-33555/1642032) (13756/1642032) (-73848/1642032)

def score (p x : M3) : ℝ := (p*x).trace

private theorem pure_bound (x y z a b c e f g : ℝ)
    (unit : x^2+y^2+z^2=1)
    (h0 : 2*a + (-10)*e + (-16)*f = x^2)
    (h1 : 2*b + 72*e = y^2)
    (h2 : 4*c = z^2)
    (h3 : 36*a + (-5)*b + 2*e + (-8)*g = (x*y))
    (h4 : (-8)*c + 3*f + (-5)*g = (x*z))
    (h5 : 36*f + 3*g = (y*z)) :
    a*x^2+b*y^2+c*z^2+2*e*(x*y)+2*f*(x*z)+2*g*(y*z) ≤ 19/30 := by
  have identity :
      10946880*((19/30)*(x^2+y^2+z^2)^2-(a*x^2+b*y^2+c*z^2+2*e*(x*y)+2*f*(x*z)+2*g*(y*z))) =
          4181184*(x^2 + (-56617/66368 : ℝ)*y^2 + (5783/10248 : ℝ)*z^2 + (465/4148 : ℝ)*(x*y) + (-20/357 : ℝ)*(x*z) + (1973675/4181184 : ℝ)*(y*z))^2 +
          (75551284305/66368 : ℝ)*(y^2 + (-5670645800/5036752287 : ℝ)*z^2 + (7440/9751 : ℝ)*(x*y) + (-7995727744/5036752287 : ℝ)*(x*z) + (-31782091193/15110256861 : ℝ)*(y*z))^2 +
          (2387270191871840/1678917429 : ℝ)*(z^2 + (1055382716493/2637867615328 : ℝ)*(x*y) + (-260870641729/164866725958 : ℝ)*(x*z) + (2007796058701/7913602845984 : ℝ)*(y*z))^2 +
          (60452599197526515/2637867615328 : ℝ)*((x*y) + (-1173484857040/353430963767 : ℝ)*(x*z) + (-348041489347/353430963767 : ℝ)*(y*z))^2 +
          (58974256165077360/50490137681 : ℝ)*((x*z) + (-2745810231799/3620273552184 : ℝ)*(y*z))^2 +
          (49982233848181845/603378925364 : ℝ)*((y*z))^2 := by
    linear_combination
        ((-2751840)*x^2 + (-19595520)*y^2 + 1088640*(x*y)) * h0 +
        ((-378000)*x^2 + (-2751840)*y^2 + (-151200)*(x*y)) * h1 +
        ((-936960)*x^2 + (-13271040)*y^2 + (-2736720)*z^2 + 737280*(x*y) + (-695040)*(x*z) + 8340480*(y*z)) * h2 +
        ((-151200)*x^2 + 1088640*y^2 + (-60480)*(x*y)) * h3 +
        ((-468480)*x^2 + (-6635520)*y^2 + 368640*(x*y) + (-347520)*(x*z) + 4170240*(y*z)) * h4 +
        ((-1184000)*x^2 + (-8156160)*y^2 + 453120*(x*y) + (-579200)*(x*z) + (-347520)*(y*z)) * h5
  have nonneg : 0 ≤ 10946880*((19/30)*(x^2+y^2+z^2)^2-(a*x^2+b*y^2+c*z^2+2*e*(x*y)+2*f*(x*z)+2*g*(y*z))) := by
    rw [identity]
    positivity
  rw [unit] at nonneg
  linarith only [nonneg]

theorem mixed_witness : covariance.PosSemidef ∧ covariance.trace=1 ∧
    system*solution+solution*systemᵀ = -covariance ∧
    score solution covariance = 12505561/19704384 ∧ 19/30 < score solution covariance := by
  have psd : covariance.PosSemidef := by
    apply Matrix.posSemidef_iff_dotProduct_mulVec.mpr
    constructor
    · ext i j
      fin_cases i <;> fin_cases j <;> norm_num [Matrix.conjTranspose_apply, covariance,sym]
    · intro v
      simp [Matrix.mulVec, dotProduct, Fin.sum_univ_succ, covariance,sym]
      nlinarith [sq_nonneg (v 0+2*v 1+v 2), sq_nonneg (v 0-v 1)]
  refine ⟨psd, ?_, ?_, ?_, ?_⟩
  · norm_num [Matrix.trace, covariance, sym, Fin.sum_univ_succ, Matrix.diag]
  · ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [system,solution,covariance,sym,Matrix.mul_apply,Matrix.vecMul,dotProduct,
        Matrix.transpose_apply,Fin.sum_univ_succ]
  · norm_num [score,solution,covariance,sym,Matrix.trace,Matrix.diag,Matrix.mul_apply,Fin.sum_univ_succ]
  · norm_num [score,solution,covariance,sym,Matrix.trace,Matrix.diag,Matrix.mul_apply,Fin.sum_univ_succ]

theorem every_pure_below (v : Fin 3 → ℝ) (p : M3) (hp : p.IsSymm)
    (unit : v 0^2+v 1^2+v 2^2=1)
    (lyap : system*p+p*systemᵀ = - Matrix.vecMulVec v v) :
    score p (Matrix.vecMulVec v v) ≤ 19/30 := by
  have symmetric (i j : Fin 3) : p j i = p i j :=
    congrFun (congrFun hp i) j
  have h10 := symmetric 0 1
  have h20 := symmetric 0 2
  have h21 := symmetric 1 2
  have entries (i j : Fin 3) := congrFun (congrFun lyap i) j
  have e0 := entries 0 0
  have e1 := entries 1 1
  have e2 := entries 2 2
  have e3 := entries 0 1
  have e4 := entries 0 2
  have e5 := entries 1 2

  simp [system,Matrix.mul_apply,Matrix.vecMulVec,Matrix.vecMul,dotProduct,
    Matrix.transpose_apply,Fin.sum_univ_succ,h10,h20,h21]
    at e0 e1 e2 e3 e4 e5
  have h := pure_bound (v 0) (v 1) (v 2) (p 0 0) (p 1 1) (p 2 2)
    (p 0 1) (p 0 2) (p 1 2) unit (by linarith [e0]) (by linarith [e1])
      (by linarith [e2]) (by linarith [e3]) (by linarith [e4]) (by linarith [e5])
  simp [score, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.vecMulVec,Fin.sum_univ_succ,
    h10,h20,h21]
  linarith only [h]

#print axioms mixed_witness
#print axioms every_pure_below

end
end MixedLyapunov
