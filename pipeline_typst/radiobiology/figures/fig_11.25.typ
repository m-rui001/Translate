// =====================================================================
// 图 11.25 —— 水的辐射分解（Water radiolysis）与高 Z 纳米粒子的作用：
// a  Primary Water Radiolysis：辐射 + 水 → H⁺、OH⁻、e_aq…
// b  Secondary Water Radiolysis：辐射 + 高 Z 纳米粒子（发射俄歇电子）
//    + 水 → H⁺、OH⁻、e_aq…
// c  Radical scavenging from nanoparticles：高 Z 纳米粒子清除自由基，
//    产物减少。
// 原图：fig_11.25.png（1248×650 px）
// 纯 CeTZ：水分子、纳米粒子网格、闪电、箭头与文字逐项重现。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 650
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.2pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 5.2pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let ink = rgb("#1a1a1a")
#let blue = rgb("#1a4a9a")
#let red = rgb("#c03a3a")
#let purple = rgb("#5a2a7a")
#let gold = rgb("#e0a020")
#let omol = rgb("#7a3a8a")
#let hm = rgb("#e8e8e8")

#let fpg(..pts, fill: none, stroke: none, th: 1pt) = draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
#let L(x1, y1, x2, y2, fill: ink, th: 1pt, dash: none) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: fill, thickness: th, dash: dash))
#let disc(cx, cy, r, fill: none, stroke: none, th: 1pt) = draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
// 闪电
#let bolt(x, y, h: 100) = {
  fpg(P(x, y), P(x + 30, y), P(x + 10, y + h * 0.5), P(x + 34, y + h * 0.5), P(x - 4, y + h), P(x + 10, y + h * 0.55), P(x - 8, y + h * 0.55), fill: rgb("#f08a1a"))
}
// 水分子（O 紫球 + 两个 H 灰球 + 灰键）
#let water(cx, cy, sc: 1) = {
  // 键
  L(cx - 22 * sc, cy + 18 * sc, cx, cy, fill: rgb("#c0c0c0"), th: 9pt * sc)
  L(cx + 22 * sc, cy + 18 * sc, cx, cy, fill: rgb("#c0c0c0"), th: 9pt * sc)
  disc(cx - 22 * sc, cy + 18 * sc, 15 * sc, fill: hm, stroke: rgb("#c8c8c8"), th: 1.4pt)
  T(cx - 22 * sc, cy + 18 * sc, [H], size: 5.2pt * sc)
  disc(cx + 22 * sc, cy + 18 * sc, 15 * sc, fill: hm, stroke: rgb("#c8c8c8"), th: 1.4pt)
  T(cx + 22 * sc, cy + 18 * sc, [H], size: 5.2pt * sc)
  disc(cx, cy, 22 * sc, fill: omol)
  T(cx, cy, [O], size: 7.8pt * sc, fill: white, weight: "bold")
}
// 高 Z 纳米粒子（灰色网格球 + 金色小球）
#let nano(cx, cy, r) = {
  disc(cx, cy, r, fill: rgb("#f0f0f0"), stroke: rgb("#8a8a8a"), th: 1.6pt)
  // 网格线（交叉弦）
  for i in range(-3, 4) {
    let d = i * r / 4
    let half = calc.sqrt(calc.max(r * r - d * d, 0)) * 0.96
    L(cx - half, cy + d * 0.5, cx + half, cy - d * 0.5, fill: rgb("#b0b0b0"), th: 1pt)
    L(cx + d * 0.5, cy - half, cx - d * 0.5, cy + half, fill: rgb("#b0b0b0"), th: 1pt)
  }
  // 金色小球
  for (i, (dx, dy)) in ((0, (-18, -10)), (1, (8, -16)), (2, (16, 4)), (3, (-6, 12)), (4, (-20, 8)), (5, (10, 22)), (6, (-2, -4)), (7, (24, 18)), (8, (-14, 24)), (9, (28, -12))) {
    disc(cx + dx * r / 45, cy + dy * r / 45, r * 0.14, fill: gold, stroke: rgb("#b07a10"), th: 0.8pt)
  }
}
// 产物堆叠（H+, OH-, e_aq, ....）
#let products(cx, y0, col, size: 7.15pt) = {
  T(cx, y0, [H#super[+]], size: size, fill: col, weight: "bold")
  T(cx, y0 + 35, [OH#super[-]], size: size, fill: col, weight: "bold")
  T(cx, y0 + 70, [e#sub[aq]], size: size, fill: col, weight: "bold")
  T(cx, y0 + 105, [....], size: size, fill: col, weight: "bold")
}
// 右向箭头
#let arw(x1, y1, x2, y2, th: 2pt) = {
  L(x1, y1, x2, y2, fill: ink, th: th)
  L(x2, y2, x2 - 14, y2 - 7, fill: ink, th: th)
  L(x2, y2, x2 - 14, y2 + 7, fill: ink, th: th)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= a 面板 =================
  // 淡蓝渐变背景（用三层浅色矩形近似）
  draw.rect(P(10, 42), P(495, 245), fill: rgb("#e6eef8"), stroke: none)
  draw.rect(P(10, 42), P(495, 120), fill: rgb("#d2e2f4"), stroke: none)
  draw.rect(P(10, 42), P(495, 70), fill: rgb("#bcd4ee"), stroke: none)
  T(28, 26, [a], size: 7.15pt, fill: blue, weight: "bold")
  T(250, 26, [初级水辐射分解], size: 7.15pt, fill: blue, weight: "bold")
  bolt(35, 100, h: 100)
  T(55, 270, [辐射], size: 6.5pt)
  T(108, 168, [+], size: 7.15pt)
  water(215, 165)
  T(310, 168, [+], size: 7.15pt)
  arw(325, 178, 410, 178)
  products(430, 130, blue)
  // 水中自由基点（末尾省略号后）
  T(452, 205, [•], size: 6.5pt, fill: blue)

  // ================= b 面板 =================
  draw.rect(P(530, 42), P(1240, 245), fill: rgb("#f8e8e0"), stroke: none)
  draw.rect(P(530, 42), P(1240, 120), fill: rgb("#f4d8cc"), stroke: none)
  draw.rect(P(530, 42), P(1240, 70), fill: rgb("#f0c8b8"), stroke: none)
  T(555, 26, [b], size: 7.15pt, fill: red, weight: "bold")
  T(800, 26, [次级水辐射分解], size: 7.15pt, fill: red, weight: "bold")
  bolt(565, 105, h: 95)
  T(590, 270, [辐射], size: 6.5pt)
  T(640, 168, [+], size: 7.15pt)
  nano(725, 160, 46)
  T(720, 240, [高 Z], size: 6.11pt)
  T(720, 265, [纳米粒子], size: 6.11pt)
  // 俄歇电子（虚线箭头 + 文字）
  for (x1, y1, x2, y2) in ((775, 132, 835, 100), (775, 146, 840, 125), (778, 160, 842, 150), (775, 178, 838, 185)) {
    let prev = P(x1, y1)
    for i in range(1, 11) {
      let t = i / 10
      draw.line(prev, P(x1 + (x2 - x1) * t, y1 + (y2 - y1) * t), stroke: (paint: ink, thickness: 1.4pt, dash: (array: (2.5pt, 2.5pt), phase: 0pt)))
      prev = P(x1 + (x2 - x1) * t, y1 + (y2 - y1) * t)
    }
    L(x2, y2, x2 - 9, y2 - 5, fill: ink, th: 1.4pt)
    L(x2, y2, x2 - 9, y2 + 5, fill: ink, th: 1.4pt)
  }
  T(875, 85, [俄歇], size: 6.11pt)
  T(875, 108, [电子], size: 6.11pt)
  T(910, 168, [+], size: 7.15pt)
  water(1000, 165)
  arw(1080, 178, 1150, 178)
  products(1190, 130, rgb("#a8305a"))

  // ================= c 面板 =================
  // 淡紫渐变背景
  draw.rect(P(250, 365), P(755, 560), fill: rgb("#ece4f2"), stroke: none)
  draw.rect(P(250, 365), P(755, 470), fill: rgb("#e4d8ee"), stroke: none)
  draw.rect(P(250, 365), P(755, 405), fill: rgb("#d8c8e8"), stroke: none)
  T(290, 352, [c], size: 7.15pt, fill: purple, weight: "bold")
  T(490, 352, [纳米粒子清除自由基], size: 7.15pt, fill: purple, weight: "bold")
  nano(390, 490, 55)
  T(388, 575, [高 Z], size: 6.11pt)
  T(388, 600, [纳米粒子], size: 6.11pt)
  T(465, 495, [+], size: 7.15pt)
  // 中间两列产物（蓝 / 红）
  products(515, 390, blue)
  products(540, 508, red)
  arw(600, 505, 660, 505)
  products(685, 445, purple)
})
