-- Reconstructed from supplied PDF Dragon_Math_Code_Lean_Complet.pdf.
-- Editorial assumptions: ■ denotes ℝ and ■term■ denotes ‖term‖.
-- Not canonical source; not compiled. See AUDIT.md for likely source issues.
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic
open Real Complex
noncomputable section
structure State where
  t C Q y_plus y_minus voy phi_t phi_dd AM eta_E a_P I_amp S : ℝ
  phi_T phi_A arg_d phi_F phi_C ell eta_ch eta_eg eta_sep Delta_tau : ℝ
  a gamma gamma_f b A_avg eta_plus eta_minus Fix_AAP Fix_ADeltaP : ℝ
  M E D3 Bal QL : ℝ
  chi_L chi_Delta chi_W chi_TL_plus chi_93_plus chi_core : ℝ
  kappa_Phi kappa_DM kappa_heart : ℝ
def clip01 (x : ℝ) : ℝ := max 0 (min 1 x)
lemma clip01_bounds (x : ℝ) : 0 ≤ clip01 x ∧ clip01 x ≤ 1 := by
  unfold clip01
  constructor
  · exact le_max_left 0 _
  · apply max_le
    · exact zero_le_one
    · exact min_le_left 1 x
def Gamma (s : State) : ℝ :=
  let x := clip01 ((s.C-987/1000+1/100)/(1/100))
  x^2*(3-2*x)
lemma smoothstep_bounds (x : ℝ) (hx : 0≤x ∧ x≤1) :
    0≤x^2*(3-2*x) ∧ x^2*(3-2*x)≤1 := by
  constructor
  · exact mul_nonneg (sq_nonneg x) (by linarith [hx])
  · have hid : 1-x^2*(3-2*x)=(1-x)^2*(1+2*x) := by ring
    rw [← sub_nonneg, hid]
    exact mul_nonneg (sq_nonneg _) (by linarith [hx])
theorem Gamma_bounds (s : State) : 0≤Gamma s ∧ Gamma s≤1 := by
  unfold Gamma
  exact smoothstep_bounds _ (clip01_bounds _)
def sigmaFactor (s : State) : ℝ :=
  let num := 3*s.phi_t*s.phi_dd*s.voy
  let den := (1+(s.y_plus+s.y_minus)/(1+s.eta_E))*max s.AM 1
  clip01 (num/den)
theorem sigmaFactor_bounds (s : State) : 0≤sigmaFactor s ∧ sigmaFactor s≤1 := by
  unfold sigmaFactor
  exact clip01_bounds _
def P_hat (s : State) : ℝ :=
  let f_S : ℝ := 783/100
  let term : ℂ :=
    Complex.exp (I*(2*π*f_S*s.t+s.phi_T)) +
    s.a_P*Complex.exp (I*s.phi_A) +
    (s.I_amp:ℂ)*Complex.exp (-s.S)*Complex.exp (I*s.arg_d)
  ‖term‖/27
def rho (s : State) : ℝ := 1-Real.exp (-(5/100)*s.t)
theorem rho_bounds (s : State) (ht : 0≤s.t) : 0≤rho s ∧ rho s<1 := by
  unfold rho
  constructor
  · have h : Real.exp (-(5/100)*s.t)≤1 :=
      Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg (by norm_num) ht)
    linarith
  · linarith [Real.exp_pos (-(5/100)*s.t)]
def B_hat (s : State) : ℝ :=
  let a_Tz : ℝ := 26/100
  let num := s.phi_F*s.phi_C*s.ell*(1+a_Tz*Real.cos (2*π*s.Delta_tau/260))
  let den := (1+s.eta_ch+s.eta_eg+s.eta_sep)*(1+a_Tz)
  clip01 (num/den)
theorem B_hat_bounds (s : State) : 0≤B_hat s ∧ B_hat s≤1 := by
  unfold B_hat
  exact clip01_bounds _
def Z_hat_prime (s : State) : ℝ :=
  let a_ref : ℝ := 1/10^6
  |Real.cos (π*(528-477/10)*s.t)|*(a_ref/s.a)^3
def Psi_S (s : State) : ℝ := s.gamma*s.gamma_f/(1+s.b)
def A (s : State) : ℝ := s.A_avg
def A_hat (s : State) : ℝ :=
  (135/100)/(1+(35/100)*Real.tanh ((s.Q-800)/400))
def Phi_tilde (s : State) : ℝ :=
  let Phi_max := (112/100)*(231/100)
  clip01 (Gamma s*Real.exp (-1/10^12)/Phi_max)
theorem Phi_tilde_bounds (s : State) : 0≤Phi_tilde s ∧ Phi_tilde s≤1 := by
  unfold Phi_tilde
  exact clip01_bounds _
def DM_tilde (s : State) : ℝ :=
  s.Fix_AAP*s.Fix_ADeltaP/(1+s.M+s.E+s.D3)
def H_tilde_prime (s : State) : ℝ := s.Bal*s.QL
def S_hat (s : State) : ℝ := Real.exp (s.eta_plus+s.eta_minus-8)
def gates (s : State) : ℝ :=
  s.chi_L*s.chi_Delta*s.chi_W*s.chi_TL_plus*s.chi_93_plus*s.chi_core
