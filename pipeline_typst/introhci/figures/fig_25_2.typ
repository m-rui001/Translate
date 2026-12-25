// ============================================================
// 图 25.2 —— 视觉标记（Visual Marks：点/线/面）与
// 视觉通道（Visual Channels：位置、色相、形状、大小、方向、明度、纹理、饱和度、运动）
// 原图：figures/fig_25_2.png（1171×761 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1171
#let H = 761
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let gray = rgb("#8a8a8a")
#let gborder = (paint: rgb("#666666"), thickness: 1.5pt)

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 17pt)

// 圆（填充色 + 细边框）
#let circ(cx, cy, r, fill) = {
  draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: gborder)
}
// 方块
#let sq(x0, y0, s, fill) = {
  draw.rect(P(x0, y0), P(x0 + s, y0 + s), fill: fill, stroke: gborder)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左列：Visual Marks =================
  draw.content(P(10, 32), anchor: "west", text(size: 14.5pt, weight: "bold")[视觉标记])
  draw.content(P(10, 108), anchor: "west", text(size: 13.6pt)[点])
  draw.circle(P(130, 108), radius: 8 * u, fill: gray)
  draw.content(P(10, 210), anchor: "west", text(size: 13.6pt)[线])
  draw.line(P(120, 215), P(238, 215), stroke: (paint: gray, thickness: 3.2pt))
  draw.content(P(10, 315), anchor: "west", text(size: 13.6pt)[面])
  draw.rect(P(115, 288), P(190, 363), fill: gray, stroke: none)

  // ================= 右列：Visual Channels =================
  draw.content(P(405, 32), anchor: "west", text(size: 14.5pt, weight: "bold")[视觉通道])

  // 1. Position (x, y, x & y)
  draw.content(P(405, 104), anchor: "west", text(size: 13.6pt)[位置（x、y、x 与 y）])
  for (yy) in (45, 72, 100) {
    draw.circle(P(730, yy), radius: 8 * u, fill: gray)
  }
  draw.line(P(812, 62), P(812, 112), stroke: (paint: gray, thickness: 3pt))
  draw.line(P(840, 62), P(840, 112), stroke: (paint: gray, thickness: 3pt))
  draw.line(P(878, 66), P(878, 116), stroke: (paint: gray, thickness: 3pt))
  sq(952, 30, 40, gray)
  sq(996, 78, 38, gray)
  sq(1046, 68, 38, gray)

  // 2. Color (Hue)
  draw.content(P(405, 178), anchor: "west", text(size: 13.6pt)[颜色（色相）])
  for (i, c) in (rgb("#7bbf6a"), rgb("#c3a6d0"), rgb("#f19b4f"), rgb("#f2e34c"), rgb("#3a6fb5")).enumerate() {
    circ(710 + i * 56, 176, 24, c)
  }

  // 3. Shape
  draw.content(P(405, 252), anchor: "west", text(size: 13.6pt)[形状])
  // 三角形
  draw.line(P(712, 228), P(690, 268), P(734, 268), fill: gray, stroke: gborder, close: true)
  // 五角星
  let star = ()
  for i in range(10) {
    let a = (-90 + i * 36) * 1deg
    let rr = if calc.rem(i, 2) == 0 { 25 } else { 10.5 }
    star.push(P(772 + rr * calc.cos(a), 248 + rr * calc.sin(a)))
  }
  draw.line(..star, fill: gray, stroke: gborder, close: true)
  sq(808, 226, 42, gray)

  // 4. Size
  draw.content(P(405, 328), anchor: "west", text(size: 13.6pt)[大小])
  circ(700, 326, 6, gray)
  circ(738, 326, 12, gray)
  circ(778, 326, 21, gray)
  draw.line(P(850, 312), P(895, 312), stroke: (paint: gray, thickness: 2pt))
  draw.line(P(850, 328), P(930, 328), stroke: (paint: gray, thickness: 2.6pt))
  draw.line(P(850, 346), P(968, 346), stroke: (paint: gray, thickness: 3pt))
  sq(1014, 284, 78, gray)
  sq(1090, 300, 46, gray)
  sq(1134, 314, 24, gray)

  // 5. Orientation
  draw.content(P(405, 404), anchor: "west", text(size: 13.6pt)[方向])
  draw.line(P(696, 404), P(746, 404), stroke: (paint: gray, thickness: 3pt))
  draw.line(P(752, 392), P(794, 414), stroke: (paint: gray, thickness: 3pt))
  draw.line(P(814, 382), P(814, 414), stroke: (paint: gray, thickness: 3pt))

  // 6. Color (Value)
  draw.content(P(405, 482), anchor: "west", text(size: 13.6pt)[颜色（明度）])
  for (i, c) in (rgb("#e32222"), rgb("#cc1f1f"), rgb("#a01818"), rgb("#7a1212"), rgb("#2a1010")).enumerate() {
    circ(712 + i * 56, 478, 24, c)
  }

  // 7. Texture
  draw.content(P(405, 558), anchor: "west", text(size: 13.6pt)[纹理])
  let tx = (700, 758, 816, 874)
  for (i, x0) in tx.enumerate() {
    draw.rect(P(x0, 534), P(x0 + 46, 580), fill: rgb("#e8e8e8"), stroke: gborder)
  }
  // 纹理 1：横向短虚线
  for r in range(5) {
    for c in range(3) {
      draw.line(P(tx.at(0) + 6 + c * 12, 541 + r * 8), P(tx.at(0) + 13 + c * 12, 541 + r * 8),
        stroke: (paint: gray, thickness: 1.4pt))
    }
  }
  // 纹理 2：横向实线
  for r in range(6) {
    draw.line(P(tx.at(1) + 5, 540 + r * 7), P(tx.at(1) + 41, 540 + r * 7),
      stroke: (paint: gray, thickness: 1.4pt))
  }
  // 纹理 3：点阵
  for r in range(6) {
    for c in range(6) {
      draw.circle(P(tx.at(2) + 7 + c * 6.5, 541 + r * 6.5), radius: 1.8 * u, fill: gray)
    }
  }
  // 纹理 4：交叉网格
  for k in range(5) {
    draw.line(P(tx.at(3) + 4 + k * 9, 536), P(tx.at(3) + 4 + k * 9, 578),
      stroke: (paint: gray, thickness: 1.2pt))
    draw.line(P(tx.at(3) + 2, 540 + k * 9), P(tx.at(3) + 44, 540 + k * 9),
      stroke: (paint: gray, thickness: 1.2pt))
  }

  // 8. Color (Saturation)
  draw.content(P(405, 636), anchor: "west", text(size: 13.6pt)[颜色（饱和度）])
  for (i, c) in (rgb("#e32222"), rgb("#e84040"), rgb("#ef6e6e"), rgb("#f4a0a0"), rgb("#f8c8c8")).enumerate() {
    circ(712 + i * 56, 632, 24, c)
  }

  // 9. Motion
  draw.content(P(405, 712), anchor: "west", text(size: 13.6pt)[运动])
  circ(710, 716, 13, gray)
  circ(756, 710, 13, gray)
  // 竖直虚线箭头：右侧向上、左侧向下
  draw.line(P(756, 692), P(756, 670),
    stroke: (paint: gray, thickness: 2pt, dash: "dashed"), mark: (end: "stealth", size: 3.5pt))
  draw.line(P(710, 732), P(710, 752),
    stroke: (paint: gray, thickness: 2pt, dash: "dashed"), mark: (end: "stealth", size: 3.5pt))
}, length: 1cm)
