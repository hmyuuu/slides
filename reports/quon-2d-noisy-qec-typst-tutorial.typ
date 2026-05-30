#import "../skills/quon-2d-typst-graphs/lib.typ": *

#set page(width: 11.2in, height: 15.6in, margin: 0.58in)
#set text(size: 10pt)
#set par(justify: true)

#let pair(body, fig) = grid(
  columns: (1.25fr, 0.95fr),
  gutter: 18pt,
  body,
  align(center + horizon, fig),
)

#let hands(body) = [
  #v(4pt)
  *Hands-on check.* #body
  #v(4pt)
]

#align(center)[
  #text(size: 20pt)[Quon Graphs for VGQEC Codes: A Hands-on First Pass] \
  #text(size: 9pt)[For readers new to Quon diagrams, tensor networks, and quantum error-correcting codes]
]

#align(center)[#qtd-paper-vgqec-overview(width: 90%)]

= Step 0: What Problem Are We Solving?

A physical qubit is the noisy qubit available in hardware. A logical qubit is the protected qubit we want to store. An encoding map takes one logical qubit and spreads it over several physical qubits:

$cal(E)(a |0 chevron.r + b |1 chevron.r) = a |"code 0" chevron.r + b |"code 1" chevron.r$.

Noise acts on the physical qubits. A recovery map tries to bring the state back to the logical qubit. A quantum error-correcting code is useful when the encoded-and-recovered channel is better than doing nothing.

VGQEC means variational graphical quantum error correction. The paper starts with a known code, draws it as a Quon graph, inserts tunable angles into selected graph crossings, and optimizes those angles for a noise model.

#hands[Whenever you see a diagram in this tutorial, first ask three questions: how many physical qubits are shown, where are the tunable parameters, and which formula says what state the graph represents?]

= Step 1: Read Quon Diagrams Like a Tiny Tensor Network

A tensor network is a diagram for a large array of numbers. A leg is an index. Joining two legs means "sum over the matching index." Open legs are the inputs or outputs that remain visible.

Quon diagrams are more specialized. They use strings, charges, braids, and discs. You do not need full tensor-network machinery for this tutorial; keep this translation in mind:

- A disc is a physical-qubit boundary.
- A string is an internal wire of the graphical expression.
- A black dot is a charge. Charges change the basis state or implement Pauli-like operations.
- A crossing is a local operation on two strings.
- A red label such as $alpha$ is a variational parameter.
- A closed or internal string pattern contributes a scalar factor, just as a closed contraction does in a tensor network.

#hands[In the paper overview figure, blue marks tell you where to start reading the strings, black dots are charge sites, red labels are tunable parameters, and the circuit panel translates the graph into gates.]

= Step 2: Learn the Two Primitives Used Here

#pair(
  [The first primitive is a cap. In the simplified basis primer, an uncharged cap is the $|0 chevron.r$ basis state and the charged cap is the $|1 chevron.r$ basis state, up to the paper's normalization convention.

  The second primitive is a variable crossing:

  $"crossing"(alpha) = ((1 + e^(i alpha)) / 2) " no-charge term" + ((1 - e^(i alpha)) / 2) " two-charge term"$.

  This is the central VGQEC move. At $alpha = 0$, the second coefficient vanishes, so the crossing behaves like ordinary parallel strings. At $alpha = -pi / 2$, the crossing behaves like the positive braid used in the paper, up to a global phase.],
  stack(dir: ttb, spacing: 16pt, qtd-quon-basis-primer(), qtd-quon-crossing-primer()),
)

#hands[Before reading any VGQEC graph, rewrite it mentally as "ordinary graph term plus charged correction term." That one move explains why the three-qubit codewords gain two extra computational-basis strings.]

= Step 3: Build the Three-Qubit Repetition Code

The ordinary three-qubit repetition code encodes

$cal(E)(a |0 chevron.r + b |1 chevron.r) = a |000 chevron.r + b |111 chevron.r$.

The Quon graph has three discs, so it has three physical qubits. The graph with no added charges represents

$sqrt(2) |+ chevron.r_L = |000 chevron.r + |111 chevron.r$,

and the graph with the indicated pair of charges represents

$sqrt(2) |- chevron.r_L = |000 chevron.r - |111 chevron.r$.

#pair(
  [This is the same code seen in a different basis. The computational logical states are recovered by

  $|0 chevron.r_L = (|+ chevron.r_L + |- chevron.r_L) / sqrt(2)$,

  $|1 chevron.r_L = (|+ chevron.r_L - |- chevron.r_L) / sqrt(2)$.],
  stack(dir: ltr, spacing: 12pt, qtd-three-qubit-repetition-graph(), qtd-three-qubit-charged-graph()),
)

#hands[Point to the three discs and label them as physical qubits 1, 2, and 3. Then point to the charged version and say what changed: the graph topology is the same, but a charge pair has been added.]

= Step 4: See Stabilizers as Cycles

#pair(
  [A stabilizer is an operator that leaves every valid encoded state unchanged. For the three-qubit repetition code, examples are $Z_1 Z_2$, $Z_2 Z_3$, and $Z_1 Z_3$.

  In the Quon graph, a stabilizer appears as a boundary cycle. If the cycle goes between discs 1 and 3, adding charge pairs along that cycle gives

  $O_L = Z_1 Z_3$.

  The operator stabilizes the state because every edge in the cycle receives two charges, and paired charges cancel in the Quon rules.],
  qtd-three-qubit-cycle-stabilizer(),
)

