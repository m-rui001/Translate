// =====================================================================
// 图 13.5 —— 通气–血流线（CeTZ 手绘矢量重绘）
// 原图：figures/fig13.5.png（1500×836 px）
// 横轴：肺泡 PO2（mmHg）；纵轴：肺泡 PCO2（mmHg）。
// 曲线连接 V/Q=0 的静脉点（40,45）、V/Q=1 的（100,40）与 V/Q=∞ 的（150,0）。
// 曲线上方三幅肺泡–毛细血管小示意图分别对应低 V/Q、正常与高 V/Q。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 836
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#f0f0f0")
#let INK = rgb("#111111")
#let MAR = rgb("#662022")
#let GRAY = rgb("#7a7a7a")

#let t(x, y, body, size: 10.5pt, fill: INK, anchor: "center", weight: "regular") = {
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

  // 肺泡–毛细血管小示意：cx 为中心 x，cy 为肺泡圆心 y，col 为毛细血管颜色
#let alveo-cap(cx, cy, col, duct-y0: 70) = {
  // 毛细血管 C 形半环（左侧开口），线宽取原图约 16 px
  let r = 78
  let pts = ()
  for i in range(57) {
    let a = (150 - 300 * i / 56) * calc.pi / 180
    pts.push(P(cx + r * calc.cos(a), cy - r * calc.sin(a)))
  }
  draw.line(..pts, stroke: (paint: col, thickness: 7.4pt, cap: "round"))
  // 水平供血小段（左上入、右下出）
  pl(((cx - 130, cy - 56), (cx - 52, cy - 56)), col: col, th: 7.4pt)
  pl(((cx + 56, cy + 56), (cx + 150, cy + 56)), col: col, th: 7.4pt)
  // 肺泡
  draw.circle(P(cx, cy), radius: 56 * u, fill: rgb("#cfcfcf"), stroke: none)
  // 上方导管
  draw.rect(P(cx - 15, duct-y0), P(cx + 15, cy - 45), fill: rgb("#e2e2e2"), stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ---------- 坐标轴 ----------
  let ax-x = 223
  let ax-y = 601
  let ax-right = 1320
  let ax-top = 8
  pl(((ax-x, ax-top), (ax-x, ax-y), (ax-right, ax-y)), th: 1.4pt)

  // 横轴刻度（PO2，mmHg）：0,50,100,150
  let xt = ((223, "0"), (575, "50"), (933, "100"), (1287, "150"))
  for (x, s) in xt {
    pl(((x, ax-y - 22), (x, ax-y + 22)), th: 1.2pt)
    t(x, ax-y + 62, s, size: 11pt)
  }
  // 纵轴刻度（PCO2，mmHg）：0,50
  let yt = ((601, "0"), (276, "50"))
  for (y, s) in yt {
    pl(((ax-x - 20, y), (ax-x + 20, y)), th: 1.2pt)
    t(ax-x - 42, y + 4, s, size: 11pt, anchor: "east")
  }

  // ---------- 轴标题 ----------
  draw.content(P(60, 340), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 12pt, weight: "bold", fill: INK)[PCO#sub[2]]))
  draw.content(P(20, 430), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 11pt, fill: INK)[(mmHg)]))
  t(760, 742, [PO#sub[2]], size: 12pt, weight: "bold")
  t(760, 795, [(mmHg)], size: 11pt)

  // ---------- 三个肺泡–毛细血管示意 ----------
  // 由左至右：低 V/Q（浅棕）、正常（深棕）、高 V/Q（浅粉）
  alveo-cap(505, 205, rgb("#8f6a4a"), duct-y0: 62)
  draw.rect(P(490, 62), P(520, 88), fill: INK, stroke: none)
  alveo-cap(929, 205, rgb("#732a24"), duct-y0: 62)
  draw.rect(P(914, 62), P(944, 88), fill: rgb("#e2e2e2"), stroke: none)
  alveo-cap(1327, 318, rgb("#c4a3a3"), duct-y0: 175)
  draw.rect(P(1312, 175), P(1342, 201), fill: rgb("#e2e2e2"), stroke: none)
  draw.rect(P(1210, 190), P(1240, 212), fill: INK, stroke: none)

  // 虚线引线（示意图 → 曲线上对应点）
  pl(((505, 268), (505, 296)), col: GRAY, th: 1.4pt, dash: (4pt, 5pt))
  pl(((929, 268), (929, 338)), col: GRAY, th: 1.4pt, dash: (4pt, 5pt))
  pl(((1327, 385), (1327, 590)), col: GRAY, th: 1.4pt, dash: (4pt, 5pt))

  // ---------- 通气–血流线 ----------
  let curve = (
    (493, 296), (510, 302), (600, 313), (700, 316), (800, 321), (900, 333),
    (1000, 353), (1100, 388), (1200, 454), (1260, 520), (1287, 601),
  )
  pl(cr(curve, n: 14), col: MAR, th: 4.2pt)
  // 三个关键点在曲线上
  for (x, y) in ((496, 298), (929, 340), (1287, 600)) {
    draw.circle(P(x, y), radius: 11 * u, fill: MAR, stroke: none)
  }

  // ---------- 图内注释 ----------
  t(505, 370, [V/Q = 0], size: 10pt, fill: GRAY)
  t(505, 428, [减少], size: 11.5pt)
  t(505, 478, [V#sub[一个]/Q], size: 11.5pt)
  t(929, 402, [V/Q = 1], size: 10pt, fill: GRAY)
  t(929, 452, [正常], size: 11.5pt)
  t(1215, 550, [V/Q = ∞], size: 10pt, fill: GRAY)
  t(1370, 568, [增加], size: 11.5pt)
  t(1370, 620, [V#sub[一个]/Q], size: 11.5pt)
})
