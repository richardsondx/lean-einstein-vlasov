# lean-einstein-vlasov

The Einstein-Vlasov system in Lean: general relativity coupled to a collisionless gas on the mass shell.

Part of Physics in Lean: https://github.com/richardsondx/physics-in-lean

## Scope

- The OpenRSI problems this library states: Commons PC-000025 and PC-000026, the Einstein-Vlasov Buchdahl-bound problem class, and the Rein-Rendall small data global existence theorem.
- Audit, 2 Dec 2026: Vlasov 0 files in Physlib, 0 in Mathlib. Einstein-Vlasov 0 and 0. Mass shell 0 and 0. Buchdahl 0 and 0. Rendall 0 and 0.

## What the Lean file proves

- energy_sq: the mass shell identity, E^2 = |p|^2 + m^2.
- energy_nonneg: the energy of a shell particle is nonnegative.
- mass_le_energy: the energy dominates the rest mass, m <= E.
- momentum_le_energy: the energy dominates the momentum, |p| <= E.
- energy_of_massless: a massless shell particle has E = |p|.
- energyDensity_ge_restMass: the energy density dominates the rest mass density.
- energyDensity_nonneg: the energy density is nonnegative.
- mass_nonneg: the total mass of a static spherical body is nonnegative.
- compactness_nonneg: the compactness 2 * M / R is nonnegative.
- redshift_identity: (1 + z)^2 * (1 - 2 * M / R) = 1, when the compactness is below 1.
- redshift_nonneg: the surface redshift is nonnegative, when the compactness is below 1.
- vlasov_invariance: a Vlasov distribution has the same value at two times on one orbit.
- compactness_gap_of_buchdahl: the Buchdahl bound gives 1 - 2 * M / R >= 1 / 9.
- buchdahl_redshift_bound: the Buchdahl bound gives a surface redshift of at most 2.

Theorem count: 14 proved theorems, 3 statements.

## What the Lean file states and does not prove

- VlasovEquation: the distribution function is constant along the geodesic flow.
- BuchdahlBound: every static spherical Einstein-Vlasov body has 2 * M / R <= 8 / 9.
- GlobalExistenceSmallData: small initial data gives a global solution, the Rein-Rendall theorem in summary form.

## How the recorded data works

- MassShellPoint records the mass, the momentum square, and the energy of one particle, with the mass shell relation.
- StaticSphericalSolution records the radius, the total mass, and the density integral of one body, with the mass relation.
- The theorems run on those numbers, inside those stated classes.
- GAP.md names the step from a smooth field to those numbers as gap G1.

## What this library does not claim

- It does not solve PC-000025 or PC-000026.
- It does not prove the Buchdahl bound. It proves two consequences of the bound.
- It does not prove the Rein-Rendall theorem.
- It does not build the mass shell bundle or the geodesic flow in Lean. GAP.md names those steps.

## Check

- Lean toolchain: leanprover/lean4:v4.36.0, against Mathlib v4.36.0.
- Compile lean/EinsteinVlasov.lean. Exit code 0.
- No sorry, no admit.
- Axioms: propext, Classical.choice, Quot.sound only.

## License

MIT. See LICENSE.
