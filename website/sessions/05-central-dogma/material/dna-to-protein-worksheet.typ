// Session 5 worksheet. Build the PDF with:
//   quarto typst compile dna-to-protein-worksheet.typ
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
  #text(11pt)[Classroom worksheet — Session 5]
]
#v(0.3em)
Name: #box(width: 6cm, repeat[\_]) #h(1fr) Class: #box(width: 2cm, repeat[\_]) #h(1fr) Date: #box(width: 3cm, repeat[\_])

#section[A. True or False]
Circle *T* (true) or *F* (false). If a statement is false, rewrite it so that it is true.
#grid(columns: (1.2em, 1fr, 3.2em), gutter: 6pt, [*1.*], [Transcription takes place on the ribosome.], [*T* #h(4pt) *F*])
#v(0.1em)
#pad(left: 1.2em)[#line-space]
#v(0.3em)
#grid(columns: (1.2em, 1fr, 3.2em), gutter: 6pt, [*2.*], [RNA contains uracil instead of thymine.], [*T* #h(4pt) *F*])
#v(0.1em)
#pad(left: 1.2em)[#line-space]
#v(0.3em)
#grid(columns: (1.2em, 1fr, 3.2em), gutter: 6pt, [*3.*], [During splicing, exons are removed from the pre-mRNA.], [*T* #h(4pt) *F*])
#v(0.1em)
#pad(left: 1.2em)[#line-space]
#v(0.3em)
#grid(columns: (1.2em, 1fr, 3.2em), gutter: 6pt, [*4.*], [A codon is a group of three bases.], [*T* #h(4pt) *F*])
#v(0.1em)
#pad(left: 1.2em)[#line-space]
#v(0.3em)
#grid(columns: (1.2em, 1fr, 3.2em), gutter: 6pt, [*5.*], [Each amino acid has only one codon.], [*T* #h(4pt) *F*])
#v(0.1em)
#pad(left: 1.2em)[#line-space]
#v(0.3em)
#section[B. Matching]
Write the letter of the correct definition next to each term.

#grid(columns: (3.6cm, 1.4cm, 1fr), row-gutter: 9pt, column-gutter: 6pt,
  [1. promoter], [\_\_\_\_], [*a.* the building block of a protein],
  [2. RNA polymerase], [\_\_\_\_], [*b.* three bases of a tRNA that pair with the mRNA],
  [3. intron], [\_\_\_\_], [*c.* a part of a gene that is cut out of the mRNA],
  [4. exon], [\_\_\_\_], [*d.* the enzyme that builds mRNA],
  [5. codon], [\_\_\_\_], [*e.* the cell structure where proteins are made],
  [6. anticodon], [\_\_\_\_], [*f.* the DNA sequence where transcription starts],
  [7. ribosome], [\_\_\_\_], [*g.* three bases of the mRNA that mean one amino acid or stop],
  [8. amino acid], [\_\_\_\_], [*h.* a part of a gene that stays in the mature mRNA],
)
#section[C. The language of processes]
Rewrite each sentence in the *passive* (_be_ + past participle). \
Example: _RNA polymerase copies the gene._ → _The gene is copied by RNA polymerase._
#v(0.4em)
#block(below: 0.4em)[*a.* The cell removes the introns.]
#pad(left: 1.2em)[#line-space]
#v(0.5em)
#block(below: 0.4em)[*b.* The ribosome joins the amino acids.]
#pad(left: 1.2em)[#line-space]
#v(0.5em)
#block(below: 0.4em)[*c.* The mRNA carries the message to the cytoplasm.]
#pad(left: 1.2em)[#line-space]
#v(0.5em)
#pagebreak()
#section[D. Transcribe and translate]
Use the pairing rules and the codon chart.

#grid(columns: (4.8cm, 1fr), row-gutter: 9pt, align: horizon,
  [DNA template (3' → 5')], [#mono[TAC AAA CCG TTC GGA ATT]],
  [1. mRNA (5' → 3')], [#line-space],
  [2. Coding strand (5' → 3')], [#line-space],
  [3. Protein], [#line-space],
)

#section[E. Decode the secret word]
Transcribe, then translate with the *one-letter* codes (in brackets). Ignore the first *M* (start).

Our pair: #h(4pt) A #h(10pt) B #h(10pt) C

#grid(columns: (1.2cm, 1fr), row-gutter: 9pt,
  [*A*], [#mono[TAC ACG CTT GAA AAC ATC]],
  [*B*], [#mono[TAC TGT GCG CGC TAA TGG ACT]],
  [*C*], [#mono[TAC TCA GGT GAG TAG ACA CTC ATT]],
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
#line-space \
#v(0.4em)
#line-space
