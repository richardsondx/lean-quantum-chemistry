import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# lean-quantum-chemistry, Tier 1 pilot

This library builds the Hueckel algebra for benzene in the
recorded class in Lean, and states the benzene selected
configuration interaction variational wavefunction class,
the beryllium ground state energy class, and the molecular
isomerization path class as recorded schema forms in the
same file.

The proved layer is elementary real algebra. The six
Hueckel levels of the benzene ring are recorded by their
beta coefficients (2, 1, 1, -1, -1, -2), each level energy
alpha + coeff * beta. For this class this file proves that
the coefficients sum to 0, that the level at angle pi / 3
has energy alpha + beta, that the total pi energy of
benzene with six pi electrons is 6 * alpha + 8 * beta, that
three isolated double bonds give 6 * alpha + 6 * beta, that
the gap between the two totals is 2 * beta, and that with
beta negative the ring total sits below the isolated total.
It also proves the ethylene total 2 * alpha + 2 * beta, the
cyclobutadiene total 4 * alpha + 4 * beta, and that the
cyclobutadiene coefficients sum to 0.

The stated layer records the full claims. The benzene
selected configuration interaction variational wavefunction
class of the bench task benzene-sci-variational, the
beryllium ground state energy class, and the molecular
isomerization path class are stated as recorded schema
forms with named parameters. Each one is labelled a
recorded schema form in its docstring. No benzene
wavefunction, no beryllium ground state energy, and no
isomerization path is proved or computed here. That layer
is the GAP step.

Physlib holds zero files on benzene and zero files on
beryllium per the audit. Mathlib holds no benzene
wavefunction, no Hueckel matrix, and no quantum chemistry
ground state. Its hits on the audit terms, where they
exist, are prose mentions and namesakes in other fields,
not coverage. The audit is in the expansion run workspace,
file evidence/audit-x2.txt.

The OpenRSI problem classes this library records: the
quantum chemistry subfield of the atomic and molecular
field. The bench task is benzene-sci-variational. The
Commons atomic and molecular field holds PC-000329 to
PC-000432. This file covers the Hueckel benzene side at
the recorded coefficient level, and states the benzene
SCI side, the beryllium side, and the isomerization side.

This file proves the first theorems of the recorded
Hueckel class. It states recorded schema forms of the
wavefunction, ground state, and isomerization classes. It
does not prove them. GAP.md names each gap.
-/

namespace QuantumChemistry

/-- A recorded schema form of the benzene selected
configuration interaction variational wavefunction class,
the bench task benzene-sci-variational.
`IsSCIWavefunction` is a parameter: `IsSCIWavefunction E`
marks E as the variational energy of a selected
configuration interaction wavefunction for benzene with at
most one million determinants. The schema says such a
variational energy exists and lies at or above a recorded
ground energy bound. The wavefunction itself, its
determinants, and its variational computation are not built
here. That layer is the GAP step. This file does not prove
this statement. -/
def BenzeneWavefunctionStatement
    (IsSCIWavefunction : ℝ → Prop) (groundBound : ℝ) : Prop :=
  ∃ E : ℝ, IsSCIWavefunction E ∧ groundBound ≤ E

/-- A recorded schema form of the beryllium ground state
energy class in the quantum chemistry subfield.
`IsGroundStateEnergy` is a parameter:
`IsGroundStateEnergy E` marks E as the ground state energy
of the beryllium atom at configuration interaction level.
The schema says a ground state energy exists and is
negative. The configuration interaction computation itself
is not built here. That layer is the GAP step. This file
does not prove this statement. Source: Szabo and Ostlund,
Modern Quantum Chemistry, for the configuration interaction
method. -/
def BerylliumGroundStateStatement
    (IsGroundStateEnergy : ℝ → Prop) : Prop :=
  ∃ E : ℝ, IsGroundStateEnergy E ∧ E < 0

