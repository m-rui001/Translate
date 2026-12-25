// =====================================================================
// 图 7.14 —— 相对密度—微观组织—几何形状与材料性能关系的三角示意
// 原图：figures/fig7.14.jpg（409×341）
// 结构：顶部 R&D 标志；黄色三角形内部写 材料 性能，
//       三顶点分别为 相对密度、微观组织、几何，
//       边外有双向箭头表示两两相互影响。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 409
#let H = 341
#let kit = kit(W, H, wcm: 10.0)
#let (P, rect, ln, pl, txt, u) = (kit.P, kit.rect, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 10.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let gold = rgb("#d9a521")
#let teal = rgb("#188a8a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 顶部 R&D 标志（金色衬线大字）
  draw.content(P(112, 42), anchor: "center", text(size: 44pt, fill: gold, weight: "bold")[R])
  draw.content(P(200, 46), anchor: "center", text(size: 44pt, fill: gold, weight: "bold")[&])
  draw.content(P(290, 42), anchor: "center", text(size: 44pt, fill: gold, weight: "bold")[D])
  // 三角形（黄色填充、黑边）
  let top = (209, 122)
  let bl = (94, 295)
  let br = (330, 295)
  pl((top, bl, br), close: true, fill: rgb("#f5e04e"), stroke: 1.0pt + black)
  // 顶点文字
  txt(209, 104, [相对密度], size: 11pt, fill: rgb("#333333"))
  txt(63, 318, [微观组织], size: 11pt, fill: rgb("#333333"))
  txt(356, 318, [几何], size: 11pt, fill: rgb("#333333"))
  // 内心文字（青色粗体两行）
  txt(209, 208, [材料], size: 15pt, fill: teal, weight: "bold")
  txt(209, 232, [性能], size: 15pt, fill: teal, weight: "bold")
  // 两侧双箭头
  ln((169, 148), (62, 288), stroke: st(rgb("#222222"), 1.0pt), mark: (start: "stealth", end: "stealth", scale: 0.5))
  ln((250, 148), (350, 288), stroke: st(rgb("#222222"), 1.0pt), mark: (start: "stealth", end: "stealth", scale: 0.5))
  // 底边双箭头
  ln((112, 318), (300, 318), stroke: st(rgb("#222222"), 1.0pt), mark: (start: "stealth", end: "stealth", scale: 0.5))
})
