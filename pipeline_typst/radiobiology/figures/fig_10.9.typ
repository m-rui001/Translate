// =====================================================================
// 图 10.9 —— 银河宇宙线（GCR，左）与 Van Allen 俘获质子（右）在
// Aluminum / Water / Polyethylene / Liquid H₂ 四种屏蔽材料后的
// 日剂量当量率随屏蔽深度（0–50 g/cm²）变化。
// 原图：fig_10.9.png（1248×656 px）
// 纯 CeTZ：双面板坐标、四条曲线/散点系列、图例与刻度。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 656
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 9pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let blue = rgb("#2b4f9c")
#let red = rgb("#e03030")

// 散点绘制
#let scatter(pts, xmap, ymap, shape: "circle", color: black, filled: false) = {
  let col = if filled { color } else { white }
  for p in pts {
    let x = xmap(p.at(0))
    let y = ymap(p.at(1))
    if shape == "circle" {
      draw.circle(P(x, y), radius: 5 * u, fill: col, stroke: (paint: color, thickness: 1.8pt))
    } else if shape == "square" {
      draw.rect(P(x - 4, y - 4), P(x + 4, y + 4), fill: white, stroke: (paint: color, thickness: 1.8pt))
    } else if shape == "diamond" {
      draw.line(P(x, y - 6), P(x + 6, y), stroke: (paint: color, thickness: 1.8pt))
      draw.line(P(x + 6, y), P(x, y + 6), stroke: (paint: color, thickness: 1.8pt))
      draw.line(P(x, y + 6), P(x - 6, y), stroke: (paint: color, thickness: 1.8pt))
      draw.line(P(x - 6, y), P(x, y - 6), stroke: (paint: color, thickness: 1.8pt))
    }
  }
}
// 折线
#let polyline(pts, xmap, ymap, color: blue, th: 2pt, dash: none) = {
  for i in range(pts.len() - 1) {
    let a = pts.at(i)
    let b = pts.at(i + 1)
    draw.line(P(xmap(a.at(0)), ymap(a.at(1))), P(xmap(b.at(0)), ymap(b.at(1))), stroke: (paint: color, thickness: th, dash: dash))
  }
}
// 图例
#let legend(x0, y0) = {
  draw.rect(P(x0, y0), P(x0 + 210, y0 + 155), fill: white, stroke: (paint: rgb("#888888"), thickness: 1pt))
  let items = (
    ("Al", "circle", black, none),
    ("H₂O", "square", blue, none),
    ("聚乙烯", "line", blue, "dashed"),
    ("H₂（液）", "circle", red, none),
  )
  for i in range(4) {
    let yy = y0 + 22 + i * 34
    let (lab, sh, col, dash) = items.at(i)
    if sh == "line" {
      draw.line(P(x0 + 22, yy), P(x0 + 66, yy), stroke: (paint: col, thickness: 2.4pt, dash: dash))
    } else if sh == "square" {
      draw.rect(P(x0 + 38, yy - 5), P(x0 + 48, yy + 5), fill: white, stroke: (paint: col, thickness: 1.8pt))
    } else {
      draw.circle(P(x0 + 43, yy), radius: 6 * u, fill: if i == 0 { black } else { white }, stroke: (paint: col, thickness: 1.8pt))
    }
    T(x0 + 78, yy, lab, size: 12pt, anchor: "west")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左面板 GCR =================
  T(280, 28, [GCR], size: 16pt, weight: "bold")
  let lx0 = 105
  let lx1 = 520
  let ly0 = 555
  let ly1 = 45
  let xl(d) = lx0 + d / 50 * (lx1 - lx0)
  let yl(v) = ly0 - v / 2.4 * (ly0 - ly1)
  draw.rect(P(lx0, ly1), P(lx1, ly0), fill: none, stroke: (paint: black, thickness: 1.2pt))
  for d in range(0, 51, step: 10) {
    draw.line(P(xl(d), ly0), P(xl(d), ly0 + 6), stroke: 1pt)
    T(xl(d), ly0 + 20, str(d), size: 11pt)
  }
  T((lx0 + lx1) / 2, ly0 + 50, [深度（g/cm²）], size: 13pt)
  for (v, lab) in ((0, "0"), (0.5, "0.5"), (1, "1"), (1.5, "1.5"), (2, "2")) {
    draw.line(P(lx0, yl(v)), P(lx0 - 6, yl(v)), stroke: 1pt)
    T(lx0 - 24, yl(v), lab, size: 11pt)
  }
  draw.content(P(38, 300), text(size: 13pt, rotate(-90deg, reflow: true)[剂量当量率（mSv/day）]), anchor: "center")

  // Al 散点（黑）
  let alL = ((0, 0.55), (2, 0.57), (4, 0.58), (6, 0.59), (8, 0.59), (10, 0.58), (12, 0.57), (14, 0.56), (16, 0.55), (20, 0.52), (24, 0.51), (28, 0.49), (32, 0.48), (36, 0.47), (40, 0.46), (45, 0.45), (50, 0.44))
  scatter(alL, xl, yl, shape: "circle", color: black, filled: false)
  // H2O 散点（蓝方）
  let h2oL = ((0, 0.52), (2, 0.54), (4, 0.53), (6, 0.50), (8, 0.48), (10, 0.46), (12, 0.43), (14, 0.41), (16, 0.39), (20, 0.35), (24, 0.33), (28, 0.31), (32, 0.30), (36, 0.29), (40, 0.28), (45, 0.27), (50, 0.26))
  scatter(h2oL, xl, yl, shape: "square", color: blue)
  // Polyethylene 虚线
  let polyL = ((0, 0.5), (2, 0.47), (4, 0.44), (6, 0.42), (8, 0.40), (10, 0.38), (12, 0.36), (14, 0.35), (16, 0.34), (20, 0.32), (24, 0.30), (28, 0.28), (32, 0.27), (36, 0.26), (40, 0.25), (45, 0.24), (50, 0.23))
  polyline(polyL, xl, yl, color: blue, th: 2.6pt, dash: "dashed")
  // H2 liquid 散点（红）
  let h2L = ((0, 0.46), (2, 0.35), (4, 0.28), (6, 0.21), (8, 0.16), (10, 0.12), (12, 0.095), (14, 0.08), (16, 0.07), (20, 0.065), (24, 0.06), (28, 0.055), (32, 0.052), (36, 0.05), (40, 0.048), (45, 0.047), (50, 0.046))
  scatter(h2L, xl, yl, shape: "circle", color: red)
  legend(105, 56)

  // ================= 右面板 Van Allen trapped protons =================
  T(930, 28, [Van Allen 俘获质子], size: 16pt, weight: "bold")
  let rx0 = 755
  let rx1 = 1170
  let ry0 = 555
  let ry1 = 45
  let xr(d) = rx0 + d / 50 * (rx1 - rx0)
  let yr(v) = ry0 - v / 2.4 * (ry0 - ry1)
  draw.rect(P(rx0, ry1), P(rx1, ry0), fill: none, stroke: (paint: black, thickness: 1.2pt))
  for d in range(0, 51, step: 10) {
    draw.line(P(xr(d), ry0), P(xr(d), ry0 + 6), stroke: 1pt)
    T(xr(d), ry0 + 20, str(d), size: 11pt)
  }
  T((rx0 + rx1) / 2, ry0 + 50, [深度（g/cm²）], size: 13pt)
  for (v, lab) in ((0, "0"), (0.5, "0.5"), (1, "1"), (1.5, "1.5"), (2, "2")) {
    draw.line(P(rx0, yr(v)), P(rx0 - 6, yr(v)), stroke: 1pt)
    T(rx0 - 24, yr(v), lab, size: 11pt)
  }

  // Al 散点（黑）
  let alR = ((1, 2.08), (4, 1.55), (7, 1.28), (10, 0.78), (13, 0.50), (16, 0.36), (20, 0.25), (24, 0.20), (30, 0.12), (36, 0.10), (43, 0.07), (49, 0.06))
  scatter(alR, xr, yr, shape: "circle", color: black, filled: false)
  // H2O 散点（蓝方）
  let h2oR = ((1, 1.92), (4, 1.60), (7, 1.30), (10, 0.98), (13, 0.72), (16, 0.55), (19, 0.42), (22, 0.32), (25, 0.24), (28, 0.18), (33, 0.13), (36, 0.10), (43, 0.06), (49, 0.04))
  scatter(h2oR, xr, yr, shape: "square", color: blue)
  // Polyethylene 虚线
  let polyR = ((1, 1.38), (3, 1.2), (5, 1.0), (7, 0.85), (9, 0.72), (11, 0.60), (13, 0.50), (15, 0.42), (18, 0.33), (21, 0.26), (24, 0.20), (27, 0.16), (30, 0.13), (33, 0.11), (36, 0.09), (40, 0.075), (44, 0.06), (48, 0.05), (50, 0.045))
  polyline(polyR, xr, yr, color: blue, th: 2.6pt, dash: "dashed")
  // H2 liquid 散点（红）
  let h2R = ((1, 1.45), (4, 0.75), (7, 0.50), (10, 0.34), (13, 0.22), (16, 0.12), (19, 0.08), (22, 0.055), (25, 0.04), (29, 0.025), (33, 0.018), (36, 0.012), (43, 0.008), (49, 0.004))
  scatter(h2R, xr, yr, shape: "circle", color: red)
  legend(810, 56)
})
