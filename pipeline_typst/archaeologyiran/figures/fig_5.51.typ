// =====================================================================
// 图 5.51 —— 陶器组合：彩陶碗、刻纹碗与同心圆纹陶盘
// 原图：figures/fig_5.51.jpg（531×382）
// 说明：最左列为同心圆纹盘/花形纹盘（俯视）及小器座；其余四列为碗类
//       器物线图，左半外壁纹样、右半剖面轮廓；纹样以简化的线填充近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 531
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let ln = (paint: ink, thickness: 0.55pt)
#let bold = (paint: ink, thickness: 1.5pt)
#let fine = (paint: rgb("#333333"), thickness: 0.35pt)

// 斜线填充矩形
#let hatch(x1, y1, x2, y2, step: 4, col: rgb("#333333")) = {
  let w = x2 - x1
  let h = y2 - y1
  let k = -h
  while k < w {
    let xa = x1 + calc.max(k, 0)
    let ya = y1 + calc.max(-k, 0)
    let xb = x1 + calc.min(k + h, w)
    let yb = y1 + calc.min(w - k, h)
    draw.line(P(xa, ya), P(xb, yb), stroke: (paint: col, thickness: 0.35pt))
    k += step
  }
}
// 水平线填充
#let hlines(x1, y1, x2, y2, step: 3.5) = {
  let y = y1 + step
  while y < y2 {
    draw.line(P(x1, y), P(x2, y), stroke: (paint: rgb("#333333"), thickness: 0.35pt))
    y += step
  }
}
// 同心圆
#let rings(cx, cy, r0, r1, n) = {
  for k in range(0, n) {
    let r = r0 + (r1 - r0) * k / (n - 1)
    draw.circle(P(cx, cy), radius: r * u, stroke: (paint: ink, thickness: 0.5pt))
  }
}

