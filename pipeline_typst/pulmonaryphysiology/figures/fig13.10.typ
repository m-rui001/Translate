// =====================================================================
// 图 13.10 —— 肺血管对缺氧的反应（CeTZ 手绘矢量重绘）
// 原图：figures/fig13.10.png（1500×1352 px）
// 横轴：肺泡 PO2（mmHg）；纵轴：血流量（% 对照值）。
// 曲线带 7 个数据点：PO2 从 25 升至 180 mmHg 时，血流量由 30% 升至约 96%，
// 体现缺氧性肺血管收缩使局部血流减少、氧多区域血流增加。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 1352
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
  let ax-x = 352
  let ax-y = 1097
  let ax-right = 1465
  let ax-top = 19
  pl(((ax-x, ax-top), (ax-x, ax-y), (ax-right, ax-y)), th: 1.4pt)

  // 横轴刻度（PO2，mmHg）：0–200，步长 50
  let xt = ((352, "0"), (638, "50"), (900, "100"), (1178, "150"), (1454, "200"))
  for (x, s) in xt {
    pl(((x, ax-y - 28), (x, ax-y + 28)), th: 1.4pt)
    t(x, ax-y + 78, s, size: 14pt)
  }
  // 纵轴刻度（血流量，% 对照）：0–100，步长 20
  let yt = ((1097, "0"), (881, "20"), (666, "40"), (450, "60"), (235, "80"), (19, "100"))
  for (y, s) in yt {
    pl(((ax-x - 28, y), (ax-x + 28, y)), th: 1.4pt)
    t(ax-x - 47, y + 6, s, size: 14pt, anchor: "east")
  }

  // ---------- 轴标题 ----------
  draw.content(P(95, 520), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 15pt, weight: "bold", fill: INK)[血流]))
  draw.content(P(162, 520), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 13.5pt, fill: INK)[(% 对照)]))
  t(700, 1225, [Alveolar PO#sub[2]], size: 16pt, weight: "bold")

  // ---------- 反应曲线（7 个数据点：25,30 50,50 75,70 100,80 125,88 150,93 180,96）----------
  let dots = ((490, 773), (628, 558), (765, 343), (903, 235), (1041, 148), (1179, 94), (1344, 62))
  let curve = ((490, 773), (628, 558), (765, 343), (903, 235), (1041, 148), (1179, 94), (1344, 62), (1454, 56))
  pl(cr(curve, n: 20), col: MAR, th: 4.6pt)
  for (x, y) in dots {
    draw.circle(P(x, y), radius: 17 * u, fill: MAR, stroke: none)
  }
})
