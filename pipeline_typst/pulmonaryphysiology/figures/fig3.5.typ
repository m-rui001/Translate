// =====================================================================
// 图 3.5 —— 肺容积与顺应性总结（CeTZ 手绘矢量重绘）
// 原图：figures/fig3.5.png（1500×1629 px）
// 横轴：肺周围压（cm 水柱）；纵轴：肺容积（L）。
// 与图 3.3 相同的滞后环上叠加三个不同肺容积的肺泡示意：
//   * 低容积（底部）：肺泡小，表面张力向内作用强，需要更高压力充气；
//   * 中等容积（中部）：肺泡中等大小；
//   * 高容积（右上）：肺泡大，充气所需压力小，但已接近弹性极限。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 1629
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#f0f0f0")
#let INK = rgb("#111111")
#let MAR = rgb("#662022")
#let GRAY = rgb("#cfcfcf")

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
// 实心三角箭头
#let tri(tip, base, hw, col: MAR) = {
  let dx = tip.at(0) - base.at(0)
  let dy = tip.at(1) - base.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / len * hw
  let ny = dx / len * hw
  draw.line(P(tip.at(0), tip.at(1)), P(base.at(0) + nx, base.at(1) + ny), P(base.at(0) - nx, base.at(1) - ny), close: true, fill: col, stroke: none)
}
// 肺泡示意：圆心 (cx, cy)、半径 r、导管从 cy-r-ducth 到 cy 上方
#let alveolus(cx, cy, r, ducth) = {
  draw.rect(P(cx - r * 0.32, cy - r - ducth), P(cx + r * 0.32, cy - r * 0.55), fill: GRAY, stroke: none)
  draw.circle(P(cx, cy), radius: r * u, fill: GRAY, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ---------- 坐标轴 ----------
  let ax-x = 319
  let ax-y = 1255
  let ax-right = 1429
  let ax-top = 117
  pl(((ax-x, ax-top), (ax-x, ax-y), (ax-right, ax-y)), th: 1.6pt)

  // 横轴刻度
  let xt = ((319, "0"), (687, "−10"), (1066, "−20"), (1429, "−30"))
  for (x, s) in xt {
    pl(((x, ax-y - 24), (x, ax-y + 24)), th: 1.4pt)
    t(x, ax-y + 80, s, size: 17pt)
  }
  // 纵轴刻度
  let yt = ((1255, "0"), (688, "0.5"), (117, "1.0"))
  for (y, s) in yt {
    pl(((ax-x - 26, y), (ax-x + 26, y)), th: 1.4pt)
    t(ax-x - 50, y + 6, s, size: 17pt, anchor: "east")
  }

  // ---------- 轴标题 ----------
  draw.content(P(55, 680), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 19pt, weight: "bold", fill: INK)[容积 (L)]))
  t(920, 1490, [肺周围压], size: 18pt, weight: "bold")
  t(920, 1575, [(cmH2O)], size: 18pt, weight: "bold")

  // ---------- 三个肺泡示意 ----------
  alveolus(590, 1110, 68, 145)
  alveolus(950, 770, 92, 180)
  alveolus(1400, 185, 125, 140)

  // ---------- 灰色虚线箭头：由压力轴指向各肺泡 ----------
  pl(((325, 235), (975, 235)), col: rgb("#cccccc"), th: 8pt, dash: (26pt, 24pt))
  tri((1040, 235), (980, 235), 40, col: rgb("#cccccc"))
  pl(((325, 790), (800, 795)), col: rgb("#cccccc"), th: 8pt, dash: (26pt, 24pt))
  tri((865, 770), (805, 788), 40, col: rgb("#cccccc"))
  pl(((325, 1095), (470, 1095)), col: rgb("#cccccc"), th: 8pt, dash: (26pt, 24pt))
  tri((535, 1095), (475, 1095), 40, col: rgb("#cccccc"))

  // ---------- 滞后环 ----------
  // 呼气相（上方曲线）
  let upper = ((322, 1090), (400, 790), (500, 607), (600, 474), (700, 380), (800, 302), (900, 239), (1000, 190), (1100, 153), (1200, 128), (1300, 113), (1400, 107), (1470, 106))
  pl(cr(upper, n: 14), col: MAR, th: 6.2pt)
  // 吸气相（下方曲线）
  let lower = ((322, 1120), (400, 1046), (500, 953), (600, 843), (700, 699), (800, 549), (900, 405), (1000, 301), (1100, 230), (1200, 180), (1300, 141), (1400, 120), (1470, 106))
  pl(cr(lower, n: 14), col: MAR, th: 6.2pt)

  // 数据点
  for (x, y) in ((497, 606), (595, 473), (691, 381), (876, 248), (1062, 165), (1246, 116), (1470, 106), (505, 952), (696, 699), (912, 399), (1068, 248), (1253, 159)) {
    draw.circle(P(x, y), radius: 22 * u, fill: MAR, stroke: none)
  }

  // 方向箭头
  tri((625, 420), (678, 390), 34)
  tri((850, 480), (800, 520), 34)
})
