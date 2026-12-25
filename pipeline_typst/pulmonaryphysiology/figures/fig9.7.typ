// =====================================================================
// 图 9.7 —— 沿肺向上的灌注分布（CeTZ 手绘矢量重绘）
// 原图：figures/fig9.7.png（1500×1630 px）
// 横轴：沿肺向上的距离（cm，0 = 肺底 Bottom，25 = 肺尖 Top）；
// 纵轴：单位肺容积血流量（mL/min/100 mL）。
// 血流量在距肺底约 3–4 cm 处达到峰值（约 155），随后近似线性下降；
// 末端点线为向肺尖的线性外推。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 1630
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#f0f0f0")
#let INK = rgb("#111111")
#let MAR = rgb("#662022")

#let t(x, y, body, size: 12pt, fill: INK, anchor: "center", weight: "regular") = {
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

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ---------- 坐标轴 ----------
  let ax-x = 293
  let ax-y = 1270
  let ax-right = 1490
  let ax-top = 68
  pl(((ax-x, ax-top), (ax-x, ax-y), (ax-right, ax-y)), th: 2pt)

  // 横轴刻度（距离，cm）：0–25，步长 5
  let xt = ((293, "0"), (504, "5"), (714, "10"), (924, "15"), (1134, "20"), (1344, "25"))
  for (x, s) in xt {
    pl(((x, ax-y - 26), (x, ax-y + 26)), th: 1.8pt)
    t(x, ax-y + 82, s, size: 17pt)
  }
  // 纵轴刻度（血流量）：0–150，步长 50
  let yt = ((1270, "0"), (870, "50"), (470, "100"), (68, "150"))
  for (y, s) in yt {
    pl(((ax-x - 22, y), (ax-x + 18, y)), th: 1.8pt)
    t(ax-x - 40, y + 6, s, size: 17pt, anchor: "east")
  }

  // ---------- 轴标题 ----------
  draw.content(P(48, 660), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 20pt, weight: "bold", fill: INK)[单位体积血流量]))
  t(900, 1465, [距肺尖距离], size: 20pt, weight: "bold")
  t(900, 1555, [(cm)], size: 19pt)

  // ---------- 曲线（数据点 + 平滑连接）----------
  let dots = ((322, 182), (342, 198), (397, 111), (506, 45), (592, 110), (632, 165), (669, 230), (696, 304), (739, 370), (784, 431), (839, 482), (870, 532), (910, 590), (948, 642), (997, 719), (1055, 797), (1110, 830), (1151, 872))
  let curve = ((322, 182), (342, 198), (380, 140), (420, 90), (470, 60), (510, 45), (548, 54), (592, 110), (632, 165), (669, 230), (696, 304), (739, 370), (784, 431), (839, 482), (870, 532), (910, 590), (948, 642), (997, 719), (1055, 797), (1110, 830), (1151, 872), (1168, 890))
  pl(cr(curve, n: 12), col: MAR, th: 7pt)
  // 末端点线外推
  pl(((1168, 890), (1349, 1052)), col: MAR, th: 7pt, dash: (5pt, 9pt))
  for (x, y) in dots {
    draw.circle(P(x, y), radius: 24 * u, fill: MAR, stroke: none)
  }

  // ---------- 图内标注 ----------
  t(400, 1188, [底部], size: 17pt)
  t(1262, 1188, [顶部], size: 17pt)
})
