// =====================================================================
// 图 5.1 —— RNAP 核心酶、σ 因子与全酶，以及启动子处的转录起始示意
// 原图：pipeline_typst/bacterialgenomes/figures/fig5.1.png（1571×1022? 实际 1160×844）
// (A) RNAP 核心酶 + σ 因子 → RNAP 全酶；
// (B) 全酶结合启动子（-35、间隔 17 bp、extended -10、-10 TATAAT）。
// 蛋白质结构以彩色曲线涂鸦示意近似原图的丝带结构。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1160
#set page(width: W * 1cm, height: 844 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let mag = rgb("#c2185b")
#let steel = rgb("#5c6bc0")
#let green = rgb("#2e7d32")
#let orange = rgb("#ef6c00")

// 画一团蛋白丝带（用多条正弦曲线模拟 α 螺旋束）
#let ribbon(cx, cy, rx, ry, cols, n) = {
  for k in range(n) {
    let col = cols.at(calc.rem(k, cols.len()))
    let yb = cy - ry + (k + 0.5) * (2 * ry / n)
    let amp = 5 + 4 * calc.sin(k * 1.7)
    let prev = none
    for i in range(0, 46) {
      let t = i / 45
      let xx = cx - rx + 2 * rx * t
      let yy = yb + amp * calc.sin((t * 1080 + k * 74.5) * 1deg)
      if prev != none { draw.line(P(..prev), P(xx, yy), stroke: 1.3pt + col) }
      prev = (xx, yy)
    }
  }
}

// RNAP 核心酶示意图
#let core(cx, cy, s: 1) = {
  draw.circle(P(cx, cy), radius: (108 * s * u * 1cm, 62 * s * u * 1cm), fill: rgb("#f4f6ff"), stroke: 1.2pt + rgb("#3949ab"))
  ribbon(cx - 30 * s, cy - 6 * s, 42 * s, 42 * s, (mag, mag, rgb("#d81b60")), 8)
  ribbon(cx + 30 * s, cy, 55 * s, 40 * s, (steel, rgb("#3f51b5"), rgb("#7986cb")), 10)
  // 左侧两个小亚基
  draw.circle(P(cx - 148 * s, cy + 16 * s), radius: 16 * s * u * 1cm, stroke: 1pt + rgb("#3949ab"), fill: white)
  draw.circle(P(cx - 128 * s, cy + 38 * s), radius: 13 * s * u * 1cm, stroke: 1pt + rgb("#3949ab"), fill: white)
  ribbon(cx - 148 * s, cy + 16 * s, 9 * s, 8 * s, (mag, steel), 3)
  ribbon(cx - 128 * s, cy + 38 * s, 7 * s, 6 * s, (mag, steel), 2)
  draw.line(P(cx - 176 * s, cy - 40 * s), P(cx - 100 * s, cy - 8 * s), stroke: 1pt + rgb("#3949ab"))
  draw.line(P(cx - 176 * s, cy - 10 * s), P(cx - 100 * s, cy + 8 * s), stroke: 1pt + rgb("#3949ab"))
}

// σ 因子（橙框椭圆 + 绿/橙丝带）
#let sigma(cx, cy) = {
  draw.circle(P(cx, cy), radius: (62 * u * 1cm, 46 * u * 1cm), fill: rgb("#fff8e1"), stroke: 1.5pt + orange)
  ribbon(cx, cy, 42, 30, (green, orange, rgb("#43a047")), 6)
}

// DNA 双螺旋（绿色双臂）
#let dna(x0, y0, x1, y1, amp: 13, turns: 12) = {
  for off in (0, 14) {
    let prev = none
    for i in range(0, 121) {
      let t = i / 120
      let xx = x0 + (x1 - x0) * t
      let yy = y0 + (y1 - y0) * t + amp * calc.sin((t * turns * 360 + off * 0.42) * 1deg) - 7
      if prev != none { draw.line(P(..prev), P(xx, yy), stroke: 1.5pt + green) }
      prev = (xx, yy)
    }
  }
  // 横档
  for k in range(turns * 2 + 1) {
    let t = k / (turns * 2)
    if t <= 1 {
      let xx = x0 + (x1 - x0) * t
      let yy = y0 + (y1 - y0) * t
      draw.line(P(xx, yy + 13 * calc.sin(t * turns * 360deg) - 7), P(xx, yy - 13 * calc.sin(t * turns * 360deg) - 7), stroke: 1pt + rgb("#66bb6a"))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1160, 844), fill: white, stroke: none)

  // ================= (A) =================
  draw.content(P(30, 22), text(size: 13pt, weight: "bold")[(A)], anchor: "north-west")
  draw.content(P(205, 62), text(size: 11pt)[RNAP 核心酶], anchor: "center")
  core(205, 132, s: 0.55)
  draw.content(P(408, 128), text(size: 13pt)[+], anchor: "center")
  draw.content(P(480, 62), text(size: 11pt)[σ 因子], anchor: "center")
  sigma(480, 132)
  // 箭头
  draw.line(P(575, 132), P(680, 132), stroke: 1.2pt)
  draw.line(P(680, 132), P(666, 124), stroke: 1.2pt)
  draw.line(P(680, 132), P(666, 140), stroke: 1.2pt)
  draw.content(P(872, 62), text(size: 11pt)[RNAP 全酶], anchor: "center")
  core(872, 132, s: 0.55)
  sigma(900, 176)

  // ================= (B) =================
  draw.content(P(30, 316), text(size: 13pt, weight: "bold")[(B)], anchor: "north-west")
  core(760, 486, s: 1)
  sigma(640, 566)
  // DNA 双螺旋穿过蛋白
  dna(10, 642, 1150, 566, amp: 16, turns: 16)
  // 启动子元件盒（浅蓝圆角矩形）
  for (x0, x1, lab1, lab2) in (
    (380, 470, "−35 元件", "(TTGACA)"),
    (472, 566, "间隔区", "(17 bp)"),
    (588, 630, "示例 −10", "(TG)n"),
    (636, 716, "−10 元件", "(TATAAT)"),
  ) {
    draw.rect(P(x0, 584), P(x1, 630), radius: 8pt, fill: rgb(76, 175, 200, 45%), stroke: 1pt + rgb("#2088a8"))
    draw.content(P((x0 + x1) / 2, 668), text(size: 9.5pt)[#lab1], anchor: "center")
    draw.content(P((x0 + x1) / 2, 688), text(size: 9.5pt)[#lab2], anchor: "center")
  }
  draw.content(P(700, 810), text(size: 13pt, weight: "bold")[启动子], anchor: "center")
})
