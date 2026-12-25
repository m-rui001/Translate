// 图 2.60 —— 拷贝模型：将二倍体个体视为穿越参考面板的两条隐路径，推断定相与缺失基因型
// 原图 857×839（含正文与上下图的页面截图）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 857
#let H = 839
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 6.4pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let gr = rgb("#22a03a")
  let bl = rgb("#2834c8")
  let rd = rgb("#e04a3a")
  let o = rgb("#222222")
  let x0 = 150
  let title = (y, a, b, c, d) => {
    txt(5, y, a, size: 8.8pt, anchor: "west", fill: gr)
    txt(x0, y, b, size: 9.6pt, anchor: "west", fill: gr)
  }
  let rows = (
    "A—C—C———G———A—T———G——C———G———A—A—T",
    "A—C—C———G———A—T———G——T———G———A—T—T",
    "A—C—C———G———A—T———G——T———G———A—T—T",
    "A—C—C———G———A—T———G——T———A———A—T—T",
    "G—T—A———A———T—A———G——T———A———G—T—G",
    "G—T—A———A———T—A———G——T———A———G—T—G",
    "G—T—C———G———T—A———A——C———G———A—A—T",
    "A—C—C———G———T—A———A——C———G———A—A—T",
  )
  let drawpanel(ytop) = {
    title(ytop, "基因型", "AG——CC————TT——AG————AG—AA—TT", "", "")
    txt(5, ytop + 120, "REFERENCE", size: 8.8pt, anchor: "west")
    txt(30, ytop + 150, "PANEL", size: 8.8pt, anchor: "west")
    pl(((140, ytop + 50), (120, ytop + 110), (120, ytop + 370), (140, ytop + 430)), stroke: st(o, 2pt))
    for (i, r) in rows.enumerate() {
      txt(x0, ytop + 70 + i * 42, r, size: 8.8pt, anchor: "west", fill: o)
    }
  }
  drawpanel(25)
  // 正文
  let bodytxt = "Under the copying model, we can view the data in a diploid individual as coming from two unknown paths threading through the reference panel. The HMM machinery allows us to identify likely paths and, from this, to infer phase and missing genotypes ²⁰⁷:"
  txt(5, 430, bodytxt, size: 10pt, anchor: "north-west")
  drawpanel(535)
  // 高亮路径（蓝/红淡色条）
  rect(155, 640, 330, 664, fill: rgb("#c8c8f0").transparentize(70%), stroke: none)
  rect(540, 640, 810, 664, fill: rgb("#c8c8f0").transparentize(70%), stroke: none)
  rect(155, 725, 440, 749, fill: rgb("#f0c8c8").transparentize(75%), stroke: none)
  rect(155, 767, 700, 791, fill: rgb("#f0c8c8").transparentize(75%), stroke: none)
  // 重组率
  txt(5, 985, "重组", size: 8.8pt, anchor: "west")
  txt(55, 1010, "RATE", size: 8.8pt, anchor: "west")
  let bx0 = 150
  let bx1 = 830
  let by = 1030
  ln((bx0, by), (bx1, by), stroke: st(o, 2pt))
  ln((bx0, by + 6), (bx1, by + 6), stroke: st(o, 2pt))
  for (x, hgt, w) in ((225, 12, 5), (385, 65, 8), (600, 42, 6), (710, 18, 5)) {
    rect(x, by - hgt, x + w, by, stroke: st(o, 1.6pt))
  }
  // 推断单倍型
  txt(5, 1110, "INFERRED", size: 8.8pt, anchor: "west")
  txt(30, 1140, "单倍型", size: 8.8pt, anchor: "west")
  txt(x0, 1125, "A—C—C———G———T—A——G——T——A———A—T—T", size: 9.6pt, anchor: "west", fill: bl)
  txt(x0, 1170, "G—T—C———G———T—A——A——T——G———A—T—T", size: 9.6pt, anchor: "west", fill: rd)
})
