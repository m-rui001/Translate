// =====================================================================
// 图 4.58 —— oNF-1 与 HZG 膜的渗透/截留性能及 SEM 断面形貌
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_58.png（1060×452 px）
//
// 面板 a：两组膜的通量随跨膜压差变化（上：oNF-1；下：HZG）。
//   每组 6 条线：3 个温度（10/20/45 °C）× {实线系列（实心标记）、虚线系列（空心标记）}。
//   上图标记为圆（空心=col 1，实心=col 2），下图为正三角；图例为吸水室式带页签表格。
// 面板 b：总通量与截留率随表面活性剂质量分数的变化（上图：15 bar；下图：R）。
// 面板 c：SEM 断面照片（灰阶矢量示意近似）及标注。
// 坐标、曲线、数据点均按原图像素逐列实测。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 18
#let u = W / 1060
#set page(width: W * 1cm, height: 452 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en", fill: black)

#let P(x, y) = (x * u, -y * u)

// 颜色
#let c-blk = rgb("#221F20")
#let c-red = rgb("#ED1C24")
#let c-blu = rgb("#18AEE4")
#let c-gry = rgb("#939597")
#let c-grid = rgb("#BBBDC0")

// 面板 a 坐标：框 x 79..350（Δp 0..35 bar），上图 y 70..214、下图 y 238..382（J 0..90）
#let X(p) = 79 + 7.7429 * p
#let Yt(v) = 214 - 1.6 * v
#let Yb(v) = 382 - 1.6 * v

// 折线
#let pl(pts, c, thick: 1.6pt, dash: none) = {
  draw.line(..pts.map(((x, y)) => P(x, y)),
    stroke: if dash == none { (paint: c, thickness: thick) } else { (paint: c, thickness: thick, dash: dash) })
}
// 面板 a 数据曲线
#let pla(pts, c, toY: Yt, dash: none) = pl(pts.map(((p, v)) => (X(p), toY(v))), c, thick: 1.5pt, dash: dash)
// 折线插值（用于在标记位置取线上的纵坐标）
#let interp(pts, p) = {
  let r = pts.at(0).at(1)
  for i in range(1, pts.len()) {
    let (p0, v0) = pts.at(i - 1)
    let (p1, v1) = pts.at(i)
    if p >= p0 and p <= p1 {
      r = v0 + (v1 - v0) * (p - p0) / (p1 - p0)
    }
  }
  r
}

// 标记
#let m-circle(x, y, c, r: 4.8) = { draw.circle(P(x, y), radius: r * u, fill: c, stroke: none) }
#let m-ocircle(x, y, c, r: 4.8) = {
  draw.circle(P(x, y), radius: r * u, fill: white, stroke: (paint: c, thickness: 1.2pt))
}
#let m-tri(x, y, c, hw: 5, up: 6, down: 4.5, open: false) = {
  let pts = (P(x, y - up), P(x - hw, y + down), P(x + hw, y + down))
  draw.line(..pts, close: true, fill: if open { white } else { c },
    stroke: if open { (paint: c, thickness: 1.2pt) } else { none })
}

// ---------------------------------------------------------------------
// 面板 a 数据（按原图像素逐列取样；p 为 Δp/bar，v 为 J/(L m^-2 h^-1)）
// 上（oNF-1）：实线 + 实心圆 / 虚线 + 空心圆
// ---------------------------------------------------------------------
#let o-red-s = ((0, 0.5), (1, 3.9), (2.5, 8.1), (3.75, 12.2), (5, 17.4), (6.25, 20.6), (7.5, 24.7),
  (8.75, 28.3), (10, 31.7), (11.25, 35.7), (12.5, 39), (13.75, 42.1), (15, 45.3), (17.5, 51.7),
  (20, 57.4), (22.5, 62.7), (25, 68.9), (27.5, 72), (30, 75.8), (32.5, 80), (35, 84.6))
