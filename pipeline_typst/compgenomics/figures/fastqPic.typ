// FASTQ 文件格式：每条读段由 4 行组成（标识、序列、+ 行、质量值）。原图 2007×472。
#set page(width: 15cm, height: 3.528cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 15.0 / 2007
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#e02050")

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(2007, 472), fill: white, stroke: none)
  // 四行文本（等宽字体）
  let lx = 700
  let lines = (
    "@HWI-EAS209_0006_FC706VJ:5:58:5894:21141#ATCACG/1",
    "TTAATTGGTAAATAAATCTCCTAATAGCTTAGATNTTACCTTNNNNNNNNNNTAGTTTCTTGAGA",
    "+HWI-EAS209_0006_FC706VJ:5:58:5894:21141#ATCACG/1",
    "efcfffffcfeffffcfffffdd'feed]`]_Ba_^__[YBBBBBBBBBRTT\\j]][ ]dddd`",
  )
  let ys = (108, 190, 276, 358)
  for (k, s) in lines.enumerate() {
    draw.content(P(lx, ys.at(k)), text(size: 6.5pt)[#s], anchor: "west")
  }
  // 左侧红色标签
  let labels = ("标识符", "序列", "+ 号与标识符", "质量分数")
  for (k, lab) in labels.enumerate() {
    draw.content(P(20, ys.at(k)), text(size: 7.2pt, fill: red)[#lab], anchor: "west")
    draw.line(P(640, ys.at(k)), P(690, ys.at(k)), stroke: 1.8pt + red)
    draw.line(P(690, ys.at(k)), P(700, ys.at(k)), stroke: 3.0pt + red)
  }
  // 红框标出序列中的碱基 T（位于第 3 个 T 附近）
  let bx = 1809
  draw.rect(P(bx, 176), P(bx + 20, 372), stroke: 1.6pt + red)
  // 底部红色注释
  draw.content(P(1880, 405), text(size: 8pt, fill: red)[碱基 T], anchor: "center")
  draw.content(P(1760, 448), text(size: 7.4pt, fill: red)[Phred 质量 \] = 29], anchor: "center")
  draw.line(P(bx + 10, 372), P(bx + 10, 392), P(1860, 400), stroke: 1.2pt + red)
})
