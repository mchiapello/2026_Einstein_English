// miniPCR "PCR Basics Worksheet" — ANSWER KEY (teacher copy, not published). Build the PDF with:
//   quarto typst compile minipcr-pcr-basics-worksheet-solutions.typ

#set page(paper: "a4", margin: (x: 1.8cm, y: 1.3cm),
  footer: align(center, text(8pt, fill: gray)[Scientific English — Liceo Einstein · Session 6 · Answer key for the miniPCR bio "PCR Basics Worksheet"]))
#set text(font: ("Helvetica", "Arial"), size: 10.5pt)
#set par(justify: false, leading: 0.6em)
#let blue = rgb("#1d5c9c")
#let green = rgb("#2f6b1f")
#let ans(body) = text(fill: green, weight: "bold", body)
#let section(title) = {
  v(0.35em)
  block(fill: blue, inset: (x: 8pt, y: 5pt), radius: 3pt, width: 100%,
    text(fill: white, weight: "bold", size: 12pt, title))
  v(0.3em)
}
#let mono(s) = text(font: ("Menlo", "Courier New"), size: 10pt, s)
#let monob(s) = text(font: ("Menlo", "Courier New"), size: 10pt, weight: "bold", s)
#let hl(s) = box(stroke: 1pt + green, inset: (x: 1pt, y: 2pt), outset: (y: 1pt), text(fill: green, weight: "bold", s))

#align(center)[
  #text(18pt, weight: "bold", fill: blue)[PCR Basics Worksheet] \
  #text(11pt)[miniPCR bio exercise — Session 6 — ANSWER KEY]
]

#section[1. Write your PCR recipe]
#table(columns: (4.4cm, 1fr), inset: 6pt, stroke: 0.6pt + blue, align: left + horizon,
  [*Ingredients*], [*Role of ingredient in reaction*],
  [1) Template DNA], [#ans[The DNA that contains the target sequence: the model that is copied.]],
  [2) #ans[Primers (forward + reverse)]], [#ans[Short single-stranded DNA pieces that pair with the two ends of the target region. They choose which region is copied and give the polymerase a starting point (a free 3' end).]],
  [3) #ans[Taq DNA polymerase]], [#ans[Heat-resistant enzyme (from _Thermus aquaticus_) that adds nucleotides to the primer and builds the new strand 5' → 3'. It survives the 95 °C steps.]],
  [4) #ans[Nucleotides (dNTPs: dATP, dTTP, dCTP, dGTP)]], [#ans[The building blocks of the new DNA strands.]],
  [5) #ans[Buffer with magnesium (MgCl#sub[2])]], [#ans[Keeps the right pH and salt conditions; Mg#super[2+] is needed for the polymerase to work.]],
)
#text(9pt)[Also accepted: water (to reach the final volume). The thermocycler is a machine, not an ingredient.]

