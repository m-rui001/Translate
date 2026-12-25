// 基因组区域峰分布：CTCF 与 H3K36me3 峰在 exon/intergenic/intron/tss 上的占比堆叠柱状图。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
// 颜色（ggplot 默认离散色相，近似取色）
#let col-exon = rgb("#3fa27c")
#let col-inter = rgb("#ef7448")
#let col-intron = rgb("#6c7bb8")
#let col-tss = rgb("#d067aa")
// 各实验的堆叠比例（自下而上:tss, intron, intergenic, exon）
#let data = (
  ("CTCF", (0.15, 0.44, 0.33, 0.08)),
  ("H3K36me3", (0.19, 0.26, 0.21, 0.34)),
)
#let bx0 = 168
#let bx1 = 718
#let by0 = 140
#let by1 = 760

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  // 标题（两行）
  draw.content(P(430, 38), text(size: 8.9pt)[峰在], anchor: "center")
  draw.content(P(430, 70), text(size: 8.9pt)[基因组区域], anchor: "center")
  // 网格与坐标框
  for k in range(5) {
    let yy = by1 - k * 0.25 * (by1 - by0)
    draw.line(P(bx0, yy), P(bx1, yy), stroke: 1.4pt + rgb("#dcdcdc"))
  }
  draw.line(P(bx0, by0), P(bx1, by0), P(bx1, by1), P(bx0, by1), P(bx0, by0), stroke: 1.2pt + rgb("#333333"))
  for k in range(5) {
    let yy = by1 - k * 0.25 * (by1 - by0)
    draw.line(P(bx0, yy), P(bx0 - 10, yy), stroke: 1.2pt + rgb("#333333"))
    draw.content(P(bx0 - 16, yy), text(size: 12.0pt)[#(k * 0.25)], anchor: "east")
  }
  // 柱子宽度与位置
  let barw = 168
  for (i, (name, fr)) in data.enumerate() {
    let xa = 196 + i * 240
    let yb = by1
    let segs = (col-tss, col-intron, col-inter, col-exon)
    for (j, f) in fr.enumerate() {
      let ya = yb - f * (by1 - by0)
      draw.rect(P(xa, ya), P(xa + barw, yb), fill: segs.at(j), stroke: none)
      yb = ya
    }
    draw.content(P(xa + barw / 2, by1 + 40), text(size: 12.0pt, weight: "bold")[#name], anchor: "center")
  }
  draw.content(P((bx0 + bx1) / 2, by1 + 92), text(size: 9.2pt, weight: "bold")[实验], anchor: "center")
  draw.content(P(56, (by0 + by1) / 2), text(size: 10.6pt, rot(-90deg, reflow: true)[频率]), anchor: "center")
  // 图例
  draw.content(P(772, 380), text(size: 8.9pt)[注释], anchor: "west")
  let leg = (("外显子", col-exon), ("基因间区", col-inter), ("内含子", col-intron), ("TSS", col-tss))
  for (i, (lab, col)) in leg.enumerate() {
    let yy = 424 + i * 52
    draw.rect(P(772, yy), P(822, yy + 42), fill: col, stroke: none)
    draw.content(P(834, yy + 16), text(size: 8.5pt)[#lab], anchor: "west")
  }
})
