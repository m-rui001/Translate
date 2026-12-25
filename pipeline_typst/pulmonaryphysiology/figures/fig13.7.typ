// =====================================================================
// 图 13.7 —— V/Q 与肺泡气体的分布（CeTZ 手绘矢量重绘）
// 原图：figures/fig13.7.png（1500×1303 px）
// 横轴：肺泡 PO2（mmHg）；纵轴：肺泡 PCO2（mmHg）。
// 曲线从静脉端（低 V/Q，PCO2≈46、PO2≈40）经正常点延伸至（高 V/Q，PO2≈150、PCO2=0）；
// 肺内各水平的数据点经灰色虚线投影到曲线上，虚线弧表示从肺尖到肺底的连续变化。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 1303
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#f0f0f0")
#let INK = rgb("#111111")
#let MAR = rgb("#662022")
#let LUNG = rgb("#c4b2b2")
#let TAN = rgb("#8f6a4a")
#let GRAY = rgb("#7a7a7a")

#let t(x, y, body, size: 11pt, fill: INK, anchor: "center", weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body))
}
#let pl(pts, col: INK, th: 1pt, dash: none) = {
  let st = if dash == none { (paint: col, thickness: th) } else { (paint: col, thickness: th, dash: dash) }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
}
#let cr(pts, n: 12) = {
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

// 肺轮廓：两叶 + 纵隔切迹，实心浅灰褐、黑色粗描边
#let lungs() = {
  // 左肺（画面左侧）：上尖下宽，内侧贴纵隔
  let left = ((505, 40), (455, 75), (425, 160), (410, 270), (420, 355), (455, 400), (520, 410), (545, 385), (535, 300), (540, 200), (560, 110), (545, 55))
  draw.line(..cr(left, n: 8).map(p => P(p.at(0), p.at(1))), close: true, stroke: (paint: INK, thickness: 2.4pt), fill: LUNG)
  // 右肺（画面右侧）
  let right = ((655, 35), (700, 22), (745, 65), (765, 150), (760, 300), (740, 390), (690, 415), (650, 390), (640, 300), (650, 180), (635, 80))
  draw.line(..cr(right, n: 8).map(p => P(p.at(0), p.at(1))), close: true, stroke: (paint: INK, thickness: 2.4pt), fill: LUNG)
  // 气管与左右主支气管（棕色）
  draw.line(P(568, 8), P(565, 120), P(560, 155), stroke: (paint: TAN, thickness: 9pt, cap: "round"))
  draw.line(P(560, 155), P(535, 195), P(495, 225), stroke: (paint: TAN, thickness: 6pt, cap: "round"))
  draw.line(P(560, 155), P(595, 185), P(655, 205), stroke: (paint: TAN, thickness: 6pt, cap: "round"))
  // 心脏（白色带黑边，位于两肺之间偏下）
  let heart = ((558, 310), (605, 295), (642, 335), (628, 392), (585, 405), (555, 365))
  draw.line(..cr(heart, n: 8).map(p => P(p.at(0), p.at(1))), close: true, stroke: (paint: INK, thickness: 2.2pt), fill: rgb("#f4f4f4"))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ---------- 坐标轴 ----------
  let ax-x = 257
  let ax-y = 1022
  let ax-right = 1480
  let ax-top = 430
  pl(((ax-x, ax-top), (ax-x, ax-y), (ax-right, ax-y)), th: 1.6pt)

  // 横轴刻度（PO2，mmHg）：40–140
  let xt = ((371, "40"), (572, "60"), (772, "80"), (979, "100"), (1179, "120"), (1379, "140"))
  for (x, s) in xt {
    pl(((x, ax-y - 30), (x, ax-y + 30)), th: 1.4pt)
    t(x, ax-y + 78, s, size: 14pt)
  }
  // 纵轴刻度（PCO2，mmHg）：0–60
  let yt = ((1022, "0"), (830, "20"), (636, "40"), (442, "60"))
  for (y, s) in yt {
    pl(((ax-x - 28, y), (ax-x + 28, y)), th: 1.4pt)
    t(ax-x - 45, y + 6, s, size: 14pt, anchor: "east")
  }

  // ---------- 轴标题 ----------
  draw.content(P(50, 760), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 15pt, weight: "bold", fill: INK)[PCO#sub[2]]))
  draw.content(P(128, 760), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 14pt, fill: INK)[(mmHg)]))
  t(850, 1210, [PO#sub[2]], size: 16pt, weight: "bold")
  t(850, 1270, [(mmHg)], size: 14.5pt)

  // ---------- 曲线 ----------
  let curve = (
    (360, 578), (371, 580), (500, 586), (600, 590), (700, 595), (800, 603),
    (900, 615), (1000, 634), (1100, 660), (1200, 700), (1300, 753),
    (1360, 812), (1415, 890), (1455, 960), (1478, 1020),
  )
  pl(cr(curve, n: 14), col: MAR, th: 5pt)

  // ---------- 肺示意图与投影虚线 ----------
  // 肺位于曲线上方，肺内 8 个取样点投影到曲线的数据点
  let dots-lung = ((690, 68), (688, 115), (685, 160), (692, 205), (690, 255), (686, 305), (684, 355), (682, 395))
  let dots-curve = ((1300, 753), (1179, 692), (1080, 654), (1010, 638), (977, 630), (940, 623), (900, 615), (846, 607))
  for i in range(dots-lung.len()) {
    let a = dots-lung.at(i)
    let b = dots-curve.at(i)
    pl((a, b), col: GRAY, th: 2.2pt, dash: (10pt, 8pt))
  }
  lungs()
  for (x, y) in dots-lung {
    draw.circle(P(x, y), radius: 13 * u, fill: MAR, stroke: none)
  }

  // 外侧灰色虚线弧：自气管顶端向右上拱起，止于曲线右端（右下角）
  let arc = ()
  let cx = 575
  let cy = 1020
  let rx = 903
  let ry = 985
  for i in range(61) {
    let a = (90 - 90 * i / 60) * calc.pi / 180
    arc.push((cx + rx * calc.cos(a), cy - ry * calc.sin(a)))
  }
  pl(arc, col: GRAY, th: 2.4pt, dash: (12pt, 9pt))
  // 由心脏指向肺尖的短虚线（示意血流方向）
  pl(((575, 360), (760, 45)), col: GRAY, th: 2.2pt, dash: (9pt, 8pt))

  // 曲线上的数据点
  for (x, y) in dots-curve {
    draw.circle(P(x, y), radius: 14 * u, fill: MAR, stroke: none)
  }
  draw.circle(P(371, 580), radius: 14 * u, fill: MAR, stroke: none)
  draw.circle(P(1478, 1020), radius: 14 * u, fill: MAR, stroke: none)

  // ---------- 图内注释 ----------
  t(430, 462, [低], size: 12pt, fill: MAR)
  t(430, 514, [V#sub[一个]/Q], size: 12pt, fill: MAR)
  t(1330, 845, [高], size: 12pt, fill: MAR)
  t(1330, 895, [V#sub[一个]/Q], size: 12pt, fill: MAR)
})
