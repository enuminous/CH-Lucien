# CH-AUDIT-001 — Circulation Haarness: Full Technical Audit

**Date:** 2026-12-17  
**Subject:** Circulation Haarness / Dragon Math Lean 4 submissions  
**Author attribution in supplied documents:** Baptiste V. Lavictoire, `@Master4lVl`  
**Review scope:** Four supplied PDFs:
- `Dragon_Math_Code_Lean_Complet.pdf`
- `Les_theoremes_0_gate_de_lavictoire.pdf`
- `Circulation_Haarness_Model.pdf`
- `Circulation_Haarness_Lean_Complet.pdf`

**Overall disposition: AMBER.** The core multiplicative gate construction is mathematically straightforward and several conditional algebraic properties are plausible and locally checkable. However, the supplied files do not establish a reproducible Lean build, do not establish that the two code listings are one consistent version, contain overstatements about the alpha correspondence, and do not implement the quantum structures proposed in the accompanying message.

---

## 1. Executive assessment

Circulation Haarness is best understood, on the evidence supplied, as a **multiplicative scoring / admissibility index with hard veto gates and clipped component factors**. Its strongest present property is simple and useful:

\[
G_\chi=\prod_{j=1}^{6}\chi_j,\qquad
G_\chi=0\Longrightarrow H=0.
\]

If each \(\chi_j\) is binary, the combined gate is binary. If each is merely nonnegative real-valued, the product is nonnegative but is not necessarily binary. The shorter Lean listing proves the zero-gate and non-negativity properties under explicit assumptions; the longer listing proves related facts for a different and substantially expanded expression called `G_prime`.

The package should not yet be described as a verified quantum model, a derivation of the fine-structure constant, a normalized probability, or a fully independently reproduced Lean development.

### Disposition by domain

| Domain | Disposition | Reason |
|---|---|---|
| Multiplicative veto algebra | SUPPORTED CONDITIONALLY | Product-zero implication is elementary and represented by Lean theorem statements. |
| Binary gate semantics | SUPPORTED IN LONG LISTING | Requires each gate to be exactly 0 or 1; the data structure itself does not enforce this. |
| Component bounds | SUPPORTED FOR CLIPPED FACTORS | Clipping gives `[0,1]`; it does not bound every factor or the whole score. |
| Overall non-negativity | CONDITIONAL | Requires sign assumptions on all free factors and gates. |
| Overall upper bound | NOT ESTABLISHED | `S_hat` is unbounded above; no global `H ≤ 1` theorem is supplied. |
| Alpha construction | NUMERICAL CORRESPONDENCE ONLY | Arithmetic expression is defined; numerical discrepancy and derivation obligations are discussed below. |
| Lean reproducibility | UNRESOLVED | No canonical repository/commit, toolchain lock, or build receipt supplied. |
| Quantum correspondence | NOT IMPLEMENTED | No quantum state space, unitary, Hamiltonian, channel, Ω amplitude or braid representation appears in the supplied files. |
| Physical validation | NOT ESTABLISHED | No physical experiment, calibrated measurement, or discriminating prediction supplied. |

---

## 2. Source inventory and version reconciliation

The four PDFs do not constitute a single unambiguous source release.

### A. `Circulation_Haarness_Lean_Complet.pdf`

This is the shorter three-page listing. It defines:

- `State` with time, coherence and other scalar fields;
- `clip01`;
- `Gamma`, `sigmaFactor`, `rho`, `B_hat`, `Phi_tilde`, `S_hat`;
- six-gate product `gateCirculation`;
- `equilibriumFactors`;
- `Z_23`, `alphaBare`, `alphaFactor`;
- `CirculationHaarness`;
- `circulation_zero`, `CirculationHaarness_nonneg`, and `dragon_137`.

The document says Lean 4.37+ and includes imports for exponential, square root and tactics. Its displayed proof of `CirculationHaarness_nonneg` appears to place the `have hα` tactic after an `exact` tactic has already closed the `hEq` goal, at the same tactic-block indentation. If the PDF indentation faithfully represents the source, this is a likely proof-script error. It must be checked against the canonical `.lean` file rather than silently repaired.

