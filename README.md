# lean-quantum-chemistry

[![Lean](https://github.com/richardsondx/lean-quantum-chemistry/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-quantum-chemistry/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Quantum chemistry in Lean. The library builds the Hueckel algebra for benzene in the recorded class: the six Hueckel levels of the benzene ring are recorded by their beta coefficients (2, 1, 1, -1, -1, -2), each level energy alpha + coeff * beta. It proves that the coefficients sum to 0, that the level at angle pi / 3 is alpha + beta, that the total pi energy of benzene is 6 * alpha + 8 * beta, that three isolated double bonds give 6 * alpha + 6 * beta, that the gap is 2 * beta, and that with beta negative the ring total sits below the isolated total. It proves the ethylene total and the cyclobutadiene total and coefficient sum. It states the benzene selected configuration interaction variational wavefunction class, the beryllium ground state energy class, and the molecular isomerization path class as recorded schema forms with named parameters. No benzene wavefunction and no ground state energy is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of the recorded Hueckel class: six recorded beta coefficients and the level energies alpha + coeff * beta, with the wavefunction side as recorded schema forms. Mathlib holds no Hueckel matrix and no benzene wavefunction. This pilot builds that recorded class, which Mathlib does not hold. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Physlib holds zero files on benzene and zero files on beryllium per the audit. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: benzene 0 files in Physlib, 0 in Mathlib. Beryllium 0 and 0. Hueckel 0 and 0. Hückel 0 and 0. Configuration interaction 0 and 0. Isomerization 0 and 0. Quantum chemistry 0 and 0. Variational 27 and 1. The variational hits are the generic word in other fields, prose mentions and namesakes, not quantum chemistry coverage. No Physlib or Mathlib file holds a benzene wavefunction, a Hueckel matrix, a beryllium ground state, or a quantum chemistry result. Physlib holds zero files on benzene and beryllium: a clean field.

## What Lean has checked

Nine named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `hueckel_coeff_sum` in [lean/QuantumChemistry.lean](lean/QuantumChemistry.lean): the six recorded Hueckel beta coefficients of benzene sum to 0.
- `hueckel_level_pi_div_three` in [lean/QuantumChemistry.lean](lean/QuantumChemistry.lean): the Hueckel level at angle pi / 3 is alpha + beta, since cos (pi / 3) = 1 / 2.
- `hueckel_benzene_total` in [lean/QuantumChemistry.lean](lean/QuantumChemistry.lean): the recorded total pi energy of benzene is 6 * alpha + 8 * beta, two electrons in the lowest level and four in the next pair.
- `hueckel_isolated_total` in [lean/QuantumChemistry.lean](lean/QuantumChemistry.lean): three isolated double bonds, the ethylene unit counted three times, give 6 * alpha + 6 * beta.
- `hueckel_delocalization_gap` in [lean/QuantumChemistry.lean](lean/QuantumChemistry.lean): the benzene total minus the isolated total is 2 * beta.
- `hueckel_delocalization_stabilizes` in [lean/QuantumChemistry.lean](lean/QuantumChemistry.lean): with beta negative, the ring total sits below the isolated total. The sign fact, beta < 0, is a hypothesis of the theorem.
- `hueckel_ethylene_total` in [lean/QuantumChemistry.lean](lean/QuantumChemistry.lean): the recorded ethylene total is 2 * alpha + 2 * beta.
- `hueckel_cyclobutadiene_total` in [lean/QuantumChemistry.lean](lean/QuantumChemistry.lean): the recorded cyclobutadiene total is 4 * alpha + 4 * beta, two electrons in the lowest level and two in the nonbonding pair.
- `hueckel_cyclobutadiene_coeff_sum` in [lean/QuantumChemistry.lean](lean/QuantumChemistry.lean): the four recorded Hueckel beta coefficients of cyclobutadiene sum to 0.

Three statements sit in the same file, stated and not proved:

- `BenzeneWavefunctionStatement`: a recorded schema form of the benzene selected configuration interaction variational wavefunction class, the bench task benzene-sci-variational. `IsSCIWavefunction` is a parameter that marks a variational energy. The schema says such an energy exists at or above a recorded ground energy bound.
- `BerylliumGroundStateStatement`: a recorded schema form of the beryllium ground state energy class in the quantum chemistry subfield. `IsGroundStateEnergy` is a parameter that marks a ground state energy at configuration interaction level. The schema says such an energy exists and is negative.
- `IsomerizationPathStatement`: a recorded schema form of the molecular isomerization path class in the Commons atomic and molecular area. `IsIsomerizationPath` is a parameter that marks a barrier energy. The schema says such a barrier energy exists and is positive.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded Hueckel class for benzene: the coefficient sum, the level at pi / 3, the benzene total, the isolated total, the delocalization gap, and the sign result for beta negative.
- The recorded ethylene total and the recorded cyclobutadiene total and coefficient sum.
- Recorded schema forms, in Lean, of the benzene SCI variational wavefunction class, the beryllium ground state energy class, and the molecular isomerization path class.

## What this project does not claim

- It does not compute a benzene wavefunction. The wavefunction class is stated as a recorded schema form only.
- It does not solve the bench task benzene-sci-variational. It is stated as a recorded schema form only.
- It does not build a Hueckel matrix or diagonalize one. The coefficients are recorded, and the matrix layer is a GAP item.
- It does not compute the beryllium ground state energy. The ground state class is stated as a recorded schema form only.
- It does not build an isomerization path. The path class is stated as a recorded schema form only.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build QuantumChemistry
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/QuantumChemistry.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds zero files on benzene, beryllium, Hueckel, configuration interaction, isomerization, and quantum chemistry. Mathlib holds no benzene wavefunction, no Hueckel matrix, and no quantum chemistry ground state. Its only audit hit in this set is the generic word variational in other fields. This project builds the recorded Hueckel class and proves its first theorems. The audit is in the expansion run workspace, file evidence/audit-x2.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-quantum-chemistry,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-quantum-chemistry: Quantum chemistry and Hueckel algebra for benzene in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-quantum-chemistry}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
