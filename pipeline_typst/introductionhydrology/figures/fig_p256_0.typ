// =====================================================================
// 图 p256_0 —— 两个指数函数图像：(左) y = eˣ；(右) y = e⁻ˣ
// 原图：figures/fig_p256_0.png（465 × 219 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let H = 219 / 465 * W
#let u = W / 465
#let P(x, y) = (x * u, -y * u)

// 一套坐标轴：原点 (cx, cy)，每单位 s 像素
#let axes(cx, cy, s) = {
  draw.line(P(cx - 3.5 * s, cy), P(cx + 3.5 * s, cy), stroke: 0.65pt,
    mark: (end: "stealth", fill: black, scale: 0.5))
  draw.line(P(cx, cy + 2.9 * s), P(cx, cy - 2.9 * s), stroke: 0.65pt,
    mark: (end: "stealth", fill: black, scale: 0.5))
  for k in (-3, -2, -1, 1, 2, 3) {
    draw.line(P(cx + k * s, cy - 3), P(cx + k * s, cy + 3), stroke: 0.5pt)
    draw.content(P(cx + k * s, cy + 11), text(size: 5.8pt)[#k], anchor: "center")
  }
  for k in (-2, -1, 1, 2) {
    draw.line(P(cx - 3, cy - k * s), P(cx + 3, cy - k * s), stroke: 0.5pt)
    draw.content(P(cx - 8, cy - k * s), text(size: 5.8pt)[#k], anchor: "east")
  }
  draw.content(P(cx - 7, cy + 9), text(size: 5.8pt)[0], anchor: "east")
}

#context canvas({
  draw.rect(P(0, 0), P(465, 219), fill: white, stroke: none)
  let s = 26

  // 左图：y = e^x
  axes(118, 108, s)
  let p1 = ()
  for i in range(81) {
    let x = -3.4 + 4.5 * i / 80
    p1.push(P(118 + x * s, 108 - calc.exp(x) * s))
  }
  draw.line(..p1, stroke: 0.8pt)
  draw.content(P(118 + 1.85 * s, 108 - 2.2 * s), text(size: 7pt)[#emph[y] = #emph[e]#super[#emph[x]]], anchor: "west")

  // 右图：y = e^-x
  axes(352, 108, s)
  let p2 = ()
  for i in range(81) {
    let x = -1.1 + 4.5 * i / 80
    p2.push(P(352 + x * s, 108 - calc.exp(-x) * s))
  }
  draw.line(..p2, stroke: 0.8pt)
  draw.content(P(352 - 2.9 * s, 108 - 2.2 * s), text(size: 7pt)[#emph[y] = #emph[e]#super[−#emph[x]]], anchor: "west")
})