#section[2. Base pairing — be the polymerase!]
Forward primer: #monob[5'– G A T A C –3'] pairs with #monob[3'– C T A T G –5'] = template bases 4–8 (boxed).
#v(0.3em)
#grid(columns: (3.2cm, 1fr), row-gutter: 8pt, align: horizon,
  [New DNA strand:], [#mono[5'–] #h(1.85em) #text(font: ("Menlo", "Courier New"), size: 10pt, fill: green, weight: "bold")[#underline[GATAC]GCCTGGAGTACGTAATCTCATC] #mono[–3']],
  [Template DNA:], [#mono[3'–] #mono[TAG]#hl(mono[CTATG])#mono[CGGACCTCATGCATTAGAGTAG] #mono[–5']],
)
#v(0.3em)
#ans[New strand: 5'– GATACGCCTGGAGTACGTAATCTCATC –3'] (27 nt: 5 from the primer + 22 added by Taq). \
#text(9pt)[The first three template bases (TAG) are not copied: they are on the 5' side of the primer, and the polymerase only extends towards the template's 5' end.]

#pagebreak()
#section[3. PCR primers]
Boxes show where each primer binds. #box(width: 1.4em, height: 0.8em, stroke: 1.2pt + green) = the strand the primer *binds to* (its complement); #box(width: 1.4em, height: 0.8em, stroke: (paint: green, thickness: 0.8pt, dash: "dashed")) = the same sequence as the primer, on the other strand. Students who box either one have found the right place.
#v(0.4em)
#let seqfont = ("Menlo", "Courier New")
#let rows = (
  ("ACCGTAGCTATATGCTATCGTGACGTATCGGCGCATTAATCGGGATCGAT", "TGGCATCGATATACGATAGCACTGCATAGCCGCGTAATTAGCCCTAGCTA"),
  ("AGCTCGCTAGCAGGAGAGATATCGCTCATAGCTCCGATCGATGCCGCTAA", "TCGAGCGATCGTCCTCTCTATAGCGAGTATCGAGGCTAGCTACGGCGATT"),
  ("TATAGCTCTCTGCGGATATCGCATATACCAAGGCCCTACGTATGTAGCTA", "ATATCGAGAGACGCCTATAGCGTATATGGTTCCGGGATGCATACATCGAT"),
  ("TGCGTATATCGGAGAGTCCTGGATATGGAGCTTGACTGCAGAGAGCTCGA", "ACGCATATAGCCTCTCAGGACCTATACCTCGAACTGACGTCTCTCGAGCT"),
  ("TATGCGCTTAGGCCGTATATGCTTGGGGAAAGCTCTATGTATGCTATGTG", "ATACGCGAATCCGGCATATACGAACCCCTTTCGAGATACATACGATACAC"),
  ("TGCATGTGCTATGCAACGTTCGGATTGCGTAGCAGTAATAGCGCCGATTG", "ACGTACACGATACGTTGCAAGCCTAACGCATCGTCATTATCGCGGCTAAC"),
)
// (row index, strand "top"/"bot", first base 1-based within row, last base, solid?)
#let marks = (
  (0, "top", 15, 32, false), (0, "bot", 15, 32, true),
  (5, "top", 17, 34, true), (5, "bot", 17, 34, false),
)
#let st(x) = text(font: seqfont, size: 9.5pt, tracking: 1.6pt, x)
#let strand(seq, r, which) = {
  let m = marks.filter(k => k.at(0) == r and k.at(1) == which)
  if m.len() == 0 { st(seq) } else {
    let (_, _, a, b, solid) = m.first()
    let stroke = if solid { 1.2pt + green } else { (paint: green, thickness: 0.8pt, dash: "dashed") }
    st(seq.slice(0, a - 1))
    box(stroke: stroke, outset: (x: 0.5pt, y: 3pt), text(fill: green, weight: "bold", st(seq.slice(a - 1, b))))
    st(seq.slice(b))
  }
}
#let ticks = range(1, 51).map(i => if calc.rem(i, 5) == 0 { "|" } else { "·" }).join()
#block(stroke: 0.8pt + blue, inset: (x: 10pt, y: 10pt), width: 100%)[
  #for (r, pair) in rows.enumerate() [
    #grid(columns: (1.8em, auto, 1.8em, 1fr), column-gutter: 3pt, row-gutter: 0pt, align: (left, left, left, right + horizon),
      st[5'], strand(pair.at(0), r, "top"), st[3'], grid.cell(rowspan: 3, text(9.5pt)[#((r + 1) * 50)]),
      [], text(fill: rgb("#b0b0b0"), st(ticks)), [],
      st[3'], strand(pair.at(1), r, "bot"), st[5'],
    )
    #v(0.55em)
  ]
  #align(center)[#st[Forward Primer #h(1em) 5'CTATCGTGACGTATCGGC 3'] \ #st[Reverse Primer #h(1em) 5'TGCTACGCAATCCGAACG 3']]
]
#v(0.4em)
- *Forward primer* (5'CTATCGTGACGTATCGGC 3') has the same sequence as the *top strand, bases 15–32* (row 1), so it *binds to the bottom strand* there and is extended to the right.
- *Reverse primer* (5'TGCTACGCAATCCGAACG 3'): its reverse complement, 5'CGTTCGGATTGCGTAGCA 3', is the *top strand, bases 267–284* (row 6), so it *binds to the top strand* there and is extended to the left.
#v(0.3em)
Expected PCR product: #ans[284 − 15 + 1 = 270 bp] (from the first base of the forward primer to the last base of the reverse primer site).

#pagebreak()
#section[4. PCR and exponential growth]
Copies after _n_ cycles = 2#super[_n_] (starting from one molecule).
#v(0.2em)
#let cell(x) = ans(text(8pt, x))
#table(columns: (2.2cm,) + (1fr,)*8, inset: (x: 2pt, y: 4pt), stroke: 0.6pt + blue, align: center + horizon,
  [*Cycle*], [1], [2], [3], [4], [5], [6], [7], [8],
  [*Copies*], [2], [4], [8], [16], [32], cell[64], cell[128], cell[256],
  [*Cycle*], [9], [10], [11], [12], [13], [14], [15], [16],
  [*Copies*], cell[512], cell[1,024], cell[2,048], cell[4,096], cell[8,192], cell[16,384], cell[32,768], cell[65,536],
  [*Cycle*], [17], [18], [19], [20], [21], [22], [23], [24],
  [*Copies*], cell[131,072], cell[262,144], cell[524,288], cell[1,048,576], cell[2,097,152], cell[4,194,304], cell[8,388,608], cell[16,777,216],
  [*Cycle*], [25], [26], [27], [28], [29], [30], [], [],
  [*Copies*], cell[33,554,432], cell[67,108,864], cell[134,217,728], cell[268,435,456], cell[536,870,912], cell[1,073,741,824], [], [],
)
After 30 cycles: #ans[2#super[30] = 1,073,741,824 — about one billion copies for every starting molecule.]

