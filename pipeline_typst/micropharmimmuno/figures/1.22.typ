// =====================================================================
// 图 1.22 —— 抗原（antigen）与其表面的抗原表位（epitopes）示意
// 原图：1.22.jpg（460×232）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 460
#let H = 232
#let k = kit(W, H, wcm: 10.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 10.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9.5pt, lang: "zh")

#let grey = rgb("#e2e2e2")
#let grey-d = rgb("#9a9a9a")
#let grey-l = rgb("#f2f2f2")
#let orange = rgb("#f0b030")
#let orange-d = rgb("#c08418")
#let green = rgb("#b4d07e")
#let green-d = rgb("#7e9a4a")
#let red = rgb("#c8705a")
#let red-d = rgb("#964a38")

// 表位形状
#let cone(cx, cy, s: 42) = {
  let pts = ((cx - s * 0.55, cy + s * 0.5), (cx - s * 0.15, cy - s * 0.55), (cx + s * 0.6, cy + s * 0.25), (cx + s * 0.25, cy + s * 0.55))
  curve(pts, fill: red, stroke: st(red-d, 1.2pt), close: true)
  curve(((cx - s * 0.25, cy - s * 0.35), (cx - s * 0.02, cy), (cx + s * 0.2, cy + s * 0.35)), stroke: st(red-d, 1pt))
}
#let block(cx, cy, w: 46, h: 66, rot: -8deg) = {
  let a = rot / 1rad
  let rp(x, y) = (cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a))
  let q = (rp(-w / 2, -h / 2), rp(w / 2, -h / 2), rp(w / 2, h / 2), rp(-w / 2, h / 2))
  pl(q, fill: green, stroke: st(green-d, 1.2pt), close: true)
  // 左侧较深侧面
  let q2 = (rp(-w / 2, -h / 2), rp(-w / 2 + 8, -h / 2 + 8), rp(-w / 2 + 8, h / 2 - 8), rp(-w / 2, h / 2))
  pl(q2, fill: rgb("#9bb86a"), stroke: none, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 抗原主体：灰色椭圆盘 ----
  let body = range(48).map(i => {
    let t = i / 48 * 2 * calc.pi
    (230 + 155 * calc.cos(t), 160 + 66 * calc.sin(t))
  })
  curve(body, fill: grey, stroke: st(grey-d, 1.6pt), close: true)
  // 上表面高光
  curve(((92, 142), (124, 112), (196, 96), (280, 102), (352, 128), (368, 152)), stroke: st(grey-l, 6pt))
  curve(((90, 168), (150, 198), (240, 206), (330, 200), (380, 178)), stroke: st(grey-l, 3pt))

  // ---- 三个表位 ----
  cone(146, 124)
  circle(214, 74, 36, fill: orange, stroke: st(orange-d, 1.6pt))
  circle(204, 64, 12, fill: rgb("#f8d070"), stroke: none)
  block(318, 68)

  // ---- 引线：epitopes → 三个表位 ----
  txt(36, 14, [表位], size: 10pt)
  for (x, y) in ((132, 106), (212, 68), (310, 50)) {
    draw.line(P(80, 24), P(x, y), stroke: st(ink, 1.2pt))
  }

  // ---- 右侧大括号与 antigen 标注 ----
  draw.line(P(332, 18), P(386, 18), P(386, 92), P(398, 106), P(386, 120), P(386, 196), P(332, 196),
            stroke: st(ink, 1.4pt))
  txt(408, 110, [抗原], size: 9.4pt, anchor: "west")
})
