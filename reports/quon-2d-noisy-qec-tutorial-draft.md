# Quon Graphs for VGQEC Codes: A Hands-on First Pass

This tutorial is for a reader who has not used Quon diagrams, tensor networks, or quantum error-correcting codes before. It follows the supplementary PDF `42005_2026_2681_MOESM1_ESM.pdf`, especially Supplementary Notes 2-4, and the local arXiv source copy for `arXiv:2410.02608v2`.

The LaTeX and Typst reports include the paper's exact vector Fig. 1 assets. The smaller component graphs are redrawn from the inline TikZ coordinates in the source.

## Step 0: What problem are we solving?

A physical qubit is the noisy qubit available in hardware. A logical qubit is the protected qubit we want to store. An encoding map takes one logical qubit and spreads it over several physical qubits:

`E(a|0> + b|1>) = a|code 0> + b|code 1>`.

Noise acts on the physical qubits. A recovery map tries to bring the state back to the logical qubit. A quantum error-correcting code is useful when the encoded-and-recovered channel is better than doing nothing.

VGQEC means variational graphical quantum error correction. The paper starts with a known code, draws it as a Quon graph, inserts tunable angles into selected graph crossings, and optimizes those angles for a noise model.

Hands-on check: whenever you see a diagram in this tutorial, first ask three questions: how many physical qubits are shown, where are the tunable parameters, and which formula says what state the graph represents?

## Step 1: Read Quon diagrams like a tiny tensor network

A tensor network is a diagram for a large array of numbers. A leg is an index. Joining two legs means "sum over the matching index." Open legs are the inputs or outputs that remain visible.

Quon diagrams are more specialized. They use strings, charges, braids, and discs. You do not need full tensor-network machinery for this tutorial; keep this translation in mind:

- A disc is a physical qubit boundary.
- Strings are the internal wires of the graphical expression.
- A black dot is a charge. Charges change the basis state or implement Pauli-like operations.
- A crossing is a local operation on two strings.
- A red crossing label such as `alpha` is a variational parameter.
- A closed or internal string pattern contributes a scalar factor, just as a closed contraction does in a tensor network.

Hands-on check: in the paper overview figure, blue marks tell you where to start reading the strings, black dots are charge sites, red labels are tunable parameters, and the circuit panel translates the graph into gates.

## Step 2: Learn the two primitives used here

The first primitive is a cap. In the simplified basis primer, an uncharged cap is the `|0>` basis state and the charged cap is the `|1>` basis state, up to the paper's normalization convention.

The second primitive is a variable crossing:

`crossing(alpha) = ((1 + e^(i alpha))/2) * no-charge term + ((1 - e^(i alpha))/2) * two-charge term`.

This is the central VGQEC move. At `alpha = 0`, the second coefficient vanishes, so the crossing behaves like ordinary parallel strings. At `alpha = -pi/2`, the crossing behaves like the positive braid used in the paper, up to a global phase that does not affect the encoded quantum information.

Hands-on check: before reading any VGQEC graph, rewrite it mentally as "ordinary graph term plus charged correction term." That one move explains why the three-qubit codewords gain two extra computational-basis strings.

## Step 3: Build the three-qubit repetition code

The ordinary three-qubit repetition code encodes

`E(a|0> + b|1>) = a|000> + b|111>`.

The Quon graph has three discs, so it has three physical qubits. The graph with no added charges represents

`sqrt(2)|+>_L = |000> + |111>`.

The graph with the indicated pair of charges represents

`sqrt(2)|->_L = |000> - |111>`.

This is the same code seen in a different basis: `|+>_L` and `|->_L` are the logical plus and minus states. The computational logical states are recovered by

`|0>_L = (|+>_L + |->_L)/sqrt(2)`,

`|1>_L = (|+>_L - |->_L)/sqrt(2)`.

Hands-on check: point to the three discs and label them as physical qubits 1, 2, and 3. Then point to the charged version and say what changed: the graph topology is the same, but a charge pair has been added.

## Step 4: See stabilizers as cycles

A stabilizer is an operator that leaves every valid encoded state unchanged. For the three-qubit repetition code, examples are `Z_1 Z_2`, `Z_2 Z_3`, and `Z_1 Z_3`.

In the Quon graph, a stabilizer appears as a boundary cycle. If the cycle goes between discs 1 and 3, adding charge pairs along that cycle gives the cycle operator

`O_L = Z_1 Z_3`.

The operator stabilizes the state because every edge in the cycle receives two charges, and paired charges cancel in the Quon rules.

Hands-on check: follow the orange cycle with your finger or cursor. The useful fact is not the exact curve shape; it is that the cycle touches the two qubit boundaries and its charges cancel in pairs.

