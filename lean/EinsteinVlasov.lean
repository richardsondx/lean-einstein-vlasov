import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# lean-einstein-vlasov, Tier 1 pilot

This library states the Einstein-Vlasov system in Lean and proves
its first steps.

The system couples the Einstein equation to a collisionless gas.
The gas is a nonnegative distribution function f on the future mass
shell: the set of pairs (x, p) with g(p, p) = -m^2 and p future
directed. The Vlasov equation says f is constant along the geodesic
flow. The energy-momentum tensor is the fiber integral
T(x) = integral over the shell at x of f * p * p.
The Einstein equation reads G = 8 * pi * T, in units G = c = 1.

The OpenRSI problems this library states:
1. Commons PC-000025 and PC-000026, the Einstein-Vlasov
   Buchdahl-bound problem class: a static spherically symmetric
   solution of the Einstein-Vlasov system obeys 2 * M / R <= 8 / 9.
2. The Rein-Rendall theorem: small initial data for the spherically
   symmetric Einstein-Vlasov system gives a global solution.

This file proves the mass shell algebra, the first energy density
bounds, the mass function signs, and the surface redshift identity.
It proves the redshift bound z <= 2 from the Buchdahl bound.
It states the Vlasov equation, the Buchdahl bound, and the
Rein-Rendall theorem. It does not prove those three statements.
GAP.md names each gap.

## How the recorded data works

A smooth solution has numbers that the first arguments use: the
mass, the momentum square, and the energy of one particle on the
shell; the radius, the total mass, and the density integral of one
static spherical body. `MassShellPoint` and
`StaticSphericalSolution` record those numbers and the identities
that define them. The extraction of those numbers from a smooth
field, and the fiber integral behind them, are GAP item G1.
The theorems here run on the recorded numbers. They are exact.
Their scope is the recorded class, and the README says so.
-/

namespace EinsteinVlasov

/-- One point of the mass shell, at the level of recorded numbers:
a particle of mass `mass`, spatial momentum square `q`, and energy
`energy`, with the mass shell relation energy = sqrt (q + mass^2). -/
structure MassShellPoint where
  /-- The particle mass m. -/
  mass : ℝ
  mass_nonneg : 0 ≤ mass
  /-- The spatial momentum square |p|^2. -/
  q : ℝ
  q_nonneg : 0 ≤ q
  /-- The particle energy E. -/
  energy : ℝ
  /-- The mass shell relation: E = sqrt (|p|^2 + m^2). -/
  energy_eq : energy = Real.sqrt (q + mass ^ 2)

/-- The mass shell identity: E^2 = |p|^2 + m^2. -/
theorem energy_sq (p : MassShellPoint) : p.energy ^ 2 = p.q + p.mass ^ 2 := by
  rw [p.energy_eq, Real.sq_sqrt (add_nonneg p.q_nonneg (sq_nonneg p.mass))]

/-- The energy of a shell particle is nonnegative. -/
theorem energy_nonneg (p : MassShellPoint) : 0 ≤ p.energy := by
  rw [p.energy_eq]
  exact Real.sqrt_nonneg _

/-- The energy dominates the rest mass: m <= E. -/
theorem mass_le_energy (p : MassShellPoint) : p.mass ≤ p.energy := by
  calc p.mass = Real.sqrt (p.mass ^ 2) := (Real.sqrt_sq p.mass_nonneg).symm
    _ ≤ Real.sqrt (p.q + p.mass ^ 2) :=
        Real.sqrt_le_sqrt (le_add_of_nonneg_left p.q_nonneg)
    _ = p.energy := (p.energy_eq).symm

/-- The energy dominates the momentum: |p| <= E. -/
theorem momentum_le_energy (p : MassShellPoint) :
    Real.sqrt p.q ≤ p.energy := by
  rw [p.energy_eq]
  exact Real.sqrt_le_sqrt (le_add_of_nonneg_right (sq_nonneg p.mass))

/-- A massless shell particle has energy = |p|. -/
theorem energy_of_massless (p : MassShellPoint) (hm : p.mass = 0) :
    p.energy = Real.sqrt p.q := by
  rw [p.energy_eq, hm]
  simp

/-- The energy density of a gas with number density `n` in one
shell state: rho = n * E. The rest mass density is n * m. -/
def energyDensity (n : ℝ) (p : MassShellPoint) : ℝ := n * p.energy

