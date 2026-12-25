// =====================================================================
// 图 9.4 —— 肺血管阻力随压力升高而降低（CeTZ 手绘矢量重绘）
// 原图：figures/fig9.4.png（1500×1475 px）
// 横轴：动脉或静脉压（cm 水柱）；纵轴：肺血管阻力（cm 水柱/(L/min)）。
// 深栗色曲线（动脉压升高）与棕色曲线（静脉压升高）均随压力升高而下降：
// 肺小动脉被动扩张并募集更多血管，肺血管阻力降低。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 1475
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#f0f0f0")
#let INK = rgb("#111111")
#let MAR = rgb("#662022")
#let TAN = rgb("#9a7a58")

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
  let ax-x = 374
  let ax-y = 1144
  let ax-right = 1480
  let ax-top = 13
  pl(((ax-x, ax-top), (ax-x, ax-y), (ax-right, ax-y)), th: 2pt)

  // 横轴刻度（压力，cm 水柱）：10–40
  let xt = ((374, "10"), (741, "20"), (1115, "30"), (1477, "40"))
  for (x, s) in xt {
    pl(((x, ax-y - 24), (x, ax-y + 24)), th: 1.8pt)
    t(x, ax-y + 82, s, size: 16pt)
  }
  // 纵轴刻度（阻力）：0–300，步长 100
  let yt = ((1144, "0"), (770, "100"), (395, "200"), (13, "300"))
  for (y, s) in yt {
    pl(((ax-x - 40, y), (ax-x + 16, y)), th: 1.8pt)
    t(ax-x - 60, y + 6, s, size: 16pt, anchor: "east")
  }

  // ---------- 轴标题 ----------
  draw.content(P(45, 620), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 20pt, weight: "bold", fill: INK)[肺血管阻力]))
  draw.content(P(130, 620), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 18pt, fill: INK)[(cm H#sub[2]O/L/min)]))
  t(930, 1320, [动脉压或静脉压], size: 20pt, weight: "bold")
  t(930, 1415, [(cm H#sub[2]O)], size: 19pt)

  // ---------- 动脉压升高曲线（深栗色）----------
  let art = ((676, 140), (700, 182), (731, 265), (764, 335), (800, 430), (840, 520), (887, 609), (940, 690), (1004, 762), (1050, 800), (1105, 840), (1160, 875), (1222, 907), (1290, 928), (1370, 945), (1468, 960))
  pl(cr(art, n: 14), col: MAR, th: 6pt)
  for (x, y) in ((731, 265), (887, 609), (1004, 762), (1105, 840), (1222, 907), (1370, 945)) {
    draw.circle(P(x, y), radius: 22 * u, fill: MAR, stroke: none)
  }
  // ---------- 静脉压升高曲线（棕色）----------
  let ven = ((428, 880), (500, 935), (570, 975), (667, 1007), (800, 1045), (935, 1063), (1100, 1072), (1334, 1077), (1390, 1078))
  pl(cr(ven, n: 14), col: TAN, th: 6pt)
  for (x, y) in ((438, 890), (667, 1007), (935, 1063), (1334, 1077)) {
    draw.circle(P(x, y), radius: 22 * u, fill: TAN, stroke: none)
  }

  // ---------- 曲线标注 ----------
  t(1120, 478, [动脉压升高], size: 16pt, fill: MAR)
  t(1120, 558, [压力], size: 16pt, fill: MAR)
  t(800, 845, [静脉压升高], size: 16pt, fill: TAN)
  t(800, 925, [压力], size: 16pt, fill: TAN)
})
