// Session 6 worksheet — ANSWER KEY (teacher copy, not published). Build the PDF with:
//   quarto typst compile dna-toolbox-worksheet-solutions.typ

#set page(paper: "a4", margin: (x: 1.8cm, y: 1.3cm),
  footer: align(center, text(8pt, fill: gray)[Scientific English — Liceo Einstein · Session 6: The DNA Toolbox]))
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
  #text(18pt, weight: "bold", fill: blue)[The DNA Toolbox] \
  #text(11pt)[Classroom worksheet — Session 6 — ANSWER KEY]
]
#v(0.3em)
Name: #box(width: 6cm, repeat[\_]) #h(1fr) Class: #box(width: 2cm, repeat[\_]) #h(1fr) Date: #box(width: 3cm, repeat[\_])

#section[A. True or False]
Circle *T* (true) or *F* (false). If a statement is false, rewrite it so that it is true.
#grid(columns: (1.2em, 1fr, 3.2em), gutter: 6pt, [*1.*], [PCR makes many copies of one piece of DNA.], [*T* #h(4pt) *F*])
#pad(left: 1.2em)[#text(fill: rgb("#2f6b1f"), weight: "bold")[T]]
#grid(columns: (1.2em, 1fr, 3.2em), gutter: 6pt, [*2.*], [In a gel, large DNA fragments move faster than small ones.], [*T* #h(4pt) *F*])
#pad(left: 1.2em)[#text(fill: rgb("#2f6b1f"), weight: "bold")[F — small fragments move faster (large ones are slower).]]
#grid(columns: (1.2em, 1fr, 3.2em), gutter: 6pt, [*3.*], [DNA moves towards the positive electrode because it is negatively charged.], [*T* #h(4pt) *F*])
#pad(left: 1.2em)[#text(fill: rgb("#2f6b1f"), weight: "bold")[T]]
#grid(columns: (1.2em, 1fr, 3.2em), gutter: 6pt, [*4.*], [Restriction enzymes join pieces of DNA together.], [*T* #h(4pt) *F*])
#pad(left: 1.2em)[#text(fill: rgb("#2f6b1f"), weight: "bold")[F — they cut DNA; DNA ligase joins the pieces.]]
#grid(columns: (1.2em, 1fr, 3.2em), gutter: 6pt, [*5.*], [Taq polymerase is destroyed at 95 °C.], [*T* #h(4pt) *F*])
#pad(left: 1.2em)[#text(fill: rgb("#2f6b1f"), weight: "bold")[F — it comes from a hot-spring bacterium and survives high temperatures.]]
#section[B. Matching]
Write the letter of the correct definition next to each term.

