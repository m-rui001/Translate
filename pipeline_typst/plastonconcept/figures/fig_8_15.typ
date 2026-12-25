// =====================================================================
// 图 8.15 —— 原位 TEM 微柱压缩的真应力-应变曲线（a）与不同时刻形貌（b–f）
// 原图：figures/fig_8_15.png（1018×687）
// 曲线 P1（黑圆点）与 P2（灰圆点）；(b)–(f) 为 27.3 s、73.4 s、78.67 s、
// 92.5 s、127.1 s 的 TEM 矢量示意（保留 200 nm 标尺、carbon layer、111 与白箭头）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_p2r2.typ": p2-kit

#let W = 1018
#let H = 687
#let wcm = 14.0
#let (u, P, ln, rect, circ, ell, txt, arrow, marker, err) = p2-kit(W, H, wcm: wcm)

// (a) 坐标映射：x 60–320（0–0.30），y 290（0）–40（1.4 GPa）
#let px(v) = 60 + v / 0.30 * 260
#let py(v) = 290 - v / 1.4 * 240

// TEM 微柱示意框
#let tem-panel(x0, y0, x1, y1, stage: 0) = {
  let w = x1 - x0
  let h = y1 - y0
  rect(x0, y0, x1, y1, fill: rgb("#111111"), stroke: none)
  // 试样块（占左侧大部分）
  ln(((x0 + w * 0.08, y0 + h * 0.04), (x0 + w * 0.86, y0 + h * 0.05), (x0 + w * 0.84, y0 + h * 0.96), (x0 + w * 0.08, y0 + h * 0.94)), close: true, fill: rgb("#787878"), stroke: none)
  // 左侧倾斜亮区
  ln(((x0 + w * 0.08, y0 + h * 0.3), (x0 + w * 0.42, y0 + h * 0.45), (x0 + w * 0.42, y0 + h * 0.95), (x0 + w * 0.08, y0 + h * 0.94)), close: true, fill: rgb("#969696"), stroke: none)
  // 滑移线 / 位错缠结（随时刻加密）
  let n = (0, 4, 12, 15, 18, 20).at(stage)
  for i in range(0, n) {
    let t = (i + 0.5) / n
    let xa = x0 + w * (0.30 + 0.42 * t) + 10 * calc.sin(i * 1.7)
    let ya = y0 + h * (0.10 + 0.50 * calc.rem(i * 0.37, 1.0))
    let xb = xa + w * 0.10 * calc.sin(i * 2.1 + 0.5)
    let yb = ya + h * 0.34
    draw.line(P(xa, ya), P(xb, yb), stroke: rgb("#2c2c2c") + (if stage >= 4 { 2.2pt } else { 1.5pt }))
  }
  if stage == 1 {
    // 熔丝/缺陷亮点
    for i in range(0, 30) {
      circ(x0 + w * (0.12 + 0.7 * calc.rem(i * 0.37, 1.0)), y0 + h * (0.08 + 0.82 * calc.rem(i * 0.61, 1.0)), 2.0, fill: rgb("#4a4a4a"), stroke: none)
    }
  }
  // 标尺白框
  let bx0 = x1 - w * 0.35
  let by0 = y1 - h * 0.16
  rect(bx0, by0, x1 - 1, y1 - 1, fill: white, stroke: none)
  txt(bx0 + w * 0.17, by0 + h * 0.07, [200 nm], size: 11pt)
}

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 11pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ======================= (a) 应力-应变曲线 =======================
  txt(8, 34, [(a)], size: 14pt)
  rect(60, 50, 320, 290, stroke: black + 1.4pt)
  let xlab = ("0.00", "0.05", "0.10", "0.15", "0.20", "0.25", "0.30")
  let ylab = ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0", "1.2", "1.4")
  for i in range(0, 7) {
    let v = i * 0.05
    draw.line(P(px(v), 290), P(px(v), 290 - 7), stroke: black + 1.1pt)
    txt(px(v), 305, xlab.at(i), size: 7.2pt)
  }
  for i in range(0, 8) {
    let v = i * 0.2
    draw.line(P(60, py(v)), P(67, py(v)), stroke: black + 1.1pt)
    txt(56, py(v), ylab.at(i), size: 7.2pt, anchor: "east")
  }
  txt(14, 170, [真应力，GPa], size: 9.5pt, rot: -90deg)
  txt(190, 330, [真应变], size: 10.5pt)
  // P1（黑色）与 P2（灰色）曲线
  let p1 = ((0, 0.10), (0.01, 0.30), (0.02, 0.42), (0.03, 0.60), (0.04, 0.74), (0.05, 0.86), (0.06, 0.96), (0.07, 1.03), (0.08, 1.08), (0.088, 1.12), (0.095, 1.09), (0.105, 1.01), (0.115, 1.01), (0.13, 1.03), (0.145, 1.05), (0.16, 1.05), (0.17, 1.02), (0.18, 1.01), (0.19, 0.98), (0.20, 0.94), (0.21, 0.91), (0.22, 0.86), (0.225, 0.85))
  let p2 = ((0, 0.12), (0.01, 0.28), (0.02, 0.40), (0.03, 0.52), (0.04, 0.64), (0.05, 0.76), (0.06, 0.86), (0.07, 0.93), (0.08, 0.99), (0.09, 1.04), (0.10, 1.07), (0.12, 1.08), (0.14, 1.12), (0.15, 1.14), (0.16, 1.12), (0.18, 1.06), (0.20, 1.04), (0.22, 1.03), (0.24, 0.98), (0.25, 0.94), (0.26, 0.91))
  for p in p2 {
    circ(px(p.at(0)), py(p.at(1)), 2.6, fill: rgb("#b0b0b0"), stroke: none)
  }
  for p in p1 {
    circ(px(p.at(0)), py(p.at(1)), 2.6, fill: black, stroke: none)
  }
  txt(px(0.225), py(0.83), [P1], size: 11pt)
  txt(px(0.245), py(0.99), [P2], size: 11pt)
  // b / c d / e f 箭头
  txt(px(0.02), py(0.64), [b], size: 11pt)
  arrow((px(0.02), py(0.60)), (px(0.02), py(0.52)), stroke: black + 1.0pt, head: 7, wing: 3)
  txt(px(0.075), py(1.29), [c], size: 11pt)
  arrow((px(0.075), py(1.25)), (px(0.078), py(1.15)), stroke: black + 1.0pt, head: 7, wing: 3)
  txt(px(0.097), py(1.29), [d], size: 11pt)
  arrow((px(0.097), py(1.25)), (px(0.098), py(1.12)), stroke: black + 1.0pt, head: 7, wing: 3)
  txt(px(0.108), py(0.84), [e], size: 11pt)
  arrow((px(0.108), py(0.88)), (px(0.108), py(0.98)), stroke: black + 1.0pt, head: 7, wing: 3)
  txt(px(0.148), py(0.82), [f], size: 11pt)
  arrow((px(0.148), py(0.86)), (px(0.148), py(1.02)), stroke: black + 1.0pt, head: 7, wing: 3)

  // ======================= (b) 27.3 s =======================
  txt(356, 30, [(b)], size: 14pt)
  tem-panel(355, 40, 655, 330, stage: 1)
  txt(338, 185, [碳层], size: 12pt, rot: -90deg)
  // 白色箭头（右侧缺陷）
  ln(((610, 205), (628, 188), (620, 208)), close: true, fill: white, stroke: none)
  txt(380, 346, [27.3 s], size: 11pt)

  // ======================= (c) 73.4 s =======================
  txt(684, 30, [(c)], size: 14pt)
  tem-panel(682, 40, 982, 330, stage: 2)
  txt(725, 212, [$overline(1)$11], size: 12pt)
  arrow((805, 148), (760, 196), stroke: white + 1.2pt, fill: white, head: 9, wing: 4)
  txt(707, 346, [73.4 s], size: 11pt)

  // ======================= (d) 78.67 s =======================
  txt(8, 374, [(d)], size: 14pt)
  tem-panel(14, 384, 338, 652, stage: 3)
  txt(115, 520, [$overline(1)$11], size: 12pt)
  txt(200, 492, [111], size: 12pt)
  arrow((150, 548), (118, 592), stroke: white + 1.2pt, fill: white, head: 9, wing: 4)
  arrow((205, 512), (168, 578), stroke: white + 1.2pt, fill: white, head: 9, wing: 4)
  txt(35, 672, [78.67 s], size: 11pt)

  // ======================= (e) 92.5 s =======================
  txt(356, 374, [(e)], size: 14pt)
  tem-panel(355, 384, 655, 652, stage: 4)
  txt(380, 672, [92.5 s], size: 11pt)

  // ======================= (f) 127.1 s =======================
  txt(684, 374, [(f)], size: 14pt)
  tem-panel(682, 384, 982, 652, stage: 5)
  txt(707, 672, [127.1 s], size: 11pt)
})
