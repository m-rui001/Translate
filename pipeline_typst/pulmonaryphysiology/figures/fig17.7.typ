// =====================================================================
// 图 17.7 —— 不同程度高碳酸血症下的低氧通气反应（CeTZ 手绘矢量重绘）
// 原图：figures/fig17.7.png（1500×1460 px）
// 横轴：肺泡 PO2（mmHg）；纵轴：通气量（L/min BTPS）。
// 三条曲线对应肺泡 PCO2 = 35.8、43.7、48.7 mmHg：
//   PCO2 越高，同一 PO2 下低氧通气反应越强；低 PCO2 曲线在 PO2≈65 后为水平虚线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 1460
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
  let ax-x = 247
  let ax-y = 1172
  let ax-right = 1045
  let ax-top = 16
  pl(((ax-x, ax-top), (ax-x, ax-y), (ax-right, ax-y)), th: 1.2pt)

  // 横轴刻度（PO2，mmHg）：20–140，步长 20
  for i in range(7) {
    let x = 247 + i * 130
    pl(((x, ax-y - 30), (x, ax-y + 30)), th: 1pt)
    t(x, ax-y + 80, str(20 + i * 20), size: 11pt)
  }
  // 纵轴刻度（L/min BTPS）：0–70，步长 10
  let yt = ((1172, "0"), (1015, "10"), (848, "20"), (681, "30"), (515, "40"), (348, "50"), (181, "60"), (16, "70"))
  for (y, s) in yt {
    pl(((ax-x - 35, y), (ax-x + 35, y)), th: 1pt)
    t(ax-x - 52, y, s, size: 11pt, anchor: "east")
  }

  // ---------- 轴标题 ----------
  draw.content(P(85, 600), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 12pt, weight: "bold", fill: INK)[通气量 (L/分钟 BTPS)]))
  t(646, 1330, [Alveolar PO#sub[2]], size: 12pt, weight: "bold")
  t(646, 1400, [(mmHg)], size: 12pt)

  // ---------- 三组低氧反应曲线 ----------
  // PCO2 = 35.8 mmHg（最陡，末端为水平虚线）
  let c1 = ((329, 115), (333, 200), (334, 300), (336, 400), (340, 500), (347, 600), (359, 700), (379, 800), (415, 900), (499, 1000), (560, 1012))
  pl(cr(c1, n: 10), col: MAR, th: 3.4pt)
  pl(((560, 1016), (1022, 1016)), col: MAR, th: 3.4pt, dash: (12pt, 9pt))

  // PCO2 = 43.7 mmHg
  let c2 = ((412, 848), (500, 886), (600, 921), (700, 945), (800, 962), (900, 975), (1000, 985), (1025, 987))
  pl(cr(c2, n: 10), col: MAR, th: 3.4pt)

  // PCO2 = 48.7 mmHg
  let c3 = ((397, 353), (400, 406), (453, 500), (500, 551), (561, 600), (700, 677), (800, 719), (900, 755), (1000, 789), (1030, 798))
  pl(cr(c3, n: 10), col: MAR, th: 3.4pt)

  // ---------- 图内注释 ----------
  t(810, 228, [低氧 + 高碳酸 = 协同增强], size: 11.5pt, weight: "bold")
  t(1028, 777, [Alveolar PCO#sub[2] = 48.7], size: 10.5pt, anchor: "west")
  t(1028, 932, [Alveolar PCO#sub[2] = 43.7], size: 10.5pt, anchor: "west")
  t(1028, 1002, [Alveolar PCO#sub[2] = 35.8], size: 10.5pt, anchor: "west")
})