/-- The energy density dominates the rest mass density. -/
theorem energyDensity_ge_restMass (hn : 0 ≤ n) (p : MassShellPoint) :
    n * p.mass ≤ energyDensity n p :=
  mul_le_mul_of_nonneg_left (mass_le_energy p) hn

/-- The energy density is nonnegative. -/
theorem energyDensity_nonneg (hn : 0 ≤ n) (p : MassShellPoint) :
    0 ≤ energyDensity n p :=
  mul_nonneg hn (energy_nonneg p)

/-- One static spherically symmetric body, at the level of recorded
numbers: radius `R`, total mass `M`, and the density integral
`densityIntegral`, with the mass relation
M = 4 * pi * integral of rho * r^2 from 0 to R.
The integral itself, and the reduction from a smooth solution to
this record, are GAP items G1 and G5. -/
structure StaticSphericalSolution where
  /-- The radius R of the body. -/
  R : ℝ
  R_pos : 0 < R
  /-- The total mass M. -/
  M : ℝ
  /-- The recorded density integral, integral of rho * r^2 dr. -/
  densityIntegral : ℝ
  densityIntegral_nonneg : 0 ≤ densityIntegral
  /-- The mass relation: M = 4 * pi * densityIntegral. -/
  mass_eq : M = 4 * Real.pi * densityIntegral

/-- The total mass of a static spherical body is nonnegative. -/
theorem mass_nonneg (s : StaticSphericalSolution) : 0 ≤ s.M := by
  rw [s.mass_eq]
  exact mul_nonneg (mul_nonneg (by norm_num) (le_of_lt Real.pi_pos))
    s.densityIntegral_nonneg

/-- The compactness of the body: 2 * M / R. -/
noncomputable def compactness (s : StaticSphericalSolution) : ℝ :=
  2 * s.M / s.R

/-- The compactness is nonnegative. -/
theorem compactness_nonneg (s : StaticSphericalSolution) :
    0 ≤ compactness s :=
  div_nonneg (mul_nonneg (by norm_num) (mass_nonneg s)) (le_of_lt s.R_pos)

/-- The surface redshift of the body:
z = 1 / sqrt (1 - 2 * M / R) - 1. -/
noncomputable def surfaceRedshift (s : StaticSphericalSolution) : ℝ :=
  1 / Real.sqrt (1 - compactness s) - 1

/-- The redshift identity: (1 + z)^2 * (1 - 2 * M / R) = 1,
when the compactness is below 1. -/
theorem redshift_identity (s : StaticSphericalSolution)
    (h : compactness s < 1) :
    (surfaceRedshift s + 1) ^ 2 * (1 - compactness s) = 1 := by
  have hpos : 0 < 1 - compactness s := by linarith
  have hsum : surfaceRedshift s + 1
      = 1 / Real.sqrt (1 - compactness s) := by
    unfold surfaceRedshift
    ring
  rw [hsum, div_pow, one_pow, Real.sq_sqrt (le_of_lt hpos)]
  exact one_div_mul_cancel (ne_of_gt hpos)

/-- The surface redshift is nonnegative when the compactness is
below 1. -/
theorem redshift_nonneg (s : StaticSphericalSolution)
    (h : compactness s < 1) : 0 ≤ surfaceRedshift s := by
  have hpos : 0 < 1 - compactness s := by linarith
  have hsqrt : Real.sqrt (1 - compactness s) ≤ 1 := by
    calc Real.sqrt (1 - compactness s)
        ≤ Real.sqrt 1 := Real.sqrt_le_sqrt (by
          linarith [compactness_nonneg s])
    _ = 1 := Real.sqrt_one
  have h1 : (1 : ℝ) ≤ 1 / Real.sqrt (1 - compactness s) := by
    rw [one_le_div (Real.sqrt_pos.mpr hpos)]
    exact hsqrt
  unfold surfaceRedshift
  linarith

/-- The Vlasov equation, as a statement. The distribution function
`f` is constant along a recorded flow on a real state line:
f (flow t x) = f x for all times t and all points x. The flow here
is a recorded map on a real state line. The field-level flow, the
geodesic flow on the mass shell, is GAP item G2. This file does not
prove that any field-level f obeys this equation. -/
def VlasovEquation (f : ℝ → ℝ) (flow : ℝ → ℝ → ℝ) : Prop :=
  ∀ t x, f (flow t x) = f x

/-- First consequence of the Vlasov equation: the value of f at one
time equals its value at any other time, along one orbit. -/
theorem vlasov_invariance {f : ℝ → ℝ} {flow : ℝ → ℝ → ℝ}
    (h : VlasovEquation f flow) (t s x : ℝ) :
    f (flow t x) = f (flow s x) := by
  rw [h t x, h s x]