/-- A recorded schema form of the molecular isomerization
path class in the Commons atomic and molecular area.
`IsIsomerizationPath` is a parameter:
`IsIsomerizationPath E` marks E as the barrier energy of a
molecular isomerization path. The schema says a barrier
energy exists and is positive. The path itself, its
geometries and its barrier computation, is not built here.
That layer is the GAP step. This file does not prove this
statement. -/
def IsomerizationPathStatement
    (IsIsomerizationPath : ℝ → Prop) : Prop :=
  ∃ E : ℝ, IsIsomerizationPath E ∧ 0 < E

/-- The six recorded Hueckel beta coefficients of benzene
sum to 0: 2 + 1 + 1 + (-1) + (-1) + (-2) = 0. -/
theorem hueckel_coeff_sum :
    (2 : ℝ) + 1 + 1 + (-1) + (-1) + (-2) = 0 := by norm_num

/-- The Hueckel level at angle pi / 3: alpha + 2 * beta *
cos (pi / 3) = alpha + beta, since cos (pi / 3) = 1 / 2. -/
theorem hueckel_level_pi_div_three (alpha beta : ℝ) :
    alpha + 2 * beta * Real.cos (Real.pi / 3) = alpha + beta := by
  rw [Real.cos_pi_div_three]
  ring

/-- The recorded total pi energy of benzene: six pi
electrons, two in the lowest level alpha + 2 * beta and
four in the next pair alpha + beta, give
6 * alpha + 8 * beta. -/
theorem hueckel_benzene_total (alpha beta : ℝ) :
    2 * (alpha + 2 * beta) + 4 * (alpha + beta)
      = 6 * alpha + 8 * beta := by ring

/-- The recorded total for three isolated double bonds:
the ethylene unit alpha + beta counted three times, two
electrons each, gives 6 * alpha + 6 * beta. -/
theorem hueckel_isolated_total (alpha beta : ℝ) :
    3 * (2 * (alpha + beta)) = 6 * alpha + 6 * beta := by ring

/-- The recorded delocalization gap: the benzene total
minus the isolated total is 2 * beta. -/
theorem hueckel_delocalization_gap (alpha beta : ℝ) :
    (6 * alpha + 8 * beta) - (6 * alpha + 6 * beta)
      = 2 * beta := by ring

/-- With the standard sign convention beta negative, the
ring total sits below the isolated total. The hypothesis
is beta < 0. The recorded delocalization energy is
2 * beta. -/
theorem hueckel_delocalization_stabilizes (alpha beta : ℝ)
    (hbeta : beta < 0) :
    6 * alpha + 8 * beta < 6 * alpha + 6 * beta := by linarith

/-- The recorded ethylene total: two electrons in the
level alpha + beta give 2 * alpha + 2 * beta. -/
theorem hueckel_ethylene_total (alpha beta : ℝ) :
    2 * (alpha + beta) = 2 * alpha + 2 * beta := by ring

/-- The recorded cyclobutadiene total: the four-member
ring, four pi electrons, two in the lowest level
alpha + 2 * beta and two in the nonbonding pair at alpha,
gives 4 * alpha + 4 * beta. -/
theorem hueckel_cyclobutadiene_total (alpha beta : ℝ) :
    2 * (alpha + 2 * beta) + 2 * alpha
      = 4 * alpha + 4 * beta := by ring

/-- The four recorded Hueckel beta coefficients of
cyclobutadiene sum to 0: 2 + 0 + 0 + (-2) = 0. -/
theorem hueckel_cyclobutadiene_coeff_sum :
    (2 : ℝ) + 0 + 0 + (-2) = 0 := by norm_num

end QuantumChemistry

#print axioms QuantumChemistry.hueckel_coeff_sum
#print axioms QuantumChemistry.hueckel_level_pi_div_three
#print axioms QuantumChemistry.hueckel_benzene_total
#print axioms QuantumChemistry.hueckel_isolated_total
#print axioms QuantumChemistry.hueckel_delocalization_gap
#print axioms QuantumChemistry.hueckel_delocalization_stabilizes
#print axioms QuantumChemistry.hueckel_ethylene_total
#print axioms QuantumChemistry.hueckel_cyclobutadiene_total
#print axioms QuantumChemistry.hueckel_cyclobutadiene_coeff_sum
