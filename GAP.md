# GAP, lean-quantum-chemistry

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: The Hueckel matrix of the benzene ring and its eigenvalues: the cyclic six by six matrix with alpha on the diagonal and beta on the ring bonds has eigenvalues alpha + 2 * beta * cos (2 * pi * k / 6). Source: Hueckel, Quantentheoretische Beitraege zum Benzolproblem, Zeitschrift fuer Physik 70 (1931). Status: the eigenvalues are recorded in this file as coefficients (2, 1, 1, -1, -1, -2) and their algebra is proved. The matrix layer is not built here, and no matrix is diagonalized in this file.
- G2: The selected configuration interaction variational wavefunction for benzene, the bench task benzene-sci-variational: the most compact variational wavefunction with at most one million determinants. Source: open in Lean. Status: stated in Lean as a recorded schema form, BenzeneWavefunctionStatement, with `IsSCIWavefunction` as a parameter, not proved. No wavefunction and no determinant is built in this file, and the bench task is not solved here.
- G3: The beryllium ground state energy at configuration interaction level. Source: Szabo and Ostlund, Modern Quantum Chemistry, Dover (1996), the configuration interaction chapters. Status: stated in Lean as a recorded schema form, BerylliumGroundStateStatement, with `IsGroundStateEnergy` as a parameter, not proved. No ground state energy is computed in this file.
- G4: The Born-Oppenheimer separation: molecular energies follow from the electronic problem at fixed nuclear positions. Source: Born and Oppenheimer, Zur Quantentheorie der Molekeln, Annalen der Physik 389 (1927). Status: not proved here. The recorded Hueckel algebra uses the separation without building it.
- G5: Molecular isomerization paths: a path between isomers with a barrier energy, in the Commons atomic and molecular area, PC-000329 to PC-000432. Source: open in Lean. Status: stated in Lean as a recorded schema form, IsomerizationPathStatement, with `IsIsomerizationPath` as a parameter, not proved. No path and no geometry is built in this file.
- G6: The link from the recorded coefficients to a diagonalized matrix: that the recorded coefficients (2, 1, 1, -1, -1, -2) are the eigenvalues of the Hueckel matrix of the ring, in units of beta. Source: open in Lean. Status: the coefficient algebra is proved in this file. The matrix and its diagonalization are not built here.

## Non-claims

- This library proves Hueckel algebra in the recorded class: the benzene coefficient sum, the level at pi / 3, the benzene total, the isolated total, the delocalization gap and its sign result, the ethylene total, and the cyclobutadiene total and coefficient sum.
- It states the benzene SCI variational wavefunction class, the beryllium ground state energy class, and the molecular isomerization path class as recorded schema forms. It does not prove them.
- It does not compute a benzene wavefunction and does not solve the bench task benzene-sci-variational.
- It does not build a Hueckel matrix or diagonalize one. The coefficients are recorded.
- It does not compute the beryllium ground state energy.