/-- The Buchdahl bound, as a statement. This is the Andreasson
conclusion form, stated for admissible records: for every record
`s` with `Admissible s`, the compactness is at most 8 / 9. The
bare record does not enforce it, since `StaticSphericalSolution`
carries no Einstein-Vlasov field equation, matter condition, or
regularity field. The bound is stated for Einstein-Vlasov
solution records, and the recorded class carries the solution
property as the `Admissible` parameter. This is the statement
class of Commons PC-000025 and PC-000026. This file does not
prove this statement. GAP item G4 names the source. -/
def BuchdahlBound (Admissible : StaticSphericalSolution → Prop) : Prop :=
  ∀ s, Admissible s → compactness s ≤ 8 / 9

/-- First consequence of the Buchdahl bound: the gap
1 - 2 * M / R is at least 1 / 9. -/
theorem compactness_gap_of_buchdahl
    (Admissible : StaticSphericalSolution → Prop) (hB : BuchdahlBound Admissible)
    (s : StaticSphericalSolution) (hs : Admissible s) :
    (1 : ℝ) / 9 ≤ 1 - compactness s := by
  have hc := hB s hs
  linarith

/-- Second consequence of the Buchdahl bound: the surface redshift
is at most 2. This is a proof from the stated bound. The bound
itself is GAP item G4. -/
theorem buchdahl_redshift_bound
    (Admissible : StaticSphericalSolution → Prop) (hB : BuchdahlBound Admissible)
    (s : StaticSphericalSolution) (hs : Admissible s) :
    surfaceRedshift s ≤ 2 := by
  have hc := hB s hs
  have hsqrt : (1 : ℝ) / 3 ≤ Real.sqrt (1 - compactness s) := by
    have h9 : Real.sqrt (1 / 9 : ℝ) = 1 / 3 := by
      rw [show (1 / 9 : ℝ) = (1 / 3) ^ 2 by norm_num]
      exact Real.sqrt_sq (by norm_num)
    rw [← h9]
    exact Real.sqrt_le_sqrt (by linarith)
  have hdiv : 1 / Real.sqrt (1 - compactness s) ≤ 3 := by
    have h := one_div_le_one_div_of_le (show (0 : ℝ) < 1 / 3 by norm_num)
      hsqrt
    rw [show (1 : ℝ) / (1 / 3) = 3 by norm_num] at h
    exact h
  unfold surfaceRedshift
  linarith

/-- Initial data for the spherically symmetric system, at the level
of recorded numbers: one size number. Small data means size < 1 in
the recorded norm. The field-level data space is GAP item G3. -/
structure InitialData where
  /-- The size of the data in the recorded norm. -/
  size : ℝ
  size_nonneg : 0 ≤ size

/-- A recorded schema form of the Rein-Rendall result, as a
statement. `Solves` and `Global` are parameters, so this schema
is not the Rein-Rendall theorem itself. `Solves d s` records that
the body `s` comes from the data `d`. `Global s` records that the
solution exists for all time. Solutions at field level are GAP
item G3. The recorded threshold size < 1 stands for the source's
some-epsilon smallness. This file does not prove this statement.
Source: Rein and Rendall, Commun. Math. Phys. 150 (1992),
Theorem 1. -/
def GlobalExistenceSmallData
    (Solves : InitialData → StaticSphericalSolution → Prop)
    (Global : StaticSphericalSolution → Prop) : Prop :=
  ∀ d : InitialData, d.size < 1 → ∃ s, Solves d s ∧ Global s

end EinsteinVlasov

#print axioms EinsteinVlasov.energy_sq
#print axioms EinsteinVlasov.energy_nonneg
#print axioms EinsteinVlasov.mass_le_energy
#print axioms EinsteinVlasov.momentum_le_energy
#print axioms EinsteinVlasov.energy_of_massless
#print axioms EinsteinVlasov.energyDensity_ge_restMass
#print axioms EinsteinVlasov.energyDensity_nonneg
#print axioms EinsteinVlasov.mass_nonneg
#print axioms EinsteinVlasov.compactness_nonneg
#print axioms EinsteinVlasov.redshift_identity
#print axioms EinsteinVlasov.redshift_nonneg
#print axioms EinsteinVlasov.vlasov_invariance
#print axioms EinsteinVlasov.compactness_gap_of_buchdahl
#print axioms EinsteinVlasov.buchdahl_redshift_bound
