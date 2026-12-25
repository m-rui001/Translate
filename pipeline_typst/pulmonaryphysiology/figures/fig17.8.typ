// =====================================================================
// 图 17.8 —— 不同程度低氧下的高碳酸血症通气反应（CeTZ 手绘矢量重绘）
// 原图：figures/fig17.8.png（1500×2181 px）
// 横轴：肺泡 PCO2（mmHg）；纵轴：通气量（L/min BTPS）。
// 三条曲线对应肺泡 PO2 = 37、47、110(mmHg)：
//   低氧越重（37、47），曲线越陡且上移；PO2=110 时曲线位于右下方。
//   每条曲线在低 PCO2 端以虚线延伸至静息区。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 2181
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

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ---------- 坐标轴 ----------
  let ax-x = 375
  let ax-y = 1781
  let ax-right = 1350
  let ax-top = 245
  pl(((ax-x, ax-top), (ax-x, ax-y), (ax-right, ax-y)), th: 1.2pt)

  // 横轴刻度（PCO2，mmHg）：20–50，步长 10
  let xt = ((441, "20"), (743, "30"), (1030, "40"), (1336, "50"))
  for (x, s) in xt {
    pl(((x, ax-y - 38), (x, ax-y + 38)), th: 1pt)
    t(x, ax-y + 100, s, size: 11pt)
  }
  // 纵轴刻度（L/min BTPS）：0–50，步长 10
  let yt = ((1781, "0"), (1478, "10"), (1170, "20"), (864, "30"), (557, "40"), (249, "50"))
  for (y, s) in yt {
    pl(((ax-x - 45, y), (ax-x + 45, y)), th: 1pt)
    t(ax-x - 66, y, s, size: 11pt, anchor: "east")
  }

  // ---------- 轴标题 ----------
  draw.content(P(115, 1010), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 12.5pt, weight: "bold", fill: INK)[通气量 (L/分钟 BTPS)]))
  t(880, 1990, [Alveolar PCO#sub[2]], size: 12.5pt, weight: "bold")
  t(880, 2085, [(mmHg)], size: 12.5pt)

  // ---------- 三条反应曲线 ----------
  // PO2 = 37 mmHg：最陡、最靠上；左端虚线水平段
  pl(((452, 1197), (695, 1193)), col: MAR, th: 3.4pt, dash: (12pt, 9pt))
  let c37 = ((700, 1191), (748, 1140), (768, 1000), (782, 900), (794, 800), (804, 700), (814, 600), (823, 500), (832, 400), (841, 300), (851, 200), (856, 185))
  pl(cr(c37, n: 10), col: MAR, th: 3.4pt)

  // PO2 = 47 mmHg：居中；左端虚线水平段
  pl(((452, 1417), (710, 1417)), col: MAR, th: 3.4pt, dash: (12pt, 9pt))
  let c47 = ((735, 1390), (800, 1329), (851, 1200), (881, 1100), (910, 1000), (937, 900), (966, 800), (995, 700), (1020, 610), (1045, 545))
  pl(cr(c47, n: 10), col: MAR, th: 3.4pt)

  // PO2 = 110：最靠右下；底部虚线延伸至横轴附近
  pl(((735, 1770), (938, 1425)), col: MAR, th: 3.4pt, dash: (12pt, 9pt))
  let c110 = ((950, 1410), (1004, 1300), (1051, 1200), (1099, 1100), (1146, 1000), (1193, 900), (1241, 800), (1288, 700), (1315, 610), (1336, 545))
  pl(cr(c110, n: 10), col: MAR, th: 3.4pt)

  // ---------- 图内注释 ----------
  t(855, 42, [Alveolar PO#sub[2]], size: 11pt, fill: MAR)
  t(855, 97, [= 37], size: 11pt, fill: MAR)
  t(1005, 380, [Alveolar PO#sub[2]], size: 11pt, fill: MAR)
  t(1005, 435, [= 47], size: 11pt, fill: MAR)
  t(1330, 660, [110°], size: 11pt, fill: MAR, anchor: "west")
})