// 简化碗：外轮廓（左半纹样区）
#let bowl(x1, x2, yt, yb, style: "car") = {
  let w = x2 - x1
  let xm = (x1 + x2) / 2
  draw.line(P(x1, yt), P(x2, yt), stroke: ln)
  if style == "round" {
    draw.line(P(x1, yt), P(x1 + w * 0.03, yt + (yb - yt) * 0.55), P(x1 + w * 0.14, yb), P(xm, yb), stroke: ln)
    draw.line(P(xm, yb), P(x2 - w * 0.14, yb), P(x2 - w * 0.03, yt + (yb - yt) * 0.55), P(x2, yt), stroke: ln)
  } else {
    draw.line(P(x1, yt), P(x1 + w * 0.10, yb - (yb - yt) * 0.15), P(x1 + w * 0.24, yb), P(xm, yb), stroke: ln)
    draw.line(P(xm, yb), P(x2 - w * 0.24, yb), P(x2 - w * 0.10, yb - (yb - yt) * 0.15), P(x2, yt), stroke: ln)
  }
  draw.line(P(xm, yt), P(xm, yb), stroke: ln)
  draw.line(P(xm + w * 0.08, yb - 2), P(xm + w * 0.20, yb - 2), stroke: ln)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左列：同心圆纹盘 =================
  // 上方大盘（中心四角星纹）
  rings(70, 52, 34, 55, 8)
  draw.line(P(70, 30), P(85, 44), P(70, 55), P(55, 44), close: true, stroke: ln)
  draw.line(P(70, 36), P(80, 46), P(70, 53), P(60, 46), close: true, stroke: ln)
  draw.line(P(54, 45), P(66, 39), P(74, 39), P(86, 45), stroke: ln)
  draw.line(P(54, 52), P(66, 46), P(74, 46), P(86, 52), stroke: ln)
  draw.circle(P(70, 44), radius: 3 * u, fill: ink, stroke: none)

  // 中部花形小盘
  rings(88, 152, 8, 15, 4)
  for k in range(0, 12) {
    let a = k * calc.pi / 6
    draw.circle(P(88 + 9.5 * calc.cos(a), 152 + 9.5 * calc.sin(a)), radius: 2 * u, fill: ink, stroke: none)
  }

  // 小器座
  draw.line(P(70, 205), P(96, 205), P(98, 213), P(92, 216), P(92, 228), P(84, 231), P(74, 228), P(74, 216), P(68, 213), close: true, stroke: ln)

  // 下方大盘
  rings(65, 272, 34, 59, 9)
  for k in range(0, 6) {
    let a = k * calc.pi / 3 + 0.3
    let x = 65 + 22 * calc.cos(a)
    let y = 272 + 22 * calc.sin(a)
    draw.line(P(65 + 7 * calc.cos(a + 0.5), 272 + 7 * calc.sin(a + 0.5)), P(x, y), stroke: ln)
  }
  draw.circle(P(65, 272), radius: 24 * u, stroke: ln)

  // ================= 第 2 列：纹样碗 =================
  let a1 = 146
  let a2 = 258
  // 碗 1
  bowl(a1, a2, 10, 38, style: "car")
  hatch(a1 + 2, 11, a1 + 34, 24, step: 3.5)
  hlines(a1 + 2, 11, a1 + 34, 24, step: 3)
  hlines(a1 + 34, 11, a2 - 1, 24, step: 2.8)
  draw.line(P(a1 + 12, 22), P(a1 + 16, 24), P(a1 + 18, 22), close: true, fill: ink, stroke: none)
  // 碗 2
  bowl(a1, a2, 62, 88, style: "car")
  hatch(a1 + 2, 63, a1 + 34, 74, step: 3.5)
  hlines(a1 + 34, 63, a2 - 1, 74, step: 2.8)
  for k in range(0, 5) {
    draw.line(P(a1 + 2, 78 + k * 2.6), P(a1 + 26, 78 + k * 2.6), stroke: fine)
    draw.line(P(a1 + 34, 78 + k * 2.6), P(a2 - 1, 78 + k * 2.6), stroke: fine)
  }
  // 碗 3（高领折腹，梯格纹）
  draw.line(P(152, 118), P(157, 140), P(168, 158), P(210, 158), P(220, 135), P(228, 119), stroke: ln)
  draw.line(P(152, 118), P(190, 118), stroke: ln)
  for k in range(0, 7) {
    draw.line(P(154 + k * 5, 120), P(164 + k * 5, 156), stroke: ln)
  }
  for k in range(0, 4) {
    draw.line(P(160, 134 + k * 7), P(212, 134 + k * 7), stroke: ln)
  }
  draw.line(P(194, 118), P(204, 158), stroke: ln)
  // 碗 4
  bowl(a1, a2, 178, 208, style: "car")
  hatch(a1 + 2, 179, a1 + 34, 191, step: 3.5)
  hlines(a1 + 34, 179, a2 - 1, 191, step: 2.8)
  for k in range(0, 6) {
    draw.line(P(a1 + 2, 195 + k * 2.2), P(a2 - 1, 195 + k * 2.2), stroke: fine)
  }

  // ================= 第 3 列：素面/刻纹碗 =================
  let b1 = 276
  let b2 = 384
  bowl(b1, b2, 8, 36, style: "car")
  draw.line(P(b1 + 14, 34), P(b1 + 22, 30), P(b2 - 18, 31), stroke: ln)
  bowl(b1, b2, 65, 96, style: "car")
  draw.line(P(b1 + 32, 88), P(b1 + 46, 78), P(b2 - 10, 82), stroke: ln)
  // 带小纹样碗
  bowl(b1, b2, 125, 158, style: "round")
  for k in range(0, 7) {
    let x = b1 + 6 + calc.rem(k, 3) * 10
    let y = 132 + k * 4
    draw.circle(P(x, y), radius: 2.6 * u, stroke: ln)
    draw.line(P(x - 3, y + 2), P(x + 3, y + 4), stroke: ln)
  }
  bowl(b1, b2, 196, 242, style: "round")
  bowl(b1, b2, 288, 336, style: "round")

  // ================= 第 4 列：彩陶/刻纹碗 =================
  let c1 = 434
  let c2 = 520
  // 碗 1 菱形纹
  bowl(c1, c2, 5, 42, style: "car")
  for k in range(0, 5) {
    let x = c1 + 4 + k * 9
    draw.line(P(x, 8), P(x + 6, 30), stroke: ln)
    draw.line(P(x + 6, 8), P(x, 30), stroke: ln)
  }
  // 碗 2 素面
  bowl(c1, c2, 68, 104, style: "car")
  // 碗 3 锯齿/三角带
  bowl(c1 - 2, c2 + 2, 128, 182, style: "car")
  for k in range(0, 5) {
    let y = 132 + k * 9
    draw.line(P(c1 + 2, y), P(c2 - 4, y), stroke: ln)
    for j in range(0, 7) {
      let x = c1 + 4 + j * 8
      draw.line(P(x, y), P(x + 4, y + 7), stroke: ln)
      draw.line(P(x + 4, y + 7), P(x + 8, y), stroke: ln)
    }
  }
  // 碗 4 十字/鸟纹（简化）
  bowl(c1, c2 + 2, 196, 252, style: "round")
  for k in range(0, 7) {
    let x = c1 + 5 + calc.rem(k, 3) * 10
    let y = 204 + k * 6.5
    draw.line(P(x, y), P(x + 6, y - 4), P(x + 10, y), P(x + 6, y + 4), close: true, stroke: ln)
  }
  draw.line(P(c1 + 22, 210), P(c1 + 42, 230), stroke: ln)
  draw.line(P(c1 + 22, 230), P(c1 + 42, 210), stroke: ln)
  draw.rect(P(c1 + 28, 214), P(c1 + 36, 226), fill: ink, stroke: none)
  // 碗 5 小杯
  bowl(c1 + 4, c2 - 2, 300, 338, style: "round")
})