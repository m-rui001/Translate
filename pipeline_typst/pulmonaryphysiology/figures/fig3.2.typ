// =====================================================================
// 图 3.2 —— 随运动强度增加，潮气量与呼吸频率的变化（CeTZ 手绘矢量重绘）
// 原图：figures/fig3.2.png（1500×558 px）
// 左面板：潮气量（Tidal volume）随摄氧量（VO2）增加先陡升后趋于平台；
// 右面板：呼吸频率（Respiratory frequency）随 VO2 增加先缓升、后以更陡斜率上升。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 585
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
#let pl(pts, col: INK, th: 1pt) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: th))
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

  // ---------- 左面板坐标轴 ----------
  pl(((86, 20), (86, 459), (625, 459)), th: 1.4pt)
  draw.content(P(28, 240), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 14pt, weight: "bold", fill: INK)[潮气量]))
  t(390, 535, [VO#sub[2]], size: 14pt, weight: "bold")
  // 左面板曲线：先陡升后平台
  let c1 = ((133, 434), (135, 400), (140, 360), (148, 325), (159, 300), (178, 265), (200, 231), (230, 198), (265, 172), (300, 158), (350, 143), (400, 135), (460, 129), (520, 125), (580, 121), (625, 117))
  pl(cr(c1, n: 14), col: MAR, th: 4.8pt)

  // ---------- 右面板坐标轴 ----------
  pl(((952, 20), (952, 459), (1498, 459)), th: 1.4pt)
  draw.content(P(892, 250), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 14pt, weight: "bold", fill: INK)[呼吸频率]))
  t(1272, 535, [VO#sub[2]], size: 14pt, weight: "bold")
  // 右面板曲线：低强度缓升，高强度折点上翘
  let c2 = ((985, 425), (1050, 412), (1100, 401), (1150, 390), (1200, 375), (1235, 355), (1265, 336), (1300, 327), (1340, 302), (1400, 262), (1450, 229), (1498, 195))
  pl(cr(c2, n: 14), col: MAR, th: 4.8pt)
})
