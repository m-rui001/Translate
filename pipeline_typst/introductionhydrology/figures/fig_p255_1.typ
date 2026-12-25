// =====================================================================
// 图 p255_1 —— 正弦与余弦函数图像：y = sin x 与 y = cos x
// 原图：figures/fig_p255_1.png（466 × 166 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let H = 166 / 466 * W
#let u = W / 466
#let P(x, y) = (x * u, -y * u)

#let pi = calc.pi

// 画坐标轴：原点 (cx, cy)，单位 s 像素
#let axes(cx, cy, s) = {
  draw.line(P(cx - 3.45 * s, cy), P(cx + 3.55 * s, cy), stroke: 0.65pt,
    mark: (end: "stealth", fill: black, scale: 0.55))
  draw.line(P(cx, cy + 4.6 * s), P(cx, cy - 4.6 * s), stroke: 0.65pt,
    mark: (end: "stealth", fill: black, scale: 0.55))
  for k in (-4, -3, -2, -1, 1, 2, 3, 4) {
    draw.line(P(cx - 3, cy - k * s), P(cx + 3, cy - k * s), stroke: 0.5pt)
    draw.content(P(cx - 8, cy - k * s), text(size: 5.5pt)[#k], anchor: "center")
  }
  for k in (-1, 1) {
    let x = cx + k * pi * s
    draw.line(P(x, cy - 3), P(x, cy + 3), stroke: 0.5pt)
  }
  draw.content(P(cx - pi * s, cy + 11), text(size: 6pt)[−π], anchor: "center")
  draw.content(P(cx + pi * s, cy + 11), text(size: 6pt)[π], anchor: "center")
  draw.content(P(cx - 7, cy + 9), text(size: 6pt)[0], anchor: "center")
}

#let trig-pts(f, cx, cy, s, n: 160) = {
  let pts = ()
  for i in range(n + 1) {
    let x = -pi + 2 * pi * i / n
    pts.push(P(cx + x * s, cy - f(x) * s))
  }
  pts
}

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(466, 166), fill: white, stroke: none)
  let s = 27

  // 左图：y = sin x
  axes(120, 85, s)
  let p1 = trig-pts(calc.sin, 120, 85, s)
  draw.line(..p1, stroke: 0.8pt)
  draw.content(P(120 + 2.15 * s, 85 - 0.75 * s), text(size: 7.5pt)[#emph[y] = sin #emph[x]], anchor: "center")

  // 右图：y = cos x
  axes(372, 85, s)
  let p2 = trig-pts(calc.cos, 372, 85, s)
  draw.line(..p2, stroke: 0.8pt)
  draw.content(P(372 + 2.2 * s, 85 - 0.75 * s), text(size: 7.5pt)[#emph[y] = cos #emph[x]], anchor: "center")
})
