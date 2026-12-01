// Session 5 worksheet — ANSWER KEY (teacher copy, not published). Build the PDF with:
//   quarto typst compile dna-to-protein-worksheet-solutions.typ
#set page(paper: "a4", margin: (x: 1.8cm, y: 1.3cm),
  footer: align(center, text(8pt, fill: gray)[Scientific English — Liceo Einstein · Session 5: From DNA to Protein]))
#set text(font: ("Helvetica", "Arial"), size: 10.5pt)
#set par(justify: false, leading: 0.6em)
#let blue = rgb("#1d5c9c")
#let line-space = box(width: 1fr, repeat[.])
#let section(title) = {
  v(0.35em)
  block(fill: blue, inset: (x: 8pt, y: 5pt), radius: 3pt, width: 100%,
    text(fill: white, weight: "bold", size: 12pt, title))
  v(0.3em)
}
#let mono(s) = text(font: ("Menlo", "Courier New"), size: 11pt, weight: "bold", s)

#align(center)[
  #text(18pt, weight: "bold", fill: blue)[From DNA to Protein] \
  #text(11pt)[Classroom worksheet — Session 5 — ANSWER KEY]
]
#v(0.3em)
Name: #box(width: 6cm, repeat[\_]) #h(1fr) Class: #box(width: 2cm, repeat[\_]) #h(1fr) Date: #box(width: 3cm, repeat[\_])

#section[A. True or False]
Circle *T* (true) or *F* (false). If a statement is false, rewrite it so that it is true.
#grid(columns: (1.2em, 1fr, 3.2em), gutter: 6pt, [*1.*], [Transcription takes place on the ribosome.], [*T* #h(4pt) *F*])
#v(0.1em)
#pad(left: 1.2em)[#text(fill: rgb("#2f6b1f"), weight: "bold")[F — it takes place in the nucleus (translation is on the ribosome).]]
#v(0.3em)
#grid(columns: (1.2em, 1fr, 3.2em), gutter: 6pt, [*2.*], [RNA contains uracil instead of thymine.], [*T* #h(4pt) *F*])
#v(0.1em)
#pad(left: 1.2em)[#text(fill: rgb("#2f6b1f"), weight: "bold")[T]]
#v(0.3em)
#grid(columns: (1.2em, 1fr, 3.2em), gutter: 6pt, [*3.*], [During splicing, exons are removed from the pre-mRNA.], [*T* #h(4pt) *F*])
#v(0.1em)
#pad(left: 1.2em)[#text(fill: rgb("#2f6b1f"), weight: "bold")[F — introns are removed; exons are joined.]]
#v(0.3em)
#grid(columns: (1.2em, 1fr, 3.2em), gutter: 6pt, [*4.*], [A codon is a group of three bases.], [*T* #h(4pt) *F*])
#v(0.1em)
#pad(left: 1.2em)[#text(fill: rgb("#2f6b1f"), weight: "bold")[T]]
#v(0.3em)
#grid(columns: (1.2em, 1fr, 3.2em), gutter: 6pt, [*5.*], [Each amino acid has only one codon.], [*T* #h(4pt) *F*])
#v(0.1em)
#pad(left: 1.2em)[#text(fill: rgb("#2f6b1f"), weight: "bold")[F — most amino acids have several codons.]]
#v(0.3em)
#section[B. Matching]
Write the letter of the correct definition next to each term.