### B. `Circulation_Haarness_Model.pdf`

This is a prose summary of the shorter model. It describes the same six gates and the 2–3 arithmetic expression. It also describes the alpha factor as approximately 137.036 before normalization by 137.

### C. `Dragon_Math_Code_Lean_Complet.pdf`

This is a different, longer model. It defines a larger `State`, including additional variables and three exponent parameters. Its output is `G_prime`, not `CirculationHaarness`. It includes complex-valued terms in `P_hat`, additional factors (`Z_hat_prime`, `Psi_S`, `A`, `A_hat`, `DM_tilde`, `H_tilde_prime`), and further theorems about binary gates and logarithmic normalization.

The source extraction shows glyph substitution for the real type and complex norm delimiters. The code is therefore transcribed with explicit editorial assumptions in `src/DragonMath_GPrime_reconstructed.lean`. A suspicious line in `G_prime_nonneg` uses `Nat.cast_nonneg _` to establish non-negativity of a value apparently typed as a real product of six real gates. If `gates s : ℝ`, that tactic does not establish the required real inequality and is likely a type mismatch. The original source must settle this.

### D. `Les_theoremes_0_gate_de_lavictoire.pdf`

This theorem summary describes the longer gate system and its modular lemmas. It is a claim summary, not an independent build log.

### Version conclusion

The short and long code listings must be treated as **two related but distinct model versions** until the author supplies a canonical repository and commit history. Do not combine their theorem lists into one release claim.

---

## 3. Mathematical review of the short Circulation Haarness model

The short listing defines:

\[
\operatorname{clip01}(x)=\max(0,\min(1,x)).
\]

This definition does guarantee:

\[
0\leq \operatorname{clip01}(x)\leq1
\]

for every real \(x\). The result follows from the order properties of `min` and `max`; it does not require any assumption about the input.

### 3.1 Gamma

The model defines:

\[
x=\operatorname{clip01}\left(
\frac{C-0.987+0.01}{0.01}
\right),\qquad
\Gamma=x^2(3-2x).
\]

For \(x\in[0,1]\), the smoothstep satisfies:

\[
0\leq x^2(3-2x)\leq1.
\]

The upper bound follows from:

\[
1-x^2(3-2x)=(1-x)^2(1+2x)\geq0.
\]

**Finding:** the bound is mathematically sound. It is a bound on a deliberately clipped transition function, not evidence that the underlying physical coherence variable is intrinsically bounded.

### 3.2 sigmaFactor

\[
\sigma=\operatorname{clip01}\left(
\frac{3\phi_t\phi_{dd}v_{oy}}
{\left(1+\frac{y_++y_-}{1+\eta_E}\right)\max(AM,1)}
\right).
\]

The `[0,1]` bound follows immediately from clipping, regardless of the signs or interpretation of the numerator and denominator. The formula itself still needs domain conditions if its intermediate denominator is intended to have physical meaning. In particular, `1 + eta_E` must not be zero; `max AM 1` is positive, but it does not protect the other denominator factor from zero.

**Finding:** range theorem supported by construction; semantic validity and denominator-domain interpretation require additional assumptions.

### 3.3 rho

\[
\rho(t)=1-e^{-0.05t}.
\]

For \(t\geq0\):

\[
0\leq\rho(t)<1.
\]

It is monotonic increasing, with:

\[
\rho(0)=0,\qquad \lim_{t\to\infty}\rho(t)=1,
\qquad \rho'(t)=0.05e^{-0.05t}>0.
\]

The time constant is \(\tau=20\) in the units of `t`.

**Finding:** this is exponential saturation, not a damped oscillation. It does not oscillate and it is not, by itself, a quantum decoherence model.

### 3.4 B_hat, Phi_tilde, S_hat

`B_hat` and `Phi_tilde` are clipped, so their bounds are automatic. `S_hat = exp(eta_plus + eta_minus - 8)` is strictly positive but unbounded above as its inputs increase.