def G_prime (s : State) : ℝ :=
  if gates s=0 then 0 else
    let factors : List ℝ :=
      [Gamma s,sigmaFactor s,rho s,P_hat s,B_hat s,
       Z_hat_prime s,Psi_S s,A s,A_hat s]
    let prod := factors.foldl (·*·) 1
    let weighted :=
      (Phi_tilde s)^s.kappa_Phi*
      (DM_tilde s)^s.kappa_DM*
      (H_tilde_prime s)^s.kappa_heart
    gates s*S_hat s*prod*weighted
theorem gate_zero (s : State) (h : gates s=0) : G_prime s=0 := by
  unfold G_prime
  simp [h]
theorem gate_one_zero (s : State)
    (h : s.chi_L=0 ∨ s.chi_Delta=0 ∨ s.chi_W=0 ∨
         s.chi_TL_plus=0 ∨ s.chi_93_plus=0 ∨ s.chi_core=0) :
    gates s=0 := by
  unfold gates
  rcases h with h|h|h|h|h|h <;> simp [h]
theorem gate_positive (s : State)
    (hL : 0<s.chi_L) (hD : 0<s.chi_Delta) (hW : 0<s.chi_W)
    (hTL : 0<s.chi_TL_plus) (h93 : 0<s.chi_93_plus)
    (hCore : 0<s.chi_core) : 0<gates s := by
  unfold gates
  positivity
theorem gate_nonzero (s : State) (h : gates s≠0) :
    s.chi_L≠0 ∧ s.chi_Delta≠0 ∧ s.chi_W≠0 ∧
    s.chi_TL_plus≠0 ∧ s.chi_93_plus≠0 ∧ s.chi_core≠0 := by
  unfold gates at h
  simp [mul_eq_zero] at h
  tauto
def binary_gates (s : State) : Prop :=
  (s.chi_L=0 ∨ s.chi_L=1) ∧ (s.chi_Delta=0 ∨ s.chi_Delta=1) ∧
  (s.chi_W=0 ∨ s.chi_W=1) ∧ (s.chi_TL_plus=0 ∨ s.chi_TL_plus=1) ∧
  (s.chi_93_plus=0 ∨ s.chi_93_plus=1) ∧ (s.chi_core=0 ∨ s.chi_core=1)
theorem binary_gates_implies_combined (s : State) (h : binary_gates s) :
    gates s=0 ∨ gates s=1 := by
  unfold binary_gates gates at *
  rcases h with ⟨hL,hD,hW,hTL,h93,hCore⟩
  rcases hL with hL|hL <;> rcases hD with hD|hD <;>
  rcases hW with hW|hW <;> rcases hTL with hTL|hTL <;>
  rcases h93 with h93|h93 <;> rcases hCore with hCore|hCore <;>
  simp [hL,hD,hW,hTL,h93,hCore]
theorem normalized_power_bound (s : State)
    (hp : 0<G_prime s) (hl : Real.log (G_prime s)≤0) :
    G_prime s≤1 := by
  have he : Real.exp (Real.log (G_prime s))=G_prime s := Real.exp_log hp
  have hm : Real.exp (Real.log (G_prime s))≤Real.exp 0 :=
    Real.exp_le_exp.mpr hl
  rw [he,Real.exp_zero] at hm
  exact hm
def alpha : ℝ := 1/137
def alpha_hypothesis : ℝ := 1/((144:ℝ)-7)
lemma alpha_hypothesis_eq : alpha_hypothesis=1/137 := by
  unfold alpha_hypothesis
  norm_num
lemma alpha_hypothesis_via_93 :
    alpha_hypothesis=1/((93:ℝ)+44) := by
  unfold alpha_hypothesis
  norm_num
def alpha_dm (s : State) : ℝ := alpha_hypothesis*Gamma s*sigmaFactor s
-- Source listing used Nat.cast_nonneg for the real-valued gate product.
-- This reconstruction uses explicit nonnegative real gate reasoning instead.
theorem G_prime_nonneg (s : State)
    (ht : 0≤s.t) (hP : 0≤P_hat s) (hZ : 0≤Z_hat_prime s)
    (hPsi : 0≤Psi_S s) (hA : 0≤A s) (hAhat : 0≤A_hat s)
    (hDM : 0≤DM_tilde s) (hH : 0≤H_tilde_prime s)
    (_kp : 0≤s.kappa_Phi) (_kd : 0≤s.kappa_DM)
    (_kh : 0≤s.kappa_heart) : 0≤G_prime s := by
  unfold G_prime
  split_ifs with hz
  · exact le_rfl
  · have hG : 0≤gates s := by
      unfold gates
      positivity
    have hS : 0≤S_hat s := Real.exp_nonneg _
    have hFactors : 0≤Gamma s*sigmaFactor s*rho s*P_hat s*
        B_hat s*Z_hat_prime s*Psi_S s*A s*A_hat s := by
      positivity
    have hWeights : 0≤(Phi_tilde s)^s.kappa_Phi*
        (DM_tilde s)^s.kappa_DM*(H_tilde_prime s)^s.kappa_heart := by
      positivity
    exact mul_nonneg (mul_nonneg (mul_nonneg hG hS) hFactors) hWeights
end
