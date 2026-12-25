// =====================================================================
// 图 10.3 —— 太阳系（Solar System）与银河宇宙线（GCR）中元素相对丰度
// 随原子序数 Z 的变化（对数纵轴 10⁻⁴–10⁸）。
// 原图：fig_10.3.png（616×503 px）
// 纯 CeTZ：双对数散点折线、蓝空心圆/黑实心圆、元素标注与图例。
// 数据点为按原图位置/趋势手绘近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 616
#let H = 503
#let wcm = 12
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let blue = rgb("#2b3f9c")

// 坐标映射：Z 0..32, log10(abundance) -4..8
#let x0 = 80
#let x1 = 580
#let y0 = 420
#let y1 = 25
#let px(z) = x0 + z / 32 * (x1 - x0)
#let py(a) = y0 - (calc.log(calc.max(a, 1e-6), base: 10) + 4) / 12 * (y0 - y1)

// Solar System 数据（Z, 丰度）
#let solar = (
  (1, 2.8e7), (2, 2.0e6), (3, 5e-2), (4, 3e-3), (5, 1.3e-2), (6, 8e3), (7, 2.5e3), (8, 1.2e4),
  (9, 8e-1), (10, 2.0e3), (11, 1.2e2), (12, 3.2e2), (13, 2.0e2), (14, 6e3), (15, 4e1), (16, 1.2e3),
  (17, 2e1), (18, 6e2), (19, 4e1), (20, 1.0e3), (21, 2e0), (22, 7e0), (23, 2.5e0), (24, 2e1),
  (25, 2e1), (26, 1.1e5), (27, 5e0), (28, 2.5e1), (29, 1.5e0), (30, 5e-1),
)
// GCR 数据
#let gcr = (
  (1, 3e6), (2, 5e5), (4, 2e3), (5, 1.5e1), (6, 5e3), (7, 4e2), (8, 2e3), (10, 2e3),
  (12, 2e2), (14, 1e3), (16, 2e2), (18, 3e1), (20, 2e2), (22, 2e2), (24, 3e1), (26, 1e3),
  (28, 8e1), (30, 1e0),
)
// 画折线
#let line(pts, color, dash: none) = {
  for i in range(pts.len() - 1) {
    let a = pts.at(i)
    let b = pts.at(i + 1)
    draw.line(P(px(a.at(0)), py(a.at(1))), P(px(b.at(0)), py(b.at(1))), stroke: (paint: color, thickness: 1.2pt, dash: dash))
  }
}
#let scat(pts, color, filled: false) = {
  let col = if filled { color } else { white }
  for p in pts {
    draw.circle(P(px(p.at(0)), py(p.at(1))), radius: 5 * u, fill: col, stroke: (paint: color, thickness: 1.4pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 外框
  draw.rect(P(x0, y1), P(x1, y0), fill: none, stroke: (paint: black, thickness: 1.4pt))
  // 刻度
  for z in (0, 5, 10, 15, 20, 25, 30) {
    draw.line(P(px(z), y0), P(px(z), y0 + 5), stroke: 1pt)
    T(px(z), y0 + 18, str(z), size: 10pt)
  }
  T((x0 + x1) / 2, y0 + 48, [原子序数（Z）], size: 14pt)
  for (log, lab) in ((-4, "10⁻⁴"), (-3, "10⁻³"), (-2, "10⁻²"), (-1, "10⁻¹"), (0, "10⁰"), (1, "10¹"), (2, "10²"), (3, "10³"), (4, "10⁴"), (5, "10⁵"), (6, "10⁶"), (7, "10⁷"), (8, "10⁸")) {
    let y = py(calc.pow(10, log))
    draw.line(P(x0, y), P(x0 - 5, y), stroke: 1pt)
    T(x0 - 26, y, lab, size: 10pt)
  }
  draw.content(P(18, 225), text(size: 14pt, rotate(-90deg, reflow: true)[相对丰度]), anchor: "center")

  line(solar, blue)
  line(gcr, black)
  scat(solar, blue, filled: false)
  scat(gcr, black, filled: true)

  // 元素标签
  T(px(1), py(2.8e7) - 16, [H], size: 11pt)
  T(px(2) + 14, py(2e6) + 10, [He], size: 11pt)
  T(px(4), py(3e-3) + 16, [Be], size: 11pt)
  T(px(6), py(8e3) - 16, [C], size: 11pt)
  T(px(10), py(2e3) - 16, [Ne], size: 11pt)
  T(px(14), py(6e3) - 16, [Si], size: 11pt)
  T(px(18), py(6e2) - 16, [Ar], size: 11pt)
  T(px(22), py(7e0) - 16, [Ti], size: 11pt)
  T(px(26), py(1.1e5) - 16, [Fe], size: 11pt)
  T(px(30) - 4, py(5e-1) - 16, [Zn], size: 11pt)

  // 图例
  draw.line(P(355, 60), P(400, 60), stroke: (paint: blue, thickness: 1.2pt))
  draw.circle(P(377, 60), radius: 5 * u, fill: white, stroke: (paint: blue, thickness: 1.4pt))
  T(410, 60, [太阳系], size: 13pt, anchor: "west")
  draw.line(P(355, 88), P(400, 88), stroke: (paint: black, thickness: 1.2pt))
  draw.circle(P(377, 88), radius: 5 * u, fill: black, stroke: none)
  T(410, 88, [GCR], size: 13pt, anchor: "west")
})
