// =====================================================================
// 图 8.4 —— 晶界（GB）与晶粒内部（GI）的纳米压痕载荷-深度曲线
// 原图：figures/fig_8_4.png（665×622）
// 空心圆：晶界；实心圆粗曲线：晶粒内部（原图标签拼写 “grain inetrior”）。
// Pc 与 Δh 均由双向箭头/单箭头标出。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_p2r2.typ": p2-kit

#let W = 665
#let H = 622
#let wcm = 11.5
#let (u, P, ln, rect, circ, ell, txt, arrow, marker, err) = p2-kit(W, H, wcm: wcm)

// 坐标映射：x 126–628（0–120 nm），y 525（0）–23（1000 µN）
#let px(v) = 126 + v / 120 * 502
#let py(v) = 525 - v / 1000 * 502

// 沿折线按固定步长加密（用于排布密集的空心/实心圆点）
#let densify(pts, step) = {
  let out = ()
  for i in range(0, pts.len() - 1) {
    let (x0, y0) = pts.at(i)
    let (x1, y1) = pts.at(i + 1)
    let dx = x1 - x0
    let dy = y1 - y0
    let n = calc.max(1, int(calc.ceil(calc.sqrt(dx * dx + dy * dy) / step)))
    for j in range(0, n) {
      out.push((x0 + dx * j / n, y0 + dy * j / n))
    }
  }
  out.push(pts.last())
  out
}

// ---- 晶界（空心圆）路径 ----
#let gb-pre = ((0, 0), (2, 28), (4, 57), (6, 86), (8, 114), (10.5, 148))
#let gb-post = (
  (20, 165), (30, 235), (40, 305), (50, 378), (60, 455), (70, 545),
  (80, 640), (90, 745), (100, 850), (106, 915), (110, 970),
)
#let gb-unload = (
  (110, 970), (109, 900), (107.5, 800), (105.5, 700), (103, 600),
  (100.5, 500), (98, 400), (96.5, 300), (95.5, 200), (94.5, 100), (94, 0),
)
// ---- 晶粒内部（实心圆）路径 ----
#let gi-pre = ((0, 0), (1.5, 47), (3, 95), (4.5, 142), (6, 190), (7.5, 236), (9.5, 300))
#let gi-post = ((54, 300), (60, 365), (70, 465), (80, 580), (90, 710), (100, 870), (104.5, 970))
#let gi-unload = (
  (104.5, 970), (104, 900), (103, 800), (102, 700), (101, 600), (100, 500),
  (99.5, 400), (99, 300), (98.5, 200), (98, 100), (97.5, 0),
)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 14pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标框与刻度 ----------------
  rect(126, 23, 628, 525, stroke: black + 1.2pt)
  // x：小刻度 10，标注 0–120（步长 20）
  for i in range(0, 13) {
    let len = if calc.rem(i, 2) == 0 { 9 } else { 5 }
    draw.line(P(px(i * 10), 525), P(px(i * 10), 525 - len), stroke: black + 1.0pt)
    if calc.rem(i, 2) == 0 {
      txt(px(i * 10), 563, str(i * 10), size: 13.5pt)
    }
  }
  // y：小刻度 100，标注 0–1000（步长 200）
  for i in range(0, 11) {
    let len = if calc.rem(i, 2) == 0 { 9 } else { 5 }
    draw.line(P(126, py(i * 100)), P(126 + len, py(i * 100)), stroke: black + 1.0pt)
    if calc.rem(i, 2) == 0 {
      txt(113, py(i * 100), str(i * 100), size: 13.5pt, anchor: "east")
    }
  }

  // ---------------- 轴标题 ----------------
  txt(21, 228, [载荷，$P$ / µN], size: 14pt, rot: -90deg)
  txt(377, 598, [压入深度，$h$ / nm], size: 14.5pt)

  // ---------------- 晶粒内部曲线（黑色实心圆密排；按原图可见单个圆点） ----------------
  for p in densify(gi-pre, 6.2) {
    circ(px(p.at(0)), py(p.at(1)), 4.2, fill: black, stroke: none)
  }
  for p in densify(gi-post, 6.2) {
    circ(px(p.at(0)), py(p.at(1)), 4.2, fill: black, stroke: none)
  }
  for p in densify(gi-unload, 6.2) {
    circ(px(p.at(0)), py(p.at(1)), 4.2, fill: black, stroke: none)
  }

  // ---------------- 晶界曲线（空心圆密排；按原图可见单个空心圆） ----------------
  for p in densify(gb-pre, 6.8) {
    circ(px(p.at(0)), py(p.at(1)), 4.3, fill: white, stroke: black + 1.2pt)
  }
  for p in densify(gb-post, 6.8) {
    circ(px(p.at(0)), py(p.at(1)), 4.3, fill: white, stroke: black + 1.2pt)
  }
  for p in densify(gb-unload, 6.8) {
    circ(px(p.at(0)), py(p.at(1)), 4.3, fill: white, stroke: black + 1.2pt)
  }

  // ---------------- 文字标注与引线 ----------------
  txt(402, 86, [晶粒内部], size: 14pt)
  draw.line(P(474, 107), P(525, 147), stroke: black + 1.1pt)
  txt(322, 160, [晶界], size: 14pt)
  draw.line(P(397, 182), P(440, 227), stroke: black + 1.1pt)

  // Pc GI（单箭头指向纵轴，载荷约 300 µN）
  txt(49, 368, [$P_c$ 晶内], size: 11.5pt)
  arrow((88, 368), (121, 368), stroke: black + 1.2pt, head: 10, wing: 5)
  // Δh GI（双向箭头）
  txt(268, 338, [$Delta h$ 晶内], size: 13pt)
  draw.line(P(196, 360), P(345, 360), stroke: black + 1.1pt)
  draw.line(P(196, 360), P(205, 355), P(205, 365), close: true, fill: black, stroke: none)
  draw.line(P(345, 360), P(336, 355), P(336, 365), close: true, fill: black, stroke: none)
  // Pc GB（单箭头，载荷约 150 µN）
  txt(49, 448, [$P_c$ 晶界], size: 11.5pt)
  arrow((88, 448), (121, 448), stroke: black + 1.2pt, head: 10, wing: 5)
  // Δh GB（双向箭头）
  txt(186, 498, [$Delta h$ 晶界], size: 13pt)
  draw.line(P(172, 475), P(212, 475), stroke: black + 1.1pt)
  draw.line(P(172, 475), P(181, 470), P(181, 480), close: true, fill: black, stroke: none)
  draw.line(P(212, 475), P(203, 470), P(203, 480), close: true, fill: black, stroke: none)
})