Consequently, the model's bounded component factors do **not** imply that the global index is bounded by one.

### 3.5 Six χ gates

\[
G_\chi=\chi_L\chi_\Delta\chi_W
\chi_{TL+}\chi_{93+}\chi_{\mathrm{core}}.
\]

For real-valued gates:

- If any gate is zero, the product is zero.
- If all gates are strictly positive, the product is strictly positive.
- If the product is nonzero, every gate is nonzero.
- If each gate is in `{0,1}`, the product is in `{0,1}`.
- If gates are only constrained to be nonnegative, the product is nonnegative, but may be any nonnegative real number.

**Important implementation gap:** the `State` structure stores gate fields as real numbers; it does not enforce binary values. `binary_gates` is a separate proposition in the longer listing. Any safety-critical use must enforce gate domains at the boundary, not rely on a theorem whose binary premise callers may omit.

### 3.6 Global score

\[
H(s)=
\begin{cases}
0,&G_\chi(s)=0,\\
G_\chi(s)S_{\hat{}}(s)E(s)\alpha_{\mathrm{factor}},&\text{otherwise}.
\end{cases}
\]

Because the product itself is zero whenever a gate is zero, the conditional is algebraically redundant for ordinary real multiplication. It can still make the fail-safe intent explicit in code. It does not prove that the full software system is fail-safe: the downstream consumer must actually use this output as a hard interlock, reject stale or malformed state, and fail closed on missing data, exceptions, NaNs, infinities, or untrusted gate inputs.

**Finding:** mathematical veto property is simple and useful. Operational fail-safe behavior is not established by the theorem alone.

---

## 4. The alpha-like arithmetic construction

The supplied model defines:

\[
Z_{23}=79+48\sqrt2+42\sqrt3+3\sqrt6
\]

\[
\alpha_{\mathrm{bare}}=\frac{31104}{Z_{23}},
\qquad
\alpha_{\mathrm{factor}}=\frac{\alpha_{\mathrm{bare}}}{137}.
\]

Independent evaluation of the expression gives approximately:

\[
Z_{23}\approx226.97685414015095
\]

\[
\alpha_{\mathrm{bare}}\approx137.03599918956616
\]

\[
\alpha_{\mathrm{factor}}\approx1.00026276780705.
\]

This is close numerically to the inverse fine-structure constant, but several important distinctions follow.

1. The short listing does not contain a Lean theorem proving the numerical approximation to a specified precision.
2. The arithmetic expression is a definition; the Lean proof of non-negativity of `alphaFactor` does not prove its physical identity with the inverse fine-structure constant.
3. Dividing by 137 produces a normalization factor approximately `1.0002628`, not exactly one.
4. The model's `alphaFactor` is a multiplier near one. It is not the fine-structure constant \(\alpha\approx0.007297\).
5. The supplied prose says the discrepancy from the reference is of order \(10^{-11}\). That precision claim is not supported by the displayed expression and requires correction or a more precise source value and calculation.
6. No derivation is supplied for the coefficients 79, 48, 42, 3, or numerator 31104, nor for why the primes 2 and 3 should determine electromagnetic coupling.

**Finding:** record as an arithmetic numerical correspondence and a conjectural construction. Do not describe it as a derivation of the fine-structure constant.

### Required alpha follow-up

- Publish the derivation of `Z_23` and 31104 from prior definitions, without fitting to the target constant.
- Specify exact versus floating-point evaluation and a reproducible precision bound.
- Compare against the current recommended CODATA value with uncertainty.
- Explain why the construction is dimensionless and why the normalization is physically meaningful.
- Test nearby alternative coefficients / partitions to assess selection bias.
- Freeze the construction before comparing it to updated measured values.

---

## 5. Review of the longer G_prime model

The longer code is not just an extended version of the short model. It defines:

\[
G'(s)=
\begin{cases}
0,&G_\chi(s)=0,\\
G_\chi(s)\,S_{\hat{}}(s)\,
\left(\prod_j f_j(s)\right)
\left(\tilde\Phi^{\kappa_\Phi}
\tilde{DM}^{\kappa_{DM}}
\tilde H^{\kappa_{heart}}\right),&\text{otherwise}.
\end{cases}
\]