#let o-red-d = ((0, 0.4), (1, 2.4), (3.75, 8.4), (6.25, 13.8), (8.75, 19.6), (11.25, 24.4), (14, 29.5),
  (17.5, 35.7), (20.5, 40.3), (23.5, 44.7), (27.5, 49.8), (32.5, 55.3), (35, 57.6))
#let o-blk-s = ((0, 0.5), (2.5, 5.2), (5, 10.4), (7.5, 15.6), (10, 19.8), (12.5, 24.2), (15, 28.4),
  (17.5, 32.0), (20, 35.1), (22.5, 39.2), (25, 43.3), (27.5, 46.2), (30, 49.1), (32.5, 51.3), (35, 53.5))
#let o-blk-d = ((0, 0.3), (1, 1.5), (3.75, 4.5), (6.25, 8.7), (8.75, 12.2), (11.25, 15.5), (13.75, 18.0),
  (17.5, 22.3), (20, 24.8), (23.5, 28.0), (27.5, 31.2), (32.5, 35.2), (35, 37.2))
#let o-blu-s = ((0, 0.4), (1.8, 2.2), (3.75, 6.1), (6.25, 10.0), (8.75, 14.5), (11.25, 18.0), (13.75, 21.5),
  (17.5, 26.4), (20, 29.4), (22.5, 32.1), (25, 34.5), (27.5, 37.3), (30, 39.3), (32.5, 41.1), (35, 43.3))
#let o-blu-d = ((0, 0.3), (3.75, 4.2), (6.25, 6.8), (10, 11.2), (13.75, 14.8), (18.5, 18.6), (22.5, 21.9),
  (27.5, 25.4), (32.5, 28.3), (35, 29.9))
// 上图蓝色实心圆数据点（低于实线，原图散点）
#let o-blu-pts = ((1, 0.6), (2.5, 1.2), (5, 1.75), (7.5, 2.5), (10, 5.4), (12.5, 8.4), (15, 11.7),
  (20, 18.3), (25, 24.7), (30, 29.9), (35, 32.5))

// 下（HZG）：虚线 + 空心正三角 / 实线 + 实心正三角
#let h-red-d = ((0, 0.5), (1.8, 5.8), (3.75, 12.9), (6.25, 21.2), (8.75, 29.6), (11.25, 37.0), (13.75, 44.0),
  (18.5, 56.2), (22.5, 65.2), (27.5, 75.5), (33.5, 85.2), (35, 87.5))
#let h-blk-d = ((0, 0.4), (1.8, 2.9), (3.75, 7.7), (6.25, 13.2), (8.75, 18.3), (11.25, 23.5), (13.75, 28.4),
  (17.5, 33.8), (22.5, 40.8), (27.5, 47.6), (32.5, 53.0), (35, 55.6))
#let h-blu-d = ((0, 0.4), (1.8, 2.2), (3.75, 6.1), (6.25, 10.6), (8.75, 15.1), (11.25, 19.5), (13.75, 23.5),
  (17.5, 27.6), (22.5, 33.4), (27.5, 38.6), (33.5, 43.7), (35, 45.1))
#let h-red-s = ((0, 0.2), (3.75, 1.9), (6.25, 3.9), (8.75, 5.8), (11.25, 7.1), (13.75, 8.7), (17.5, 10.9),
  (22.5, 13.5), (27.5, 15.4), (32.5, 17.4), (35, 18.4))
#let h-blk-s = ((0, 0.4), (3.75, 1.0), (6.25, 1.9), (8.75, 3.2), (11.25, 4.2), (13.75, 5.1), (17.5, 6.4),
  (22.5, 8.0), (27.5, 9.6), (32.5, 10.6), (35, 11.3))
#let h-blu-s = ((0, 0.3), (3.75, 0.9), (6.25, 1.3), (8.75, 2.2), (11.25, 3.2), (13.75, 3.9), (17.5, 5.1),
  (22.5, 6.4), (27.5, 7.7), (32.5, 8.4), (35, 8.9))

