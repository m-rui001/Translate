// 图 2.29 —— 瞬时增长模型：20,000 人的群体在 100 代前瞬间增长到无穷大
// 原图 2219×991，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 2219
#let H = 991
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#333333")
  let h = 12pt
  // 阶梯轴
  ln((20, 610), (1330, 610), stroke: st(o, 5pt))
  ln((1330, 610), (1330, 270), stroke: st(o, 5pt))
  ln((1330, 40), (1780, 40), stroke: st(o, 5pt))
  ln((1780, 40), (1780, 860), stroke: st(o, 5pt))
  ln((20, 860), (1780, 860), stroke: st(o, 5pt))
  // 虚线上升段
  for y in (150, 220) {
    circle(1330, y, 8, fill: o)
  }
  ln((1780, 130), (1780, 730), stroke: st(o, 4pt), dash: "dashed")
  ln((1330, 270), (1330, 610), stroke: st(o, 5pt))
  // 竖直双箭头
  ln((1550, 110), (1550, 760), stroke: st(o, 4pt), mark: (start: "stealth", end: "stealth", scale: 0.7, fill: o))
  // 文字
  txt(560, 300, "群体", size: h)
  txt(540, 460, "SIZE", size: h)
  txt(540, 750, "N = 20,000", size: h)
  txt(1700, 450, "N = ∞", size: h, anchor: "west")
  txt(1720, 620, "现在", size: h, anchor: "west")
  txt(1750, 740, "DAY", size: h, anchor: "west")
  // 弯箭头指虚线
  curve(((1900, 650), (1840, 600), (1800, 630)), stroke: st(o, 4pt), mark: (end: "stealth", scale: 0.7, fill: o))
  txt(1180, 940, "T = 100", size: h)
  txt(1660, 940, "T = 0", size: h)
})
