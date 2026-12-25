// =====================================================================
// 图 3.3 —— 肺顺应性曲线（CeTZ 手绘矢量重绘）
// 原图：figures/fig3.3.png（1500×1551 px）
// 横轴：肺周围压（cm 水柱，负值向右增大）；纵轴：肺容积（L）。
// 下方曲线为吸气相（带箭头指向左上），上方曲线为呼气相（带箭头指向右下）；
// 两曲线不重合形成滞后环，环线上标有实测数据点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 1551
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#f0f0f0")
#let INK = rgb("#111111")
#let MAR = rgb("#662022")

#let t(x, y, body, size: 11pt, fill: INK, anchor: "center", weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body))
}
#let pl(pts, col: INK, th: 1pt, dash: none) = {
  let st = if dash == none { (paint: col, thickness: th) } else { (paint: col, thickness: th, dash: dash) }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
}
#let cr(pts, n: 14) = {
  let out = ()
  for i in range(pts.len() - 1) {
    let p0 = if i == 0 { pts.at(0) } else { pts.at(i - 1) }
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = if i + 2 < pts.len() { pts.at(i + 2) } else { pts.at(i + 1) }
    for k in range(n) {
      let s = k / n
      let s2 = s * s
      let s3 = s2 * s
      let f(a0, a1, a2, a3) = 0.5 * (2 * a1 + (-a0 + a2) * s + (2 * a0 - 5 * a1 + 4 * a2 - a3) * s2 + (-a0 + 3 * a1 - 3 * a2 + a3) * s3)
      out.push((f(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), f(p0.at(1), p1.at(1), p2.at(1), p3.at(1))))
    }
  }
  out.push(pts.at(pts.len() - 1))
  out
}
// 实心三角箭头：顶点 tip，底边中心 base，半宽 hw
#let tri(tip, base, hw) = {
  let dx = tip.at(0) - base.at(0)
  let dy = tip.at(1) - base.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / len * hw
  let ny = dx / len * hw
  draw.line(P(tip.at(0), tip.at(1)), P(base.at(0) + nx, base.at(1) + ny), P(base.at(0) - nx, base.at(1) - ny), close: true, fill: MAR, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ---------- 坐标轴 ----------
  let ax-x = 321
  let ax-y = 1174
  let ax-right = 1437
  let ax-top = 29
  pl(((ax-x, ax-top), (ax-x, ax-y), (ax-right, ax-y)), th: 1.6pt)

  // 横轴刻度（0, -10, -20, -30 cm H2O）
  let xt = ((321, "0"), (692, "−10"), (1071, "−20"), (1437, "−30"))
  for (x, s) in xt {
    pl(((x, ax-y - 24), (x, ax-y + 24)), th: 1.4pt)
    t(x, ax-y + 80, s, size: 17pt)
  }
  // 纵轴刻度（0, 0.5, 1.0 L）
  let yt = ((1174, "0"), (603, "0.5"), (29, "1.0"))
  for (y, s) in yt {
    pl(((ax-x - 26, y), (ax-x + 26, y)), th: 1.4pt)
    t(ax-x - 50, y + 6, s, size: 17pt, anchor: "east")
  }

  // ---------- 轴标题 ----------
  draw.content(P(55, 620), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 19pt, weight: "bold", fill: INK)[容积 (L)]))
  t(930, 1430, [肺周围压], size: 18pt, weight: "bold")
  t(930, 1512, [(cmH2O)], size: 18pt, weight: "bold")

  // ---------- 滞后环 ----------
  // 呼气相（上方曲线）
  let upper = ((322, 1010), (400, 712), (500, 522), (600, 389), (700, 294), (800, 219), (900, 160), (1000, 106), (1100, 68), (1200, 42), (1300, 27), (1400, 24), (1478, 19))
  pl(cr(upper, n: 14), col: MAR, th: 6.2pt)
  // 吸气相（下方曲线）
  let lower = ((325, 1040), (400, 966), (500, 870), (600, 765), (700, 615), (800, 501), (900, 326), (1000, 221), (1100, 147), (1200, 97), (1300, 59), (1400, 36), (1478, 19))
  pl(cr(lower, n: 14), col: MAR, th: 6.2pt)

  // 数据点（逐点量自原图）
  for (x, y) in ((322, 979), (500, 522), (696, 295), (880, 162), (1068, 79), (1253, 29), (1478, 19), (508, 869), (701, 615), (918, 314), (1074, 162), (1260, 72)) {
    draw.circle(P(x, y), radius: 22 * u, fill: MAR, stroke: none)
  }

  // 方向箭头：呼气相沿上方曲线指向左下方，吸气相沿下方曲线指向右上方
  tri((620, 380), (672, 332), 34)
  tri((850, 462), (802, 512), 34)
})
