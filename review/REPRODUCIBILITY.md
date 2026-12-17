# Reproducibility and Acceptance Protocol

## Current state

No build has been run as part of CH-AUDIT-001. The audit environment did not have `lean` or `lake` available. The PDFs are not a substitute for canonical source files.

## Required intake

Obtain from the author:
- canonical repository URL;
- immutable commit SHA for the short model;
- immutable commit SHA for the long `G_prime` model;
- `lean-toolchain`;
- `lakefile.lean` or `lakefile.toml`;
- `lake-manifest.json`;
- exact source `.lean` files;
- CI workflow and successful run URL;
- intended semantics and units for every state field.

## Clean build procedure

For each canonical source version, in a fresh checkout:

```sh
lean --version
lake --version
lake update
lake build
```

Do not run `lake update` against an existing frozen manifest unless the author explicitly intends dependency changes. For strict reproduction, use the committed manifest and a clean environment.

Then run:
```sh
grep -RInE 'sorry|admit|axiom|unsafe|opaque' .
```

This grep is only a screening aid, not a proof audit. Inspect every match. For each advertised theorem, add a Lean file that imports the declaration and runs:
```lean
#print axioms theoremName
#print theoremName
```

Record:
- commit SHA;
- Lean version;
- Mathlib revision;
- build command;
- exit code;
- CI run;
- theorem axiom output;
- test output.

## Acceptance tests

### Gate algebra
- each of six gates set to zero individually;
- all gates equal one;
- all gates fractional and positive;
- negative gate values;
- NaN / infinity at implementation boundary;
- missing / stale / contradictory evidence;
- partial state update.

### Factor behavior
- boundary tests for clip01;
- Gamma at C ≤ 0.987, C=0.992, C≥0.997;
- rho at t=0, t=20, large t and negative t;
- denominator edge cases for sigmaFactor;
- S_hat very large and very small;
- alphaFactor exact/high-precision value.

### Score semantics
- prove or explicitly reject a global upper bound;
- monotonicity / non-monotonicity in every input;
- distinguish score from probability and authorization;
- prove that aggregate score never overrides a hard gate.

## Release gate

No `PASS — independently reproduced` label until:
1. canonical source is pinned;
2. clean Lean build succeeds;
3. advertised theorem declarations compile;
4. axiom audit is inspected;
5. numerical claims reproduce;
6. independent reviewer records the exact scope and limitations.
