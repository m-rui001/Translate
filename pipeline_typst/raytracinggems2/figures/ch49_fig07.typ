// ============================================================
// 图 49-7：镜面、光泽与粗糙反射对比（849×290 像素）
// 三图：Mirror Reflection（平面）、Glossy Reflection（起伏面）、
// Rough Reflection（粗糙面）；橙箭头为入射辐射，绿箭头为反射分布。
// ============================================================
#set page(width: 849pt, height: 290pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 11.5pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let orange = rgb(240, 140, 30)
#let green = rgb(110, 175, 35)

// 小波浪/锯齿表面点列
#let wave(x0, x1, y, amp, n, jitter: 0.0) = {
  let pts = ()
  for i in range(n + 1) {
    let x = x0 + (x1 - x0) * i / n
    let yy = y + amp * calc.sin(i * 2.4) + amp * jitter * calc.sin(i * 5.7)
    pts.push(P(x, yy))
  }
  pts
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 290), fill: white, stroke: none)

  // ---------- 1. Mirror Reflection ----------
  draw.line(P(18, 168), P(270, 168), stroke: 3.5pt + black)
  draw.line(P(222, 25), P(150, 164), stroke: 2.2pt + orange, mark: (end: "stealth", scale: 0.75, fill: orange))
  draw.line(P(148, 166), P(40, 50), stroke: 1.8pt + green, mark: (end: "stealth", scale: 0.7, fill: green))
  draw.content(P(144, 186), anchor: "center", text(size: 12pt)[镜面反射])
  draw.content(P(144, 203), anchor: "center", text(size: 10.5pt)[（视觉上反射并非])
  draw.content(P(144, 219), anchor: "center", text(size: 10.5pt)[与表面相连）])

  // ---------- 2. Glossy Reflection ----------
  let w2 = wave(300, 555, 168, 4, 18)
  draw.line(..w2, stroke: 3pt + black)
  draw.line(P(520, 26), P(448, 160), stroke: 2.2pt + orange, mark: (end: "stealth", scale: 0.75, fill: orange))
  // 绿瓣轮廓与三条反射箭头
  let lobe = ()
  for i in range(22) {
    let a = 2 * calc.pi * i / 22
    lobe.push(P(405 + 38 * calc.cos(a), 128 + 34 * calc.sin(a)))
  }
  draw.line(..lobe, close: true, fill: none, stroke: 1.4pt + green)
  for (tx, ty) in ((392, 96), (398, 78), (414, 62)) {
    draw.line(P(448, 160), P(tx, ty), stroke: 1.6pt + green, mark: (end: "stealth", scale: 0.6, fill: green))
  }
  draw.content(P(474, 96), anchor: "center", rotate(-52deg, reflow: true, text(size: 12pt)[辐射度]))
  draw.content(P(425, 186), anchor: "center", text(size: 12pt)[光泽反射])
  draw.content(P(425, 203), anchor: "center", text(size: 10.5pt)[（视觉上反射变得])
  draw.content(P(425, 219), anchor: "center", text(size: 10.5pt)[更接近表面）])

  // ---------- 3. Rough Reflection ----------
  let w3 = wave(590, 840, 168, 7, 20, jitter: 1.0)
  draw.line(..w3, stroke: 3pt + black)
  draw.line(P(826, 26), P(700, 160), stroke: 2.2pt + orange, mark: (end: "stealth", scale: 0.75, fill: orange))
  let lobe2 = ()
  for i in range(22) {
    let a = 2 * calc.pi * i / 22
    let x = 46 * calc.cos(a); let y = 40 * calc.sin(a)
    lobe2.push(P(665 + x * calc.cos(-0.35) - y * calc.sin(-0.35), 106 + x * calc.sin(-0.35) + y * calc.cos(-0.35)))
  }
  draw.line(..lobe2, close: true, fill: none, stroke: 1.4pt + green)
  for (tx, ty) in ((648, 96), (662, 80), (682, 72), (698, 68)) {
    draw.line(P(700, 160), P(tx, ty), stroke: 1.6pt + green, mark: (end: "stealth", scale: 0.6, fill: green))
  }
  draw.content(P(640, 68), anchor: "center", text(size: 12pt)[镜面反射瓣])
  draw.content(P(710, 186), anchor: "center", text(size: 12pt)[粗糙反射])
  draw.content(P(710, 203), anchor: "center", text(size: 10.5pt)[（视觉上反射位于表面上）])

  // 底部绿色分隔线
  draw.line(P(16, 278), P(832, 278), stroke: 5pt + rgb(0, 71, 49))
})