#grid(columns: (3.6cm, 1.4cm, 1fr), row-gutter: 9pt, column-gutter: 6pt,
  [1. promoter], [#text(fill: rgb("#2f6b1f"), weight: "bold")[f]], [*a.* the building block of a protein],
  [2. RNA polymerase], [#text(fill: rgb("#2f6b1f"), weight: "bold")[d]], [*b.* three bases of a tRNA that pair with the mRNA],
  [3. intron], [#text(fill: rgb("#2f6b1f"), weight: "bold")[c]], [*c.* a part of a gene that is cut out of the mRNA],
  [4. exon], [#text(fill: rgb("#2f6b1f"), weight: "bold")[h]], [*d.* the enzyme that builds mRNA],
  [5. codon], [#text(fill: rgb("#2f6b1f"), weight: "bold")[g]], [*e.* the cell structure where proteins are made],
  [6. anticodon], [#text(fill: rgb("#2f6b1f"), weight: "bold")[b]], [*f.* the DNA sequence where transcription starts],
  [7. ribosome], [#text(fill: rgb("#2f6b1f"), weight: "bold")[e]], [*g.* three bases of the mRNA that mean one amino acid or stop],
  [8. amino acid], [#text(fill: rgb("#2f6b1f"), weight: "bold")[a]], [*h.* a part of a gene that stays in the mature mRNA],
)
#section[C. The language of processes]
Rewrite each sentence in the *passive* (_be_ + past participle). \
Example: _RNA polymerase copies the gene._ → _The gene is copied by RNA polymerase._
#v(0.4em)
#block(below: 0.4em)[*a.* The cell removes the introns.]
#pad(left: 1.2em)[#text(fill: rgb("#2f6b1f"), weight: "bold")[The introns are removed (by the cell).]]
#v(0.5em)
#block(below: 0.4em)[*b.* The ribosome joins the amino acids.]
#pad(left: 1.2em)[#text(fill: rgb("#2f6b1f"), weight: "bold")[The amino acids are joined by the ribosome.]]
#v(0.5em)
#block(below: 0.4em)[*c.* The mRNA carries the message to the cytoplasm.]
#pad(left: 1.2em)[#text(fill: rgb("#2f6b1f"), weight: "bold")[The message is carried to the cytoplasm by the mRNA.]]
#v(0.5em)
#pagebreak()
#section[D. Transcribe and translate]
Use the pairing rules and the codon chart.

#grid(columns: (4.8cm, 1fr), row-gutter: 9pt, align: horizon,
  [DNA template (3' → 5')], [#mono[TAC AAA CCG TTC GGA ATT]],
  [1. mRNA (5' → 3')], [#text(fill: rgb("#2f6b1f"), weight: "bold")[AUG UUU GGC AAG CCU UAA]],
  [2. Coding strand (5' → 3')], [#text(fill: rgb("#2f6b1f"), weight: "bold")[ATG TTT GGC AAG CCT TAA]],
  [3. Protein], [#text(fill: rgb("#2f6b1f"), weight: "bold")[Met – Phe – Gly – Lys – Pro – stop]],
)

#section[E. Decode the secret word]
Transcribe, then translate with the *one-letter* codes (in brackets). Ignore the first *M* (start).

Our pair: #h(4pt) A #h(10pt) B #h(10pt) C

#grid(columns: (1.2cm, 1fr), row-gutter: 9pt,
  [*A*], [#mono[TAC CCA CTC TTA CTT ACT] \ #text(fill: rgb("#2f6b1f"), weight: "bold")[mRNA AUG GGU GAG AAU GAA UGA → GENE]],
  [*B*], [#mono[TAC GAC TAA AAG CTT ATC] \ #text(fill: rgb("#2f6b1f"), weight: "bold")[mRNA AUG CUG AUU UUC GAA UAG → LIFE]],
  [*C*], [#mono[TAC AGA ACA TAG CTT TTG ACG CTC ATT] \ #text(fill: rgb("#2f6b1f"), weight: "bold")[mRNA AUG UCU UGU AUC GAA AAC UGC GAG UAA → SCIENCE]],
)
#v(0.25em)
mRNA: #line-space \
#v(0.25em)
Secret word: #line-space

#v(0.2em)
#set text(size: 7pt)
#table(columns: (1.2cm, 1fr, 1fr, 1fr, 1fr), inset: 2pt, stroke: 0.6pt + blue, align: left + horizon,
  table.header([*1st*], [*2nd: U*], [*2nd: C*], [*2nd: A*], [*2nd: G*]),
  [*U*], [UUU Phe (F) \ UUC Phe (F) \ UUA Leu (L) \ UUG Leu (L)], [UCU Ser (S) \ UCC Ser (S) \ UCA Ser (S) \ UCG Ser (S)], [UAU Tyr (Y) \ UAC Tyr (Y) \ *UAA stop* \ *UAG stop*], [UGU Cys (C) \ UGC Cys (C) \ *UGA stop* \ UGG Trp (W)],
  [*C*], [CUU Leu (L) \ CUC Leu (L) \ CUA Leu (L) \ CUG Leu (L)], [CCU Pro (P) \ CCC Pro (P) \ CCA Pro (P) \ CCG Pro (P)], [CAU His (H) \ CAC His (H) \ CAA Gln (Q) \ CAG Gln (Q)], [CGU Arg (R) \ CGC Arg (R) \ CGA Arg (R) \ CGG Arg (R)],
  [*A*], [AUU Ile (I) \ AUC Ile (I) \ AUA Ile (I) \ AUG Met (M) *start*], [ACU Thr (T) \ ACC Thr (T) \ ACA Thr (T) \ ACG Thr (T)], [AAU Asn (N) \ AAC Asn (N) \ AAA Lys (K) \ AAG Lys (K)], [AGU Ser (S) \ AGC Ser (S) \ AGA Arg (R) \ AGG Arg (R)],
  [*G*], [GUU Val (V) \ GUC Val (V) \ GUA Val (V) \ GUG Val (V)], [GCU Ala (A) \ GCC Ala (A) \ GCA Ala (A) \ GCG Ala (A)], [GAU Asp (D) \ GAC Asp (D) \ GAA Glu (E) \ GAG Glu (E)], [GGU Gly (G) \ GGC Gly (G) \ GGA Gly (G) \ GGG Gly (G)],
)
#set text(size: 10.5pt)
#section[F. Think like a scientist]
A mutation changes the mRNA codon *GAA* into *GAG*. Another changes *GAA* into *UAA*. \
Which one is more likely to damage the protein? Explain why.
#v(0.4em)
#text(fill: rgb("#2f6b1f"), weight: "bold")[GAA → UAA. GAA and GAG both mean glutamic acid (silent mutation). UAA is a stop codon, so translation stops early and the protein is too short.]