#grid(columns: (3.6cm, 1.4cm, 1fr), row-gutter: 9pt, column-gutter: 6pt,
  [1. primer], [#text(fill: rgb("#2f6b1f"), weight: "bold")[b]], [*a.* a small circle of DNA found in bacteria],
  [2. Taq polymerase], [#text(fill: rgb("#2f6b1f"), weight: "bold")[f]], [*b.* a short piece of DNA that shows the polymerase where to start],
  [3. denaturation], [#text(fill: rgb("#2f6b1f"), weight: "bold")[e]], [*c.* a set of DNA fragments of known size, used as a ruler],
  [4. agarose], [#text(fill: rgb("#2f6b1f"), weight: "bold")[g]], [*d.* a protein that cuts DNA at a specific sequence],
  [5. DNA ladder], [#text(fill: rgb("#2f6b1f"), weight: "bold")[c]], [*e.* the PCR step in which heat separates the two strands],
  [6. restriction enzyme], [#text(fill: rgb("#2f6b1f"), weight: "bold")[d]], [*f.* a heat-resistant enzyme that builds new DNA in PCR],
  [7. DNA ligase], [#text(fill: rgb("#2f6b1f"), weight: "bold")[h]], [*g.* a jelly made from seaweed, through which DNA moves],
  [8. plasmid], [#text(fill: rgb("#2f6b1f"), weight: "bold")[a]], [*h.* an enzyme that joins two pieces of DNA together],
)
#section[C. The language of comparison]
Complete with the *comparative* form of the adjective in brackets. \
Short adjectives: _small_ → _smaller_. Long adjectives: _important_ → _more important_.
#v(0.2em)
*a.* Small fragments move #text(fill: rgb("#2f6b1f"), weight: "bold")[faster] (fast) than large fragments. \
*b.* A 700 bp fragment is #text(fill: rgb("#2f6b1f"), weight: "bold")[longer] (long) than a 300 bp fragment. \
*c.* Today, reading a genome is #text(fill: rgb("#2f6b1f"), weight: "bold")[much cheaper] (cheap) than in 2003. \
*d.* Sequencing by synthesis is #text(fill: rgb("#2f6b1f"), weight: "bold")[quicker] (quick) than Sanger sequencing. \
*e.* CRISPR is #text(fill: rgb("#2f6b1f"), weight: "bold")[more precise] (precise) than older methods of changing genes. \
#pagebreak()
#section[D. PCR]
*1. Be the polymerase.* Find where the primer binds, then build the new strand (5' → 3').

#grid(columns: (4.2cm, 1fr), row-gutter: 9pt, align: horizon,
  [Primer], [#mono[5'– G C C G –3']],
  [Template], [#mono[3'– T A C G G C A T G C T A A G C T T C –5']],
  [New strand], [#text(fill: rgb("#2f6b1f"), weight: "bold")[5'– G C C G T A C G A T T C G A A G –3']],
)
#v(0.3em)
*2. Count the copies.* You start with *one* molecule of DNA. Complete the table.
#v(0.2em)
#table(columns: (2.6cm,) + (1fr,)*7, inset: 5pt, stroke: 0.6pt + blue, align: center + horizon,
  [*Cycle*], [1], [2], [3], [4], [5], [10], [20],
  [*Copies*], [2], [4], [#text(fill: rgb("#2f6b1f"), weight: "bold")[8]], [#text(fill: rgb("#2f6b1f"), weight: "bold")[16]], [#text(fill: rgb("#2f6b1f"), weight: "bold")[32]], [#text(fill: rgb("#2f6b1f"), weight: "bold")[1,024]], [#text(fill: rgb("#2f6b1f"), weight: "bold")[≈ 1 million]],
)
#section[E. Read the gel]
#grid(columns: (8.6cm, 1fr), column-gutter: 10pt,
  [#pad(left: 1.4cm)[#box(width: 7.0cm)[#text(9pt, weight: "bold")[#h(0.75cm) ladder #h(0.55cm) 1 #h(1.15cm) 2 #h(1.15cm) 3 ]] \
#box(width: 7.0cm, height: 3.9cm, fill: rgb("#eef3f7"), stroke: 0.8pt + rgb("#9fb6c8"))[
  #place(dx: 0.75cm, dy: 0.12cm, rect(width: 0.9cm, height: 0.14cm, fill: rgb("#5d7489")))
  #place(dx: 2.15cm, dy: 0.12cm, rect(width: 0.9cm, height: 0.14cm, fill: rgb("#5d7489")))
  #place(dx: 3.55cm, dy: 0.12cm, rect(width: 0.9cm, height: 0.14cm, fill: rgb("#5d7489")))
  #place(dx: 4.95cm, dy: 0.12cm, rect(width: 0.9cm, height: 0.14cm, fill: rgb("#5d7489")))
  #place(dx: 0.75cm, dy: 0.60cm, rect(width: 0.9cm, height: 0.1cm, fill: rgb("#4b3a8c")))
  #place(dx: -1.3cm, dy: 0.48cm, box(width: 1.15cm, align(right, text(8pt)[1000 bp])))
  #place(dx: 0.75cm, dy: 1.05cm, rect(width: 0.9cm, height: 0.1cm, fill: rgb("#4b3a8c")))
  #place(dx: -1.3cm, dy: 0.93cm, box(width: 1.15cm, align(right, text(8pt)[700 bp])))
  #place(dx: 0.75cm, dy: 1.47cm, rect(width: 0.9cm, height: 0.1cm, fill: rgb("#4b3a8c")))
  #place(dx: -1.3cm, dy: 1.35cm, box(width: 1.15cm, align(right, text(8pt)[500 bp])))
  #place(dx: 0.75cm, dy: 2.12cm, rect(width: 0.9cm, height: 0.1cm, fill: rgb("#4b3a8c")))
  #place(dx: -1.3cm, dy: 2.00cm, box(width: 1.15cm, align(right, text(8pt)[300 bp])))
  #place(dx: 0.75cm, dy: 2.63cm, rect(width: 0.9cm, height: 0.1cm, fill: rgb("#4b3a8c")))
  #place(dx: -1.3cm, dy: 2.51cm, box(width: 1.15cm, align(right, text(8pt)[200 bp])))
  #place(dx: 0.75cm, dy: 3.50cm, rect(width: 0.9cm, height: 0.1cm, fill: rgb("#4b3a8c")))
  #place(dx: -1.3cm, dy: 3.38cm, box(width: 1.15cm, align(right, text(8pt)[100 bp])))
  #place(dx: 2.15cm, dy: 1.45cm, rect(width: 0.9cm, height: 0.14cm, fill: rgb("#4b3a8c")))
  #place(dx: 3.55cm, dy: 2.10cm, rect(width: 0.9cm, height: 0.14cm, fill: rgb("#4b3a8c")))
  #place(dx: 3.55cm, dy: 2.61cm, rect(width: 0.9cm, height: 0.14cm, fill: rgb("#4b3a8c")))
  #place(dx: 4.95cm, dy: 0.58cm, rect(width: 0.9cm, height: 0.14cm, fill: rgb("#4b3a8c")))
]]],
  [
1. How big is the fragment in lane 1? \
#text(fill: rgb("#2f6b1f"), weight: "bold")[500 bp]
#v(0.25em)
2. The DNA of lane 1 was cut once with a restriction enzyme and loaded in lane 2. How big are the two fragments? Do they add up? \
#text(fill: rgb("#2f6b1f"), weight: "bold")[300 bp and 200 bp; 300 + 200 = 500 bp, yes.]
#v(0.25em)
3. Which fragment travelled the farthest? Why? \
#text(fill: rgb("#2f6b1f"), weight: "bold")[The 200 bp fragment (lane 2): it is the smallest, so it moves through the gel most easily.]
#v(0.25em)
  ],
)
#section[F. Cut with EcoRI]
EcoRI cuts between *G* and *AATTC* (#mono[G | AATTC]). Draw a line where it cuts this DNA.
#v(0.2em)
#align(center)[#mono[5'– A T C G G A A T T C T A G C C T A G A A T T C C A –3']]
#v(0.2em)
How many fragments? #text(fill: rgb("#2f6b1f"), weight: "bold")[3] #h(1fr) How many bases in each? #text(fill: rgb("#2f6b1f"), weight: "bold")[5, 13 and 7 (ATCGG | AATTCTAGCCTAG | AATTCCA)]
#section[G. Think like a scientist]
Doctors edit the blood stem cells of a patient with sickle-cell disease. A scientist edits the DNA of an embryo. \
Give *one* important difference between the two. Use _because_.
#v(0.3em)
#text(fill: rgb("#2f6b1f"), weight: "bold")[Changes in an embryo are in every cell and are passed on to the children and grandchildren, because they also reach the egg or sperm cells; the edit of blood stem cells stays in the patient only. Also: the embryo cannot give consent, and the risks are not yet known.]
