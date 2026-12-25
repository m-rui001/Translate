// 图 9.7：由 NANOGrav 9 年数据导出的基本弦张力 G mu_F 对 g_s 的约束
#set page(width: 15cm, height: (15 * 490 / 1142) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1142
#let H = 490
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for ci in range(0, 2) {
    let ox = 70 + ci * 560
    let oy = 50
    let w = 450
    let h = 380
    let x0s = 0.0
    let x1s = 0.9
    let Xp = (v) => ox + (v - x0s) / (x1s - x0s) * w
    let Yp = (v) => oy + (v + 11) / 2 * h
    axis-box(P, ox, oy, ox + w, oy + h, (0.2, 0.4, 0.6, 0.8), (-11, -10, -9), yfmt: v => $10^(#v)$, fs: 7pt)
    draw.content(P(ox + w / 2, oy - 18), text(size: 11pt, if ci == 0 { $w = 1$ } else { $w = 0.1$ }))
    draw.content(P(ox + w / 2, oy + h + 26), text(size: 9pt)[$g_s$])
    draw.content(P(ox - 48, oy + h / 2), text(size: 9pt, rotate(-90deg, reflow: true)[$G mu$]))
    // 蓝色阴影（上方 F 弦排除区）与粉色阴影（较重弦排除区）
    let ftop = ((0.0, -9.0), (0.1, -9.2), (0.2, -9.35), (0.3, -9.45), (0.45, -9.55), (0.7, -9.62))
    let fbot = if ci == 0 { ((0.0, -9.2), (0.1, -9.3), (0.2, -9.45), (0.3, -9.55), (0.45, -9.62), (0.7, -9.65)) } else { ((0.0, -9.15), (0.1, -9.25), (0.2, -9.32), (0.3, -9.42), (0.45, -9.5), (0.7, -9.6)) }
    draw.line(P(Xp(0.05), Yp(-8.3)), P(Xp(0.05), Yp(-9.7)), stroke: 0.6pt + ink)
    // 计算阴影多边形
    let fillpoly(pts, col) = {
      let q = pts.map(p => P(Xp(p.at(0)), Yp(p.at(1))))
      draw.line(..q, close: true, fill: col, stroke: none)
    }
    fillpoly(((0.05, -9.05), (0.2, -9.15), (0.4, -9.3), (0.7, -9.5), (0.9, -9.58), (0.9, -8.1), (0.05, -8.1)), rgb("#d6e8e3"))
    // 粉色区域（约束带之间）
    if ci == 0 {
      fillpoly(((0.05, -9.8), (0.1, -10.15), (0.2, -9.75), (0.3, -9.55), (0.45, -9.28), (0.62, -9.38), (0.62, -9.42), (0.45, -9.32), (0.3, -9.68), (0.2, -9.92), (0.1, -10.2), (0.05, -10.3)), rgb("#f6d6d0"))
    } else {
      fillpoly(((0.05, -10.3), (0.1, -10.1), (0.2, -9.3), (0.3, -9.55), (0.45, -9.55), (0.68, -9.35), (0.68, -9.38), (0.45, -9.58), (0.3, -9.62), (0.2, -9.35), (0.1, -10.18), (0.05, -10.4)), rgb("#f6d6d0"))
    }
    // 黑色实线（计入所有弦）与虚线（简化模型）
    let top-curve = if ci == 0 { ((0.05, -9.42), (0.1, -9.55), (0.2, -9.78), (0.3, -9.9), (0.45, -9.98), (0.7, -10.02), (0.9, -10.0)) } else { ((0.05, -9.2), (0.1, -9.48), (0.2, -9.5), (0.3, -9.72), (0.45, -9.85), (0.7, -9.95), (0.9, -10.0)) }
    let top-dash = if ci == 0 { ((0.05, -9.32), (0.1, -9.6), (0.2, -9.72), (0.3, -9.82), (0.45, -9.92), (0.7, -9.95), (0.9, -9.88)) } else { ((0.05, -9.22), (0.1, -9.35), (0.2, -9.27), (0.3, -9.45), (0.45, -9.6), (0.7, -9.75), (0.9, -9.78)) }
    let bot-curve = if ci == 0 { ((0.05, -10.8), (0.1, -10.42), (0.2, -10.1), (0.3, -9.88), (0.45, -9.68), (0.62, -9.38), (0.62, -9.42)) } else { ((0.05, -10.9), (0.1, -10.5), (0.2, -10.15), (0.3, -9.95), (0.45, -9.75), (0.68, -9.38), (0.68, -9.42)) }
    plot-line(Xp, Yp, P, top-curve, ink, smooth: true, w: 1.1pt)
    plot-line(Xp, Yp, P, top-dash, ink, smooth: true, w: 1pt, dash: "dashed")
    plot-line(Xp, Yp, P, bot-curve, ink, smooth: true, w: 1.1pt)
    // 圆点标记
    for pt in top-dash { draw.circle(P(Xp(pt.at(0)), Yp(pt.at(1))), radius: 2.4 * u, fill: white, stroke: 0.7pt + ink) }
    for pt in top-curve { draw.circle(P(Xp(pt.at(0)), Yp(pt.at(1))), radius: 2.2 * u, fill: ink) }
    for pt in bot-curve { draw.circle(P(Xp(pt.at(0)), Yp(pt.at(1))), radius: 2.2 * u, fill: ink) }
  }
})
