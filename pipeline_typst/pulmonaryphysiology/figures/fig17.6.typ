// =====================================================================
// 图 17.6 —— 高碳酸血症通气反应（CeTZ 手绘矢量重绘）
// 原图：figures/fig17.6.png（1455×1991 px）
// 横轴：肺泡 PCO2（mmHg）；纵轴：通气量（L/min BTPS）。
// 反应近似线性：PCO2 从约 20 mmHg 升至 50 mmHg 时，通气量由 0 升至约 38 L/min。
// 20 mmHg 以下的虚线段为向正常静息点的外推。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1455
#let H = 1991
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#f0f0f0")
#let INK = rgb("#111111")
#let MAR = rgb("#662022")

#let t(x, y, body, size: 14pt, fill: INK, anchor: "center", weight: "regular") = {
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
  let ax-x = 387
  let ax-y = 1594
  let ax-right = 1400
  let ax-top = 21
  pl(((ax-x, ax-top), (ax-x, ax-y), (ax-right, ax-y)), th: 1.2pt)

  // 横轴刻度（mmHg）：20–50，步长 10
  let xt = ((441, "20"), (752, "30"), (1052, "40"), (1364, "50"))
  for (x, s) in xt {
    pl(((x, ax-y - 45), (x, ax-y + 45)), th: 1pt)
    t(x, ax-y + 110, s, size: 14pt)
  }
  // 纵轴刻度（L/min BTPS）：0–50，步长 10
  let yt = ((1594, "0"), (1291, "10"), (971, "20"), (656, "30"), (344, "40"), (21, "50"))
  for (y, s) in yt {
    pl(((ax-x - 48, y), (ax-x + 48, y)), th: 1pt)
    t(ax-x - 75, y, s, size: 14pt, anchor: "east")
  }

  // ---------- 轴标题 ----------
  draw.content(P(120, 820), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 16pt, weight: "bold", fill: INK)[通气量 (L/分钟 BTPS)]))
  t(905, 1870, [Alveolar PCO#sub[2]], size: 16pt, weight: "bold")
  t(905, 1965, [(mmHg)], size: 16pt)

  // ---------- 反应曲线 ----------
  // 实线：逐点量自原图（行采样 y → 曲线 x）
  let solid = (
    (887, 1400), (934, 1300), (981, 1200), (1028, 1100), (1075, 1000),
    (1122, 900), (1169, 800), (1217, 700), (1264, 600), (1311, 500),
    (1338, 450), (1361, 408),
  )
  pl(cr(solid, n: 12), col: MAR, th: 3.4pt)
  // 虚线：向静息区的外推
  pl(((795, 1588), (887, 1400)), col: MAR, th: 3.4pt, dash: (14pt, 10pt))
})
