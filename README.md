# lean-einstein-vlasov

[![Lean](https://github.com/richardsondx/lean-einstein-vlasov/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-einstein-vlasov/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


The Einstein-Vlasov system in Lean: general relativity coupled to a collisionless gas on the mass shell. The library states the Einstein-Vlasov Buchdahl-bound problem class, Commons PC-000025 and PC-000026, and the Rein-Rendall small data global existence theorem. It proves the mass shell algebra, the first energy density bounds, and the surface redshift identity. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of recorded numbers: mass shell points and static spherical bodies. It builds on no floor repo. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: Vlasov 0 files in Physlib, 0 in Mathlib. Einstein-Vlasov 0 and 0. Mass shell 0 and 0. Buchdahl 0 and 0. Rendall 0 and 0.

## What Lean has checked

Fourteen named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `energy_sq` in [lean/EinsteinVlasov.lean](lean/EinsteinVlasov.lean): the mass shell identity, E^2 = |p|^2 + m^2.
- `energy_nonneg` in [lean/EinsteinVlasov.lean](lean/EinsteinVlasov.lean): the energy of a shell particle is nonnegative.
- `mass_le_energy` in [lean/EinsteinVlasov.lean](lean/EinsteinVlasov.lean): the energy dominates the rest mass, m <= E.
- `momentum_le_energy` in [lean/EinsteinVlasov.lean](lean/EinsteinVlasov.lean): the energy dominates the momentum, |p| <= E.
- `energy_of_massless` in [lean/EinsteinVlasov.lean](lean/EinsteinVlasov.lean): a massless shell particle has E = |p|.
- `energyDensity_ge_restMass` in [lean/EinsteinVlasov.lean](lean/EinsteinVlasov.lean): the energy density dominates the rest mass density.
- `energyDensity_nonneg` in [lean/EinsteinVlasov.lean](lean/EinsteinVlasov.lean): the energy density is nonnegative.
- `mass_nonneg` in [lean/EinsteinVlasov.lean](lean/EinsteinVlasov.lean): the total mass of a static spherical body is nonnegative.
- `compactness_nonneg` in [lean/EinsteinVlasov.lean](lean/EinsteinVlasov.lean): the compactness 2 * M / R is nonnegative.
- `redshift_identity` in [lean/EinsteinVlasov.lean](lean/EinsteinVlasov.lean): (1 + z)^2 * (1 - 2 * M / R) = 1, when the compactness is below 1.
- `redshift_nonneg` in [lean/EinsteinVlasov.lean](lean/EinsteinVlasov.lean): the surface redshift is nonnegative, when the compactness is below 1.
- `vlasov_invariance` in [lean/EinsteinVlasov.lean](lean/EinsteinVlasov.lean): a Vlasov distribution has the same value at two times on one orbit.
- `compactness_gap_of_buchdahl` in [lean/EinsteinVlasov.lean](lean/EinsteinVlasov.lean): the Buchdahl bound gives 1 - 2 * M / R >= 1 / 9.
- `buchdahl_redshift_bound` in [lean/EinsteinVlasov.lean](lean/EinsteinVlasov.lean): the Buchdahl bound gives a surface redshift of at most 2.

Three statements sit in the same file, stated and not proved:

- `VlasovEquation`: a recorded flow on a real state line, and the distribution function is constant along that flow; the geodesic flow on the mass shell is a GAP item.
- `BuchdahlBound`: for admissible records, 2 * M / R <= 8 / 9; the bound is stated for Einstein-Vlasov solution records, and the recorded class carries the solution property as the `Admissible` parameter, the statement class of PC-000025 and PC-000026.
- `GlobalExistenceSmallData`: a recorded schema form of the Rein-Rendall result: `Solves` and `Global` are parameters, solutions at field level are a GAP item, and the recorded threshold size < 1 stands for the source's some-epsilon smallness.

Lean exits 0, no sorry, no admit.

## What this project covers

- The mass shell at the level of recorded numbers: mass, momentum square, and energy, with the shell relation.
- The energy bounds: mass, momentum, density.
- One static spherical body: radius, total mass, and density integral, with the mass relation.
- Compactness and surface redshift, with the redshift identity.
- The Vlasov equation as a statement, with orbit invariance.
- The Buchdahl bound as a statement, with two proved consequences.
- The Rein-Rendall theorem as a statement.

## What this project does not claim

- It does not solve PC-000025 or PC-000026.
- It does not prove the Buchdahl bound. It proves two consequences of the bound.
- It does not prove the Rein-Rendall theorem.
- It does not build the mass shell bundle or the geodesic flow in Lean. GAP.md names those steps.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build EinsteinVlasov
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/EinsteinVlasov.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds no Vlasov file and no Einstein-Vlasov file. Mathlib holds none either. The audit is in the expansion run workspace, file evidence/audit-u2.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-einstein-vlasov,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-einstein-vlasov: The Einstein-Vlasov system in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-einstein-vlasov}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