Its factor list contains `Gamma`, `sigmaFactor`, `rho`, `P_hat`, `B_hat`, `Z_hat_prime`, `Psi_S`, `A`, and `A_hat`.

### 5.1 Positivity theorem

`G_prime_nonneg` explicitly assumes non-negativity for `P_hat`, `Z_hat_prime`, `Psi_S`, `A`, `A_hat`, `DM_tilde`, `H_tilde_prime`, and nonnegative exponents, in addition to nonnegative time and the clipped-factor bounds.

This is a conditional theorem. It does not prove those sign conditions from the state structure. The theorem summary should present all assumptions alongside the result.

The reconstructed listing flags a likely issue: the source's `Nat.cast_nonneg _` line appears inconsistent with `gates` being a real product. Canonical source and actual Lean compilation are required.

### 5.2 Normalized upper bound

The theorem `normalized_power_bound` assumes:

\[
0<G'(s),\qquad \log G'(s)\leq0
\]

and proves \(G'(s)\leq1\).

This is correct, but the logarithmic condition is equivalent to the desired upper bound for positive `G_prime`. It is not a derivation of a global normalization mechanism from the model's factor definitions.

### 5.3 Binary gate theorem

The binary gate theorem is valid as a simple product property under the explicit binary premise. The state structure itself still permits arbitrary real gate values.

### 5.4 Unused or weakly connected variables

The longer `State` includes numerous fields. Some appear in the formula, some only in subexpressions, and others may not affect the final output. A complete semantic specification should map every field to:
- its units;
- allowed domain;
- source or measurement;
- role in the model;
- uncertainty and missing-data behavior;
- whether it is independently observable or derived.

A large parameter structure is not itself a validated physical state space.

---

## 6. Quantum correspondence audit

The four supplied PDFs do not implement the quantum structures described in the accompanying proposal.

### χ as a quantum gate

The scalar map \(x\mapsto\chi x\) with \(\chi=0\) maps every input to zero. It is not a unitary operator and does not preserve quantum information.

A possible valid direction is to use χ as a classical authorization predicate controlling whether a quantum operation may be invoked, or to model a measurement / erasure / reset channel with explicit environment and state update. Those are distinct constructions and must not be conflated.

### EnergyFactor as phase or decoherence

The supplied \(\rho(t)=1-e^{-0.05t}\) is real, monotonic and asymptotically saturating. It is neither \(e^{i\theta(t)}\) nor an open-system quantum channel. A quantum-dynamical extension would need a complex Hilbert space, Hermitian Hamiltonian for closed evolution, or a completely positive trace-preserving map / Lindblad generator for open evolution.

### 93/39 as hyperbolic geometry

The number \(|\ln(93/39)|\) is a logarithmic ratio. The supplied Lean files do not define a Poincaré metric, geodesic distance, curvature, boundary, or topological invariant. No AdS/CFT or holographic correspondence is established.

### Alpha

A numerical match to the inverse fine-structure constant does not establish electromagnetic coupling. A physical derivation must produce the correct dimensionless parameter from a specified theory and yield independent predictions.

### Space groups and anyonic braiding

The supplied PDFs contain modular arithmetic identities, not a space-group presentation or braid group representation. A crystal space group and an anyonic braid representation are different mathematical objects. The latter requires explicit generators, relations, state space and operator action, including noncommutation where appropriate.

### Ω as a probability amplitude

No Ω definition appears in the supplied four documents. There is no state space, amplitude composition rule, normalization, Born rule, interference calculation, or path-integral measure.

**Quantum disposition:** NOT IMPLEMENTED / NOT ESTABLISHED. Preserve as a separate proposed research programme; do not incorporate quantum claims into the current model's validated scope.

---

## 7. Safety and engineering suitability

The model's veto pattern is promising for scoring and governance, but the phrase “fail-safe” needs an operational safety case before use in production.

Required engineering controls:

1. **Typed gate domain:** use a finite type (`Bool` or an explicit inductive gate state) for binary gates, rather than unconstrained `ℝ`.
2. **Unknown is not pass:** missing, stale, malformed, contradictory or unverified gate evidence must block the output.
3. **Fail-closed boundary:** exceptions, NaN, infinity, overflow and invalid denominator conditions must produce a blocked / unresolved result.
4. **Independent authorization:** no single untrusted input may set all six gates.
5. **Provenance:** every gate needs source, timestamp, evidence hash, reviewer and expiry.
6. **Monotonicity / sensitivity:** determine how changes in each factor affect the score; test whether a lower-quality input can ever increase it.
7. **No score substitution:** a high aggregate score must never override a failed hard gate.
8. **Versioned policy:** changes to gates, thresholds, factor equations or state semantics require a new protocol version and review.
9. **Adversarial tests:** test spoofed gate values, stale evidence, partial updates, contradictory sources, numerical edge cases, and compromised gate authority.
10. **Human accountability:** define who may authorize, revoke, appeal, and restore operation.

Until these controls are implemented and tested, the model is a formal scoring prototype, not a certified safety interlock.

---

## 8. Prioritized remediation

### P0 — Establish the canonical artifact

- Obtain the canonical Git repository and immutable commit for each code listing.
- Supply `lean-toolchain`, `lakefile.lean` / `lakefile.toml`, `lake-manifest.json`, and CI workflow.
- Identify which code version is authoritative.
- Reconcile theorem names and formulas across PDFs and source.

### P1 — Reproduce the formal claims

- Build both source versions in clean environments.
- Run `#print axioms` for every advertised theorem.
- Record Lean / Mathlib versions and exact CI logs.
- Resolve the likely `Nat.cast_nonneg` mismatch in the longer listing.
- Resolve the likely tactic ordering / indentation issue in the shorter listing.
- Add tests for zero gates, one zero gate at a time, binary gates, fractional gates, negative gates, and invalid inputs.

### P2 — Strengthen model semantics

- Specify every variable's domain, units and provenance.
- Decide whether gates are Boolean or nonnegative real weights.
- Bound or intentionally leave unbounded `S_hat`.
- State whether the output is a score, probability, confidence, utility, or authorization flag. It cannot silently serve all roles.
- Define missing and contradictory evidence behavior.

### P3 — Audit the alpha construction

- Correct the precision statement.
- Publish the exact derivation of the coefficients.
- Provide independent high-precision computation.
- Test sensitivity to alternative constructions.
- Keep the result labeled as a hypothesis until derived and independently reviewed.

### P4 — Separate quantum extension

- Define Ω, Hilbert space, observables, and evolution.
- Decide between unitary dynamics and open-system channels.
- Define the χ role as authorization, measurement, or channel—not a unitary zero gate.
- Specify space-group and braid-group representations separately.
- Produce a falsifiable prediction not already built into the construction.

---

## 9. Final disposition

**CH-AUDIT-001: AMBER — advance the formal fail-safe core to reproducibility and engineering review; hold alpha derivation and quantum correspondence as unresolved research hypotheses.**

The strongest result is the multiplicative veto structure and its conditional algebraic properties. That is useful independently of any quantum interpretation.

The most important correction is that the uploaded code does not yet establish the broader claims made in the proposal. In particular, the alpha construction is not a demonstrated physical derivation; the time factor is monotonic rather than oscillatory; χ=0 is an annihilating scalar operation rather than a quantum identity gate; and Ω, braiding and space-group representations are absent from the supplied formalization.

The correct next step is not to reject the project or promote it prematurely. It is to obtain the canonical source, reproduce the Lean proofs, repair the version inconsistencies, and then test the alpha and quantum hypotheses independently.

---

## 10. Attribution

The supplied documents identify Baptiste V. Lavictoire (`@Master4lVl`) as author. This audit examines those supplied materials. It does not claim authorship of the underlying model, endorsement by the author, external peer review, or physical validation.
