// =====================================================================
// 图 9.9 —— 肺缺氧引起的血管收缩导致血流变化（CeTZ 手绘矢量重绘）
// 原图：figures/fig9.9.png（1500×1311 px）
// 横轴：肺泡 PO2（mmHg，0–200）；纵轴：血流量（% 对照值，0–100）。
// 肺泡 PO2 降低时局部血流减少（缺氧性肺血管收缩），使血液转向通气良好区域；
// 数据点：25→30%、50→50%、75→70%、100→80%、125→88%、150→93%、180→96%。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 1311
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
#let cr(pts, n: 16) = {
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
  let ax-x = 339
  let ax-y = 1097
  let ax-right = 1480
  let ax-top = 18
  pl(((ax-x, ax-top), (ax-x, ax-y), (ax-right, ax-y)), th: 2pt)

  // 横轴刻度（PO2，mmHg）：0–200，步长 50
  let xt = ((339, "0"), (631, "50"), (900, "100"), (1175, "150"), (1450, "200"))
  for (x, s) in xt {
    pl(((x, ax-y - 24), (x, ax-y + 24)), th: 1.8pt)
    t(x, ax-y + 82, s, size: 14pt)
  }
  // 纵轴刻度（血流量，% 对照）：0–100，步长 20
  let yt = ((1097, "0"), (881, "20"), (666, "40"), (450, "60"), (235, "80"), (18, "100"))
  for (y, s) in yt {
    pl(((ax-x - 22, y), (ax-x + 18, y)), th: 1.8pt)
    t(ax-x - 42, y + 6, s, size: 14pt, anchor: "east")
  }

  // ---------- 轴标题 ----------
  draw.content(P(48, 520), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 16.5pt, weight: "bold", fill: INK)[血流]))
  draw.content(P(128, 520), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 14pt, fill: INK)[(percent 对照)]))
  t(700, 1225, [Alveolar PO#sub[2]], size: 17.5pt, weight: "bold")

  // ---------- 曲线与 7 个数据点 ----------
  let dots = ((491, 771), (649, 557), (758, 358), (896, 229), (1017, 140), (1173, 99), (1336, 64))
  let curve = ((491, 771), (570, 665), (649, 557), (700, 460), (758, 358), (825, 285), (896, 229), (955, 180), (1017, 140), (1090, 115), (1173, 99), (1250, 80), (1336, 64), (1454, 58))
  pl(cr(curve, n: 16), col: MAR, th: 6pt)
  for (x, y) in dots {
    draw.circle(P(x, y), radius: 23 * u, fill: MAR, stroke: none)
  }

  // ---------- 图内说明文字 ----------
  t(1020, 600, [局部效应，由…产生], size: 12.5pt)
  t(1020, 668, [closure of a normally open K#super[+]], size: 12.5pt)
  t(1020, 740, [平滑肌通道], size: 12.5pt)
})
