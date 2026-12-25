// =====================================================================
// 图 10.3 —— 疲劳裂纹尖端位错滑移、裂纹闭合、溶质原子交互与位错障碍概念图
// 原图：figures/fig_10_3.png（1013×520）
// 蓝色框为理论视角/机制，红色为 C、N 溶质原子与位错障碍
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 1013
#let H = 520
#let wcm = 15.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10.5pt, lang: "en")

#let blue = rgb("#2b7bd0")
#let red = rgb("#e03020")

// 蓝色边框 + 居中蓝字（可多行）
#let bbox(x0, y0, x1, y1, lines, size: 12.5pt) = {
  rect(x0, y0, x1, y1, fill: white, stroke: blue + 1.0pt)
  let n = lines.len()
  let lh = (size / 1pt) * 2.55
  for i in range(0, n) {
    txt((x0 + x1) / 2, (y0 + y1) / 2 + (i - (n - 1) / 2) * lh, lines.at(i), size: size, fill: blue, font: "Arial")
  }
}

// 沿线段绘制垂直短粗线（位错符号）
#let ticks(from, to, ts: (), len: 11, th: 2.1pt) = {
  let (x0, y0) = from
  let (x1, y1) = to
  let dx = x1 - x0
  let dy = y1 - y0
  let d = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / d
  let ny = dx / d
  for t in ts {
    let x = x0 + dx * t
    let y = y0 + dy * t
    draw.line(P(x - nx * len, y - ny * len), P(x + nx * len, y + ny * len), stroke: black + th)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 蓝色理论框 =================
  bbox(5, 9, 416, 65, ([裂纹尾迹残余应变],), size: 13.5pt)
  bbox(774, 50, 1006, 105, ([原子扩散],), size: 13.5pt)
  bbox(7, 139, 259, 195, ([晶体学],), size: 13.5pt)
  bbox(806, 149, 1004, 243, ([原子间], [相互作用]), size: 13.5pt)
  bbox(760, 281, 1004, 375, ([裂纹尖端], [应力梯度]), size: 13.5pt)
  bbox(8, 319, 292, 375, ([位错理论],), size: 13.5pt)
  bbox(36, 441, 292, 496, ([相变能力],), size: 13.5pt)
  bbox(706, 418, 1006, 513, ([原子–点阵], [缺陷相互作用]), size: 13.5pt)

  // ================= 裂纹闭合区（左侧楔形裂纹） =================
  let tip = (406, 255)
  // 上下裂纹面（楔形）
  draw.line(P(178, 237), P(tip.at(0), tip.at(1)), stroke: black + 1.3pt)
  draw.line(P(178, 291), P(tip.at(0), tip.at(1)), stroke: black + 1.3pt)
  // 上下边界线
  draw.line(P(178, 210), P(398, 245), stroke: black + 0.9pt)
  draw.line(P(178, 319), P(398, 269), stroke: black + 0.9pt)
  // 闭合区相向箭头
  for i in range(0, 10) {
    let x = 188 + i * 21
    let yt = 210 + (x - 178) / 220 * 35
    let yb = 319 - (x - 178) / 220 * 50
    let yf = 237 + (x - 178) / 228 * 18
    arrow((x, yt + 2), (x, yf - 2), stroke: black + 0.9pt, fill: black, head: 7, wing: 3.2)
    arrow((x, yb - 2), (x, 291 - (x - 178) / 228 * 36 + 2), stroke: black + 0.9pt, fill: black, head: 7, wing: 3.2)
  }
  txt(225, 263, [裂纹], size: 13pt, font: "Arial", rot: -6deg)
  txt(318, 210, [裂纹闭合], size: 12pt, font: "Arial")

  // ================= 位错滑移带 =================
  // 上方位错带（Planarity/Cross slip）
  draw.line(P(492, 5), P(452, 202), stroke: black + 1.6pt)
  ticks((492, 5), (452, 202), ts: (0.12, 0.22, 0.42, 0.6, 0.78, 0.95), len: 11)
  // 顶部损伤区附加位错组（Damage / e.g., vacancy）
  ticks((476, 24), (480, 60), ts: (0.2, 0.55, 0.9), len: 12, th: 2.6pt)
  draw.line(P(455, 112), P(478, 106), stroke: black + 0.8pt)
  // 下方位错带（Crack wake deformation）
  draw.line(P(416, 250), P(502, 432), stroke: black + 1.6pt)
  ticks((416, 250), (502, 432), ts: (0.4, 0.55, 0.72, 0.88), len: 11)
  ticks((420, 298), (458, 372), ts: (0.3, 0.62, 0.9), len: 11, th: 2.4pt)
  // 右侧位错带（Dislocation source）
  draw.line(P(598, 360), P(670, 110), stroke: black + 1.6pt)
  ticks((598, 360), (670, 110), ts: (0.08, 0.2, 0.36, 0.55, 0.7), len: 10)
  ticks((618, 300), (660, 155), ts: (0.2, 0.55, 0.82), len: 10, th: 2.6pt)
  circ(648, 228, 7, fill: black, stroke: none)

  // ================= 红色 C、N 与位错障碍 =================
  rect(545, 154, 615, 195, fill: white, stroke: red + 1.2pt)
  txt(580, 174, [C, N], size: 14pt, fill: red, font: "Arial")
  // 溶质原子向位错带偏聚的红色箭头
  draw.line(P(542, 172), P(492, 158), stroke: red + 1.2pt)
  draw.line(P(485, 163), P(492, 158), P(491, 151), stroke: red + 1.2pt)
  draw.line(P(605, 197), P(616, 240), P(624, 268), stroke: red + 1.2pt)
  draw.line(P(618, 267), P(624, 278), P(631, 268), stroke: red + 1.2pt)
  // 位错障碍（斜红线和标注）
  draw.line(P(374, 510), P(678, 372), stroke: red + 1.2pt)
  txt(530, 463, [位错障碍], size: 13pt, font: "Arial", rot: -22deg)

  // ================= 黑色说明文字 =================
  txt(224, 89, [平面滑移/交滑移：], size: 10.5pt, anchor: "west", font: "Arial")
  txt(224, 115, [堆垛层错能], size: 10.5pt, anchor: "west", font: "Arial")
  txt(565, 30, [损伤], size: 11.5pt, anchor: "west", font: "Arial")
  txt(565, 58, [如空位], size: 11.5pt, anchor: "west", font: "Arial")
  txt(535, 242, [裂纹尖端], size: 12pt, font: "Arial")
  txt(535, 269, [变形], size: 12pt, font: "Arial")
  txt(672, 227, [位错], size: 11.5pt, anchor: "west", font: "Arial")
  txt(672, 255, [源], size: 11.5pt, anchor: "west", font: "Arial")
  txt(360, 397, [裂纹尾迹], size: 12pt, font: "Arial")
  txt(360, 425, [变形], size: 12pt, font: "Arial")
})