#hands[Follow the orange cycle with your finger or cursor. The useful fact is not the exact curve shape; it is that the cycle touches the two qubit boundaries and its charges cancel in pairs.]

= Step 5: Three-Qubit VGQEC Code Hands-on

#pair(
  [The three-qubit VGQEC graph replaces one part of the repetition graph with a variable crossing $alpha$. Use the crossing rule from Step 2. The codewords become

  $|0 chevron.r_L = (1 + e^(i alpha)) / 2 |000 chevron.r + (1 - e^(i alpha)) / 2 |011 chevron.r$,

  $|1 chevron.r_L = (1 + e^(i alpha)) / 2 |111 chevron.r + (1 - e^(i alpha)) / 2 |100 chevron.r$.

  These formulas are the first place where the diagram becomes a practical design tool. Tuning one red parameter changes how much of the original repetition-code state remains and how much charged correction is mixed in.],
  qtd-three-qubit-vgqec-graph(),
)

For amplitude damping noise, the supplement reports the optimized family $alpha = -pi / 2 + k pi$. Choosing $alpha = -pi / 2$ and ignoring a global phase gives

$|0 chevron.r_L = (|000 chevron.r + i |011 chevron.r) / sqrt(2)$,

$|1 chevron.r_L = (i |100 chevron.r + |111 chevron.r) / sqrt(2)$.

The optimized code is also a stabilizer code, with generators $Z_1 Y_2 X_3$ and $Z_1 X_2 Y_3$.

#hands[Set $alpha = 0$ in the codeword formulas. The charged terms disappear and the original repetition code returns. Then set $alpha = -pi / 2$ and verify that both terms have equal magnitude.]

= Step 6: Five-Qubit [[5,1,3]] Code Hands-on

The five-qubit code encodes one logical qubit into five physical qubits and corrects any one-qubit error. The notation [[5,1,3]] means: five physical qubits, one logical qubit, and distance three, which is enough to correct one arbitrary single-qubit error.

The stabilizer generators used in the supplement are

$X_2 Z_3 Z_4 X_5$, $X_1 X_3 Z_4 Z_5$,

$Z_1 X_2 X_4 Z_5$, and $Z_1 Z_2 X_3 X_5$.

#pair(
  [The Quon graph is the complete graph on five discs, $K_5$. The logical state with no charges is $sqrt(2) |0 chevron.r_L$; the version with all charges is $sqrt(2) |1 chevron.r_L$.

  #hands[Count the discs before counting edges. The five discs are the five physical qubits. The many edges encode correlations; they are not five extra qubits.]],
  qtd-five-qubit-code-graph(),
)

= Step 7: Match One Five-Qubit Stabilizer to One Cycle

#pair(
  [The supplement explains the cycle

  $L_1: 2 -> 4 -> 3 -> 5 -> 2$.

  Adding charge pairs on this orange cycle gives

  $O_(L_1) = X_2 Z_3 Z_4 X_5$.

  This is the first stabilizer in the five-qubit list. The important condition is that the cycle has even length. For this code, even cycles are the cycles that do not enclose the logical qubit in the corresponding encoding graph.],
  qtd-five-qubit-cycle-l-one(),
)

#hands[Read the operator from the cycle as an instruction: qubit 2 gets $X$, qubits 3 and 4 get $Z$, and qubit 5 gets $X$. Then compare it with the first stabilizer generator.]

= Step 8: Five-Qubit VGQEC Code Hands-on

#pair(
  [The five-qubit VGQEC graph replaces five crossings with parameters $alpha_1, dots.c, alpha_5$. Now the graph is a family of codes, not a single code.

  Two parameter choices anchor the family:

  $alpha_i = -pi / 2 " for all " i -> "[[5,1,3]] side"$.

  $alpha_i = 0 " for all " i -> "five-qubit repetition side in the " |+ chevron.r ", " |- chevron.r " basis"$.
  ],
  qtd-five-qubit-vgqec-graph(),
)

The encoding circuit is read as

$cal(E) = U_cal(E) compose cal(E)_c$.

Here $cal(E)_c$ is the fixed encoder for the base code, and $U_cal(E)$ is the variational circuit generated by the parameterized graph. The paper uses graphical rules for $R_X$ and $R_(Z Z)$ to justify this circuit. Applying the inverse of $U_cal(E)$ cancels the corresponding variable crossings and reduces the logical graph to product states such as five copies of $|+ chevron.r$.

#align(center)[#qtd-five-qubit-encoding-circuit(width: 70%)]

#hands[Do not try to memorize the full five-parameter graph at once. First locate the five red parameter labels. Then remember the two endpoints of the family: all zero gives the repetition-code side, all $-pi / 2$ gives the [[5,1,3]] side.]

= Step 9: What to Remember

Quon diagrams are useful here because they turn code design into local graphical moves:

- discs tell you how many physical qubits are used,
- charges distinguish logical states and Pauli-like actions,
- cycles reveal stabilizers,
- variable crossings create trainable code families,
- circuit identities translate a trainable graph into gates.

The three-qubit example shows a one-parameter deformation tailored to amplitude damping noise. The five-qubit example shows a five-parameter deformation that interpolates between a repetition code and the [[5,1,3]] code.

*Drawing rule for future demos.* Keep formulas outside dense graph canvases, label what each color means, and keep each diagram tied to one reading task. A reader should never have to guess whether a red mark is a fault, a parameter, or a syndrome.