## Step 5: Three-qubit VGQEC code hands-on

The three-qubit VGQEC graph replaces one part of the repetition graph with a variable crossing `alpha`. Use the crossing rule from Step 2. The codewords become

`|0>_L = ((1 + e^(i alpha))/2)|000> + ((1 - e^(i alpha))/2)|011>`,

`|1>_L = ((1 + e^(i alpha))/2)|111> + ((1 - e^(i alpha))/2)|100>`.

These formulas are the first place where the diagram becomes a practical design tool. Tuning one red parameter changes how much of the original repetition-code state remains and how much charged correction is mixed in.

For amplitude damping noise, the supplement reports the optimized family

`alpha = -pi/2 + k pi`.

Choosing `alpha = -pi/2` and ignoring a global phase gives

`|0>_L = (|000> + i|011>)/sqrt(2)`,

`|1>_L = (i|100> + |111>)/sqrt(2)`.

The optimized code is also a stabilizer code, with generators `Z_1 Y_2 X_3` and `Z_1 X_2 Y_3`.

Hands-on check: set `alpha = 0` in the codeword formulas. The charged terms disappear and the original repetition code returns. Then set `alpha = -pi/2` and verify that both terms have equal magnitude.

## Step 6: Five-qubit `[[5,1,3]]` code hands-on

The five-qubit code encodes one logical qubit into five physical qubits and corrects any one-qubit error. The notation `[[5,1,3]]` means:

- `5`: five physical qubits,
- `1`: one logical qubit,
- `3`: distance three, which is enough to correct one arbitrary single-qubit error.

The stabilizer generators used in the supplement are

`X_2 Z_3 Z_4 X_5`,

`X_1 X_3 Z_4 Z_5`,

`Z_1 X_2 X_4 Z_5`,

`Z_1 Z_2 X_3 X_5`.

The Quon graph is the complete graph on five discs, `K_5`. The logical state with no charges is `sqrt(2)|0>_L`; the version with all charges is `sqrt(2)|1>_L`.

Hands-on check: count the discs before counting edges. The five discs are the five physical qubits. The many edges encode correlations; they are not five extra qubits.

## Step 7: Match one five-qubit stabilizer to one cycle

The supplement explains the cycle

`L_1: 2 -> 4 -> 3 -> 5 -> 2`.

Adding charge pairs on this orange cycle gives

`O_(L_1) = X_2 Z_3 Z_4 X_5`.

This is the first stabilizer in the five-qubit list. The important condition is that the cycle has even length. For this code, even cycles are the cycles that do not enclose the logical qubit in the corresponding encoding graph.

Hands-on check: read the operator from the cycle as an instruction: qubit 2 gets `X`, qubits 3 and 4 get `Z`, and qubit 5 gets `X`. Then compare it with the first stabilizer generator.

## Step 8: Five-qubit VGQEC code hands-on

The five-qubit VGQEC graph replaces five crossings with parameters `alpha_1, ..., alpha_5`. Now the graph is a family of codes, not a single code.

Two parameter choices anchor the family:

- If every `alpha_i = -pi/2`, the variable crossings become the positive crossings of the `[[5,1,3]]` code, up to global phase.
- If every `alpha_i = 0`, the crossings disappear and the code becomes the five-qubit repetition code in the `|+>, |->` basis.

The encoding circuit is read as

`E = U_E o E_c`.

Here `E_c` is the fixed encoder for the base code, and `U_E` is the variational circuit generated by the parameterized graph. The paper uses graphical rules for `R_X` and `R_ZZ` to justify this circuit. Applying the inverse of `U_E` cancels the corresponding variable crossings and reduces the logical graph to product states such as five copies of `|+>`.

Hands-on check: do not try to memorize the full five-parameter graph at once. First locate the five red parameter labels. Then remember the two endpoints of the family: all zero gives the repetition-code side, all `-pi/2` gives the `[[5,1,3]]` side.

## Step 9: What to remember

Quon diagrams are useful here because they turn code design into local graphical moves:

- discs tell you how many physical qubits are used,
- charges distinguish logical states and Pauli-like actions,
- cycles reveal stabilizers,
- variable crossings create trainable code families,
- circuit identities translate a trainable graph into gates.

The three-qubit example shows a one-parameter deformation tailored to amplitude damping noise. The five-qubit example shows a five-parameter deformation that interpolates between a repetition code and the `[[5,1,3]]` code.

Drawing rule for future demos: keep formulas outside dense graph canvases, label what each color means, and keep each diagram tied to one reading task. A reader should never have to guess whether a red mark is a fault, a parameter, or a syndrome.