#v(0.4em)
*Graph (expected shape)*
#v(0.2em)
#let W = 14cm
#let H = 5cm
#let px(n) = W * n / 30
#let py(n) = H - H * calc.pow(2, n) / calc.pow(2, 30)
#align(center)[#box(width: W + 1.8cm, height: H + 1.1cm)[
  #place(dx: 1.6cm, dy: 0cm, box(width: W, height: H)[
    #for i in range(0, 31, step: 5) { place(dx: px(i), dy: 0cm, line(length: H, angle: 90deg, stroke: 0.3pt + gray)) }
    #for j in range(0, 6) { place(dx: 0cm, dy: H * j / 5, line(length: W, stroke: 0.3pt + gray)) }
    #place(line(start: (0cm, H), end: (W, H), stroke: 0.8pt))
    #place(line(start: (0cm, 0cm), end: (0cm, H), stroke: 0.8pt))
    #place(curve(stroke: 1.6pt + green,
      curve.move((px(0), py(0))),
      ..range(1, 31).map(n => curve.line((px(n), py(n))))))
    #for i in range(0, 31, step: 5) { place(dx: px(i) - 0.3cm, dy: H + 0.12cm, box(width: 0.6cm, align(center, text(8pt)[#i]))) }
    #for j in range(0, 6) { place(dx: -1.6cm, dy: H - H * j / 5 - 0.18cm, box(width: 1.5cm, align(right, text(8pt)[#if j == 0 [0] else [#(j * 200) M]]))) }
  ])
  #place(dx: 1.6cm, dy: H + 0.6cm, box(width: W, align(center, text(9pt)[PCR cycle  (y-axis: copies of DNA, M = million)])))
]]
#text(9pt)[The curve is exponential (J-shaped): it is almost flat for the first \~20 cycles and then rises very steeply, because each cycle doubles the number of copies. Real PCR reaches a plateau when primers and dNTPs run out.]

#section[5. PCR story board]
#table(columns: (3.4cm, 2.6cm, 1fr), inset: 6pt, stroke: 0.6pt + blue, align: left + horizon,
  [*Name of step*], [*Temperature*], [*Description*],
  [#ans[1. Denaturation]], [#ans[94–95 °C]], [#ans[In the #underline[thermocycler] the heat breaks the hydrogen bonds between the two strands of the #underline[template] DNA: the double helix separates into two single strands (#underline[denaturation]).]],
  [#ans[2. Annealing]], [#ans[≈ 50–65 °C (typically 55–60 °C)]], [#ans[The temperature goes down and the forward and reverse #underline[primers] bind (base-pair) to their complementary sequences on the single strands (#underline[annealing]).]],
  [#ans[3. Extension]], [#ans[72 °C]], [#ans[#underline[Taq DNA polymerase] starts at each primer and adds #underline[dNTPs] to build the new complementary strand 5' → 3' (#underline[extension]). The cycle is repeated 25–35 times: the target doubles each cycle (#underline[amplification]).]],
)

#pagebreak()
#section[6. DNA replication vs PCR]
#table(columns: (1fr, 1fr), inset: 6pt, stroke: 0.6pt + blue, align: left + horizon,
  [*DNA replication in cell*], [*PCR*],
  [The hydrogen bonds between the two strands of DNA are broken by the enzyme DNA helicase.], [#ans[The hydrogen bonds are broken by heat (≈ 95 °C, denaturation). No helicase is needed.]],
  [Replication begins at short RNA primers that bind to the DNA. The RNA primers are later removed and replaced with DNA.], [#ans[Synthesis begins at short DNA primers, designed and made in the lab and added to the tube. They are not removed: they become part of the PCR product.]],
  [Typically occurs at 37 °C (body temperature).], [#ans[Cycles through several temperatures (95 °C → ≈ 55–60 °C → 72 °C) in a thermocycler, so it needs a heat-stable polymerase (Taq).]],
  [Makes a single copy of all of the DNA in the nucleus.], [#ans[Copies only one short target region (between the two primers), but makes billions of copies: the number doubles every cycle.]],
)

#section[7. PCR Glossary]
#table(columns: (1fr, 1fr), inset: 6pt, stroke: 0.6pt + gray, align: left + top,
  [*Annealing:* #ans[the cooling step in which the primers bind to their complementary sequences on the single-stranded template.]],
  [*PCR product:* #ans[the many copies of the target DNA made by PCR (the amplicon); its two ends are the primer sequences.]],
  [*Base pair:* #ans[two complementary bases on opposite strands joined by hydrogen bonds (A–T, G–C); also the unit of DNA length (bp).]],
  [*Primer:* #ans[a short single-stranded piece of DNA (≈ 20 nucleotides) that binds to the template and shows the polymerase where to start.]],
  [*Denaturation:* #ans[the step in which heat (≈ 95 °C) separates double-stranded DNA into two single strands.]],
  [*Taq DNA polymerase:* #ans[a heat-resistant DNA polymerase from the hot-spring bacterium _Thermus aquaticus_; it builds new DNA in PCR.]],
  [*Extension:* #ans[the step (72 °C) in which the polymerase adds nucleotides to the primer and builds the new strand.]],
  [*Template DNA:* #ans[the starting DNA that contains the sequence we want to copy.]],
  [*Nucleotide:* #ans[the building block of DNA: a sugar (deoxyribose), a phosphate group and a base (A, T, C or G).]],
  [*Thermocycler:* #ans[the machine that automatically heats and cools the tubes through the PCR steps, cycle after cycle.]],
)
