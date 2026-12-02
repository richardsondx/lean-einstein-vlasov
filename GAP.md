# GAP, lean-einstein-vlasov

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: A smooth distribution function on the mass shell gives the recorded data: the fiber integral for the energy-momentum tensor, and the mass function integral M = 4 * pi * integral of rho * r^2. Source: Rein and Rendall, Global existence of solutions of the spherically symmetric Vlasov-Einstein system with small initial data, Commun. Math. Phys. 150 (1992), Theorem 1 and the system setup for that theorem. Status: open in Lean at field level; held as structure fields in this pilot.
- G2: The Vlasov equation at field level: f is constant along the geodesic spray of the mass shell bundle, stated in Mathlib form. Source: open. Mathlib holds no mass shell bundle or geodesic spray API for this system today.
- G3: The Rein-Rendall theorem at field level: small spherically symmetric initial data gives a solution that exists for all time. Source: Rein and Rendall, Commun. Math. Phys. 150 (1992), Theorem 1. Status: stated in Lean in summary form as GlobalExistenceSmallData, not proved.
- G4: The Buchdahl bound at field level: a static spherically symmetric Einstein-Vlasov body has 2 * M / R <= 8 / 9. This is the statement class of PC-000025 and PC-000026. Source: Andréasson, Sharp bounds on 2m/r of general spherically symmetric static objects, J. Differential Equations 245 (2008), the main theorem (the sharp bound 2m/r <= 8 / 9); see also Rein, The Einstein-Vlasov system (2023 review). Status: open in Lean at field level; stated in Lean as BuchdahlBound for admissible records, where the recorded class carries the solution property as the `Admissible` parameter, not proved. Two consequences of the bound are proved.
- G5: The static spherical reduction at field level: a static spherically symmetric solution of the full system reduces to the recorded radius, mass, and density integral data. Source: open in Lean.
- G6: Conservation of the energy-momentum tensor at field level, from the Einstein equation and the contracted Bianchi identity. Source: open in Lean.

## Non-claims

- This library states the problems and proves its algebraic first steps.
- It does not solve PC-000025 or PC-000026.
- It does not prove the Rein-Rendall theorem.
