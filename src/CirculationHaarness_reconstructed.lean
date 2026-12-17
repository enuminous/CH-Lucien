-- Reconstructed from supplied PDF Circulation_Haarness_Lean_Complet.pdf.
-- Editorial assumption: glyph ■ represents ℝ. Not canonical source; not compiled.
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic
open Real
noncomputable section
structure State where
  t C y_plus y_minus voy phi_t phi_dd AM eta_E phi_F phi_C ell eta_plus eta_minus : ℝ
  chi_L chi_Delta chi_W chi_TL_plus chi_93_plus chi_core : ℝ
def clip01 (x : ℝ) : ℝ := max 0 (min 1 x)
lemma clip01_bounds (x : ℝ) : 0 ≤ clip01 x ∧ clip01 x ≤ 1 := by
  unfold clip01
  constructor
  · exact le_max_left 0 _
  · apply max_le
    · exact zero_le_one
    · exact min_le_left 1 x
def Gamma (s : State) : ℝ :=
  let x := clip01 ((s.C - 987/1000 + 1/100)/(1/100))
  x^2*(3-2*x)
theorem Gamma_bounds (s : State) : 0 ≤ Gamma s ∧ Gamma s ≤ 1 := by
  unfold Gamma
  let x := clip01 ((s.C - 987/1000 + 1/100)/(1/100))
  have hx : 0 ≤ x ∧ x ≤ 1 := clip01_bounds _
  have hn : 0 ≤ 3-2*x := by linarith [hx.1,hx.2]
  constructor
  · exact mul_nonneg (sq_nonneg x) hn
  · have hid : 1-x^2*(3-2*x)=(1-x)^2*(1+2*x) := by ring
    rw [← sub_nonneg, hid]
    exact mul_nonneg (sq_nonneg (1-x)) (by linarith [hx.1])
def sigmaFactor (s : State) : ℝ :=
  clip01 (3*s.phi_t*s.phi_dd*s.voy /
    ((1+(s.y_plus+s.y_minus)/(1+s.eta_E))*max s.AM 1))
theorem sigmaFactor_bounds (s : State) : 0 ≤ sigmaFactor s ∧ sigmaFactor s ≤ 1 := by
  unfold sigmaFactor
  exact clip01_bounds _
def rho (s : State) : ℝ := 1-Real.exp (-(5/100)*s.t)
theorem rho_bounds (s : State) (ht : 0 ≤ s.t) : 0 ≤ rho s ∧ rho s < 1 := by
  unfold rho
  constructor
  · have h : Real.exp (-(5/100)*s.t) ≤ 1 :=
      Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg (by norm_num) ht)
    linarith
  · exact sub_lt_self 1 (Real.exp_pos _)
def B_hat (s : State) : ℝ := clip01 (s.phi_F*s.phi_C*s.ell)
def Phi_tilde (s : State) : ℝ := clip01 (Gamma s*Real.exp (-1e-12))
def S_hat (s : State) : ℝ := Real.exp (s.eta_plus+s.eta_minus-8)
def gateCirculation (s : State) : ℝ :=
  s.chi_L*s.chi_Delta*s.chi_W*s.chi_TL_plus*s.chi_93_plus*s.chi_core
def equilibriumFactors (s : State) : ℝ :=
  Gamma s*sigmaFactor s*rho s*B_hat s*Phi_tilde s
def Z_23 : ℝ := 79+48*Real.sqrt 2+42*Real.sqrt 3+3*Real.sqrt 6
def alphaBare : ℝ := 31104/Z_23
def alphaFactor : ℝ := alphaBare/137
def CirculationHaarness (s : State) : ℝ :=
  if gateCirculation s=0 then 0
  else gateCirculation s*S_hat s*equilibriumFactors s*alphaFactor
theorem circulation_zero (s : State) (h : gateCirculation s=0) :
    CirculationHaarness s=0 := by
  unfold CirculationHaarness
  simp [h]
theorem CirculationHaarness_nonneg (s : State)
    (ht : 0≤s.t) (hL : 0≤s.chi_L) (hD : 0≤s.chi_Delta)
    (hW : 0≤s.chi_W) (hTL : 0≤s.chi_TL_plus)
    (h93 : 0≤s.chi_93_plus) (hCore : 0≤s.chi_core) :
    0≤CirculationHaarness s := by
  unfold CirculationHaarness
  by_cases hz : gateCirculation s=0
  · simp [hz]
  · simp [hz]
    have hG : 0≤gateCirculation s := by
      unfold gateCirculation
      positivity
    have hS : 0≤S_hat s := Real.exp_nonneg _
    have hE : 0≤equilibriumFactors s := by
      unfold equilibriumFactors
      positivity
    have hA : 0≤alphaFactor := by
      unfold alphaFactor alphaBare Z_23
      positivity
    exact mul_nonneg (mul_nonneg (mul_nonneg hG hS) hE) hA
lemma dragon_137 : (144:ℝ)-7=137 ∧ (93:ℝ)+44=137 := by norm_num
end
