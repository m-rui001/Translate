// =====================================================================
// 图 5.6 —— 气道阻力与肺容积（CeTZ 手绘矢量重绘）
// 原图：figures/fig5.6.png（1500×1276 px）
// 横轴：肺容积（L）；左纵轴：气道阻力 AWR（cm water/L/sec）——深栗色实线；
// 右纵轴：气道传导率 Conductance（L/sec/cm water）——棕色虚线。
// 随肺容积增加，气道阻力呈指数下降，传导率（阻力的倒数）近似线性上升。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 1276
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#f0f0f0")
#let INK = rgb("#111111")
#let MAR = rgb("#662022")
#let TAN = rgb("#9a7a58")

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

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ---------- 坐标轴 ----------
  let ax-l = 232
  let ax-r = 1289
  let ax-y = 1070
  let ax-top = 14
  pl(((ax-l, ax-top), (ax-l, ax-y), (ax-r, ax-y), (ax-r, ax-top)), th: 1.6pt)

  // 横轴刻度（肺容积，L）：0–8，步长 2
  let xt = ((232, "0"), (491, "2"), (747, "4"), (1014, "6"), (1289, "8"))
  for (x, s) in xt {
    pl(((x, ax-y - 24), (x, ax-y + 24)), th: 1.4pt)
    t(x, ax-y + 80, s, size: 17pt)
  }
  // 左纵轴刻度（AWR）：0–4
  for i in range(5) {
    let y = 1070 - i * 264
    pl(((ax-l - 24, y), (ax-l + 24, y)), th: 1.4pt)
    t(ax-l - 48, y + 6, str(i), size: 17pt, anchor: "east")
  }
  // 右纵轴刻度（Conductance）：0–4
  for i in range(5) {
    let y = 1070 - i * 264
    pl(((ax-r - 24, y), (ax-r + 24, y)), th: 1.4pt)
    t(ax-r + 48, y + 6, str(i), size: 17pt, anchor: "west")
  }

  // ---------- 轴标题 ----------
  draw.content(P(52, 520), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 17pt, weight: "bold", fill: INK)[气道阻力 (cmH2O/(L/s))]))
  draw.content(P(1462, 520), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 17pt, weight: "bold", fill: INK)[传导率 (L/(s·cmH2O))]))
  t(760, 1235, [肺容积 (L)], size: 17pt, weight: "bold")

  // ---------- 气道阻力曲线（深栗色实线）----------
  let awr = (
    (447, 44), (451, 80), (461, 160), (475, 240), (493, 320), (517, 400),
    (547, 480), (586, 560), (635, 640), (700, 720), (788, 800), (923, 880),
    (1000, 910), (1100, 937), (1148, 950),
  )
  pl(cr(awr, n: 14), col: MAR, th: 5.2pt)
  // ---------- 传导率直线（棕色虚线）----------
  pl(((445, 1015), (1148, 612)), col: TAN, th: 7pt, dash: (22pt, 20pt))

  // ---------- 曲线标注 ----------
  t(515, 90, [AWR], size: 14pt, fill: MAR)
  t(1000, 558, [传导率], size: 15pt, fill: TAN)
})
