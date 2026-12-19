#import "figsizes.typ": figw
#import "fignums.typ": fignum
// 通用排版组件
#let partpage(num, title) = pagebreak(weak: true) + block(width: 100%, above: 5cm, below: 2cm, align(center)[
  #text(size: 13pt, fill: luma(110), tracking: 0.25em)[#num]
  #v(0.7em)
  #text(size: 25pt, weight: "bold", fill: rgb("#1f5f8b"))[#title]
])

#let fig(p, cap) = figure(
  image("figures/p" + p + ".png", width: figw.at(p)),
  caption: [图 #fignum.at(p)　#cap],
  numbering: none,
)

#let tblock(kind, num: none, body) = block(
  width: 100%, above: 0.9em, below: 0.9em, breakable: true,
  stroke: (left: 1.5pt + rgb("#1f5f8b")),
  inset: (left: 10pt, right: 4pt, y: 4pt),
  {
    text(weight: "bold", fill: rgb("#1f5f8b"))[#kind#if num != none [ #num]]
    [　#body]
  }
)
#let thm(num, body) = tblock("定理", num: num, body)
#let lem(num, body) = tblock("引理", num: num, body)
#let cor(num, body) = tblock("推论", num: num, body)

#let proof(body) = block(above: 0.45em, below: 0.8em, breakable: true)[
  #text(weight: "bold", style: "italic")[证明.] #body #h(0.2em)
]

#let ex(num, title: none, body) = block(
  width: 100%, above: 0.9em, below: 0.9em, breakable: true,
  stroke: (left: 1.5pt + rgb("#b5651d")),
  inset: (left: 10pt, right: 4pt, y: 5pt),
  [
    #text(weight: "bold", fill: rgb("#8b4513"))[练习 #num#if title != none [（#title）]]
    #body
  ]
)

#let hint(body) = block(above: 0.35em, below: 0.15em, inset: (left: 14pt), text(size: 9.2pt, fill: luma(70))[
  #text(weight: "bold", style: "italic")[提示：] #body
])

#let para(title, body) = block(above: 0.8em, below: 0.65em, breakable: true)[
  #text(weight: "bold", fill: rgb("#1f5f8b"))[#title]　#body
]

#let algobox(title: none, body) = block(
  width: 100%, above: 0.9em, below: 0.9em, breakable: true,
  stroke: 0.6pt + luma(160), inset: 7pt,
  {
    body
    if title != none {
      par(justify: false, first-line-indent: 0em, text(size: 9pt, fill: luma(70))[#title])
    }
  }
)

#let qed = box[□]

#let img(p) = align(center, image("figures/p" + p + ".png", width: figw.at(p)))

// 数学算子
#let ball = math.op("ball")
#let diam = math.op("diam")
#let dist = math.op("dist")
#let deg = math.op("deg")
#let outdegree = math.op("outdegree")
#let indegree = math.op("indegree")
#let ext = math.op("ext")
#let re = math.op("re")
#let Input = math.op("Input")
#let Output = math.op("Output")
#let States = math.op("States")
#let Msg = math.op("Msg")
#let Init = math.op("Init")
#let Send = math.op("Send")
#let Receive = math.op("Receive")
#let Id = math.op("id")
#let GF = math.op("GF")
#let Poly = math.op("Poly")
#let poly = math.op("poly")
#let PN = math.op("PN")
#let LOCAL = math.op("LOCAL")
#let CONGEST = math.op("CONGEST")
#let Pr = math.op("Pr")