// 标记的横坐标（原图统一的 11 个取样 Δp）
#let mpx = (1, 2.5, 5, 7.5, 10, 12.5, 15, 20, 25, 30, 35)

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1060, 452), fill: white, stroke: none)

  // ===================================================================
  // 面板 a：通量 vs 跨膜压差
  // ===================================================================
  // 坐标框、内侧刻度与刻度标签
  draw.rect(P(79, 70), P(350, 214), fill: none, stroke: (paint: c-blk, thickness: 1.2pt))
  draw.rect(P(79, 238), P(350, 382), fill: none, stroke: (paint: c-blk, thickness: 1.2pt))
  for (base, ytop) in ((214, 70), (382, 238)) {
    for p in (5, 10, 15, 20, 25, 30, 35) {
      draw.line(P(X(p), base), P(X(p), base - 6), stroke: (paint: c-blk, thickness: 1.1pt))
    }
    for v in (0, 30, 60, 90) {
      let yy = base - v * 1.6
      if v != 0 and v != 90 { draw.line(P(79, yy), P(85, yy), stroke: (paint: c-blk, thickness: 1.1pt)) }
      draw.content(P(64, yy - 0.5), anchor: "east", text(size: 8.2pt, str(v)))
    }
  }
  for p in (0, 5, 10, 15, 20, 25, 30, 35) {
    draw.content(P(X(p), 404), anchor: "center", text(size: 8.2pt, str(p)))
  }
  // 纵轴标题（旋转）与横轴标题
  draw.content(P(24, 141), anchor: "center",
    text(size: 8.5pt, rotate(-90deg, reflow: true)[Flux J [L m#super[−2] h#super[−1]]]))
  draw.content(P(24, 310), anchor: "center",
    text(size: 8.5pt, rotate(-90deg, reflow: true)[Flux J [L m#super[−2] h#super[−1]]]))
  draw.content(P(214, 429), anchor: "center", text(size: 10pt)[Transmembrane pressure Δp [bar]])

  // --- 上图 oNF-1：先虚线（空心圆），再实线（实心圆） ---
  let dash-a = (5pt, 3pt)
  pla(o-red-d, c-red, dash: dash-a)
  pla(o-blk-d, c-blk, dash: dash-a)
  pla(o-blu-d, c-blu, dash: dash-a)
  pla(o-red-s, c-red)
  pla(o-blk-s, c-blk)
  pla(o-blu-s, c-blu)
  for p in mpx {
    m-ocircle(X(p), Yt(interp(o-red-d, p)), c-red)
    m-ocircle(X(p), Yt(interp(o-blk-d, p)), c-blk)
    m-ocircle(X(p), Yt(interp(o-blu-d, p)), c-blu)
    m-circle(X(p), Yt(interp(o-red-s, p)), c-red)
    m-circle(X(p), Yt(interp(o-blk-s, p)), c-blk)
  }
  for (p, v) in o-blu-pts { m-circle(X(p), Yt(v), c-blu) }

  // --- 下图 HZG：先虚线（空心正三角），再实线（实心正三角） ---
  pla(h-red-d, c-red, toY: Yb, dash: dash-a)
  pla(h-blk-d, c-blk, toY: Yb, dash: dash-a)
  pla(h-blu-d, c-blu, toY: Yb, dash: dash-a)
  pla(h-red-s, c-red, toY: Yb)
  pla(h-blk-s, c-blk, toY: Yb)
  pla(h-blu-s, c-blu, toY: Yb)
  for p in mpx {
    m-tri(X(p), Yb(interp(h-red-d, p)), c-red, open: true)
    m-tri(X(p), Yb(interp(h-blk-d, p)), c-blk, open: true)
    m-tri(X(p), Yb(interp(h-blu-d, p)), c-blu, open: true)
    m-tri(X(p), Yb(interp(h-red-s, p)), c-red)
    m-tri(X(p), Yb(interp(h-blk-s, p)), c-blk)
    m-tri(X(p), Yb(interp(h-blu-s, p)), c-blu)
  }

  // --- oNF-1 图例（贴左上角，右侧带 "oNF-" 页签） ---
  draw.rect(P(86, 70), P(181, 146), radius: 8 * u, fill: white, stroke: (paint: c-blk, thickness: 1pt))
  draw.rect(P(181, 70), P(220, 96), radius: 0.5 * u, fill: white, stroke: (paint: c-blk, thickness: 1pt))
  draw.content(P(95, 84), anchor: "west", text(size: 7.5pt)[T[°C]])
  draw.content(P(144, 84), anchor: "center", text(size: 7.5pt)[#underline[1]])
  draw.content(P(168, 84), anchor: "center", text(size: 7.5pt)[#underline[2]])
  draw.content(P(200, 83), anchor: "center", text(size: 7.5pt)[oNF-])
  for (i, (t, c)) in ((0, ("10", c-blu)), (1, ("20", c-blk)), (2, ("45", c-red))) {
    let yy = 105.5 + i * 16.6
    draw.content(P(96, yy), anchor: "west", text(size: 7.5pt, fill: c, t))
    m-ocircle(145, yy, c, r: 4.2)
    m-circle(165, yy, c, r: 4.2)
  }

  // --- HZG 图例（贴左上角，右侧带 "HZG" 页签） ---
  draw.rect(P(86, 238), P(176, 312), radius: 8 * u, fill: white, stroke: (paint: c-blk, thickness: 1pt))
  draw.rect(P(176, 238), P(213, 261), radius: 0.5 * u, fill: white, stroke: (paint: c-blk, thickness: 1pt))
  draw.content(P(95, 249), anchor: "west", text(size: 7.5pt)[T[°C]])
  draw.content(P(140, 249), anchor: "center", text(size: 7.5pt)[#underline[69]])
  draw.content(P(163, 249), anchor: "center", text(size: 7.5pt)[#underline[70]])
  draw.content(P(195, 249), anchor: "center", text(size: 7.5pt)[HZG])
  for (i, (t, c)) in ((0, ("10", c-blu)), (1, ("20", c-blk)), (2, ("45", c-red))) {
    let yy = 270 + i * 17
    draw.content(P(96, yy), anchor: "west", text(size: 7.5pt, fill: c, t))
    m-tri(137, yy, c, hw: 4, up: 5, down: 4, open: true)
    m-tri(162, yy, c, hw: 4, up: 5, down: 4)
  }

  // ===================================================================
  // 面板 b：总通量与截留率 vs 表面活性剂质量分数
  // ===================================================================
  // 框：x 443..715（w 0..0.6）；上图 y 70..213（J 0..50）；下图 y 238..382（R 0..1）
  let XB(w) = 443 + w / 0.6 * 272
  let YBt(v) = 213 - v / 50 * 143
  let YBb(r) = 382 - r * 144
  let plb(pts, c, toY: YBt, dash: none, thick: 1.5pt) = pl(pts.map(((w, v)) => (XB(w), toY(v))), c, thick: thick, dash: dash)
  let cd(x, y, c, r: 4) = { draw.circle(P(x, y), radius: r * u, fill: c, stroke: none) }
  draw.rect(P(443, 70), P(715, 213), fill: none, stroke: (paint: c-blk, thickness: 1.2pt))
  draw.rect(P(443, 238), P(715, 382), fill: none, stroke: (paint: c-blk, thickness: 1.2pt))
  for (yy, lab) in ((213, "0"), (184, "10"), (156, "20"), (127, "30"), (99, "40"), (70, "50")) {
    draw.line(P(437, yy), P(443, yy), stroke: (paint: c-blk, thickness: 1.0pt))
    draw.content(P(432, yy), anchor: "east", text(size: 8.2pt, lab))
  }
  for (yy, lab) in ((382, "0"), (353, "0.2"), (324, "0.4"), (296, "0.6"), (267, "0.8"), (238, "1.0")) {
    draw.line(P(437, yy), P(443, yy), stroke: (paint: c-blk, thickness: 1.0pt))
    draw.content(P(432, yy), anchor: "east", text(size: 8.2pt, lab))
  }
  for w in (0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6) {
    let xx = XB(w)
    draw.line(P(xx, 382), P(xx, 388), stroke: (paint: c-blk, thickness: 1.0pt))
    draw.content(P(xx, 404), anchor: "center", text(size: 8.2pt, str(w)))
  }
  draw.content(P(386, 141), anchor: "center",
    text(size: 8.5pt, rotate(-90deg, reflow: true)[Flux J#sub[tot] [L m#super[−2] h#super[−1]]]))
  draw.content(P(390, 310), anchor: "center",
    text(size: 8.5pt, rotate(-90deg, reflow: true)[Retention R [-]]))
  draw.content(P(579, 429), anchor: "center", text(size: 10pt)[Surfactant mass fraction w [g g#super[−1]]])

  // 上图：红（快速下降）、黑（下降）、黑（贴近底部，三角）
  plb(((0, 47), (0.01, 43.5), (0.03, 38.6), (0.05, 34.5), (0.08, 30.9), (0.1, 28.3), (0.15, 23.6),
    (0.2, 20.0), (0.3, 14.7), (0.4, 11.2), (0.5, 8.4), (0.6, 5.9)), c-red)
  plb(((0, 37.5), (0.02, 29), (0.05, 22.5), (0.08, 18.5), (0.1, 16.8), (0.15, 13.8), (0.2, 11.8),
    (0.3, 9.0), (0.4, 7.0), (0.5, 5.2), (0.6, 3.7)), c-blk)
  let low = ((0, 5.8), (0.02, 5.0), (0.05, 4.5), (0.1, 3.9), (0.15, 3.1), (0.22, 2.4), (0.3, 1.6),
    (0.4, 1.2), (0.5, 1.0), (0.6, 0.6))
  plb(low, c-blk)
  for (w, v) in ((0.004, 46), (0.02, 42), (0.034, 41.2), (0.081, 35.2), (0.261, 19.6)) { cd(XB(w), YBt(v), c-red) }
  for (w, v) in ((0.005, 34), (0.013, 27.9), (0.034, 22.3), (0.082, 21.2), (0.264, 11.0)) { cd(XB(w), YBt(v), c-blk) }
  for (w, v) in ((0.005, 5.7), (0.02, 5.0), (0.05, 4.6), (0.1, 4.1), (0.26, 2.1)) { m-tri(XB(w), YBt(v), c-blk, hw: 4, up: 5, down: 4) }
  draw.rect(P(655, 75), P(707, 95), radius: 8 * u, fill: white, stroke: (paint: c-blk, thickness: 1.2pt))
  draw.content(P(681, 85), anchor: "center", text(size: 8.8pt)[15 bar])

  // 下图：截留率 R（红曲线 + 红圆点；黑曲线 + 黑圆点/三角）
  plb(((0, 0), (0.005, 0.08), (0.01, 0.16), (0.02, 0.27), (0.03, 0.333), (0.05, 0.45), (0.08, 0.549),
    (0.1, 0.59), (0.15, 0.646), (0.2, 0.68), (0.3, 0.708), (0.4, 0.708), (0.5, 0.701), (0.6, 0.675)), c-red, toY: YBb)
  plb(((0, 0.35), (0.01, 0.5), (0.02, 0.6), (0.03, 0.67), (0.05, 0.72), (0.08, 0.78), (0.1, 0.80),
    (0.15, 0.835), (0.2, 0.86), (0.3, 0.87), (0.4, 0.868), (0.5, 0.854), (0.6, 0.815)), c-blk, toY: YBb)
  for (w, r) in ((0.005, 0.08), (0.011, 0.196), (0.02, 0.32), (0.042, 0.52), (0.104, 0.677), (0.13, 0.70),
    (0.261, 0.772), (0.297, 0.778), (0.32, 0.785), (0.347, 0.792), (0.381, 0.795), (0.424, 0.801), (0.478, 0.800)) {
    cd(XB(w), YBb(r), c-red)
  }
  for (w, r) in ((0.012, 0.478), (0.03, 0.63), (0.05, 0.70), (0.08, 0.74), (0.1, 0.80), (0.264, 0.842),
    (0.303, 0.847), (0.36, 0.854), (0.40, 0.864), (0.45, 0.857), (0.51, 0.861)) {
    cd(XB(w), YBb(r), c-blk)
  }
  for (w, r) in ((0.005, 0.45), (0.01, 0.55), (0.02, 0.68), (0.03, 0.75), (0.05, 0.80), (0.08, 0.83),
    (0.1, 0.86), (0.13, 0.88), (0.2, 0.90), (0.26, 0.91), (0.31, 0.91), (0.36, 0.92), (0.42, 0.92)) {
    m-tri(XB(w), YBb(r), c-blk, hw: 4, up: 5, down: 4)
  }

  // ===================================================================
  // 面板 c：SEM 断面照片（灰阶矢量示意近似）
  // ===================================================================
  draw.rect(P(745, 40), P(1048, 378), fill: rgb("#5A5A5A"), stroke: none)
  draw.rect(P(745, 40), P(1048, 131), fill: rgb("#8C8C8C"), stroke: none)
  draw.rect(P(745, 131), P(1048, 335), fill: rgb("#6E6E6E"), stroke: none)
  draw.rect(P(745, 335), P(1048, 378), fill: rgb("#4A4A4A"), stroke: none)
  for k in range(0, 24) {
    let yy = 46 + k * 14
    let pts = ()
    for j in range(0, 16) {
      let xx = 748 + j * 20
      pts.push((xx, yy + 3 * calc.sin(k * 1.7 + j * 1.3)))
    }
    pl(pts, rgb("#A6A6A6"), thick: 0.9pt)
  }
  draw.rect(P(918, 131), P(1048, 228), fill: rgb("#7E7E7E"), stroke: none)
  draw.rect(P(918, 228), P(1048, 335), fill: rgb("#4E4E4E"), stroke: none)
  for k in range(0, 8) {
    let yy = 136 + k * 14
    let pts = ()
    for j in range(0, 8) {
      let xx = 920 + j * 17
      pts.push((xx, yy + 3 * calc.sin(k * 1.3 + j * 1.9)))
    }
    pl(pts, rgb("#B0B0B0"), thick: 0.9pt)
  }
  draw.rect(P(747, 158), P(752, 208), fill: white, stroke: none)
  draw.content(P(758, 180), anchor: "west", text(size: 8.5pt, fill: white)[5 µm])
  // 白色标注框线（原图：y=131 左段、y=335 底线、右侧 918 竖线与 y=228 线）
  draw.line(P(745, 131), P(918, 131), stroke: (paint: white, thickness: 1.0pt))
  draw.line(P(918, 131), P(918, 228), stroke: (paint: white, thickness: 1.0pt))
  draw.line(P(918, 228), P(1046, 228), stroke: (paint: white, thickness: 1.0pt))
  draw.line(P(745, 335), P(960, 335), stroke: (paint: white, thickness: 1.0pt))
  draw.content(P(912, 78), anchor: "center", text(size: 8.5pt, fill: white)[oNF-1])
  draw.content(P(895, 248), anchor: "center", text(size: 8.5pt, fill: white)[Dense layer])
  draw.content(P(786, 326), anchor: "west", text(size: 8.5pt, fill: white)[New])
  draw.content(P(1044, 336), anchor: "east", text(size: 8.5pt, fill: white)[Pressurised])
  draw.content(P(880, 365), anchor: "center", text(size: 8.5pt, fill: white)[Support structure])
  // 面板编号
  draw.circle(P(18, 27), radius: 11 * u, stroke: (paint: c-blk, thickness: 1.1pt))
  draw.content(P(18, 27), anchor: "center", text(size: 10pt)[a])
  draw.circle(P(393, 27), radius: 11 * u, stroke: (paint: c-blk, thickness: 1.1pt))
  draw.content(P(393, 27), anchor: "center", text(size: 10pt)[b])
  draw.circle(P(752, 27), radius: 11 * u, stroke: (paint: c-blk, thickness: 1.1pt))
  draw.content(P(752, 27), anchor: "center", text(size: 10pt)[c])
})
