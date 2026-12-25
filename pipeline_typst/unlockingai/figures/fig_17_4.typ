// =====================================================================
// 图 17.4  重构损失曲线（两面板）：修改前/后
// 原图：fig_17_4.png（996×323 px）。横轴 Epoch、纵轴 Reconstruction Loss；
// 蓝/红/绿曲线分别对应不同模型或数据集，尖峰形态按原图近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.5
#let u = W / 996
#let H = 323
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh")
#let blue = rgb("#1f5fc0")
#let red = rgb("#d02020")
#let green = rgb("#1a9a3a")

#let interp(x, pts) = {
  if x <= pts.at(0).at(0) { return pts.at(0).at(1) }
  for i in range(pts.len() - 1) {
    let a = pts.at(i); let b = pts.at(i + 1)
    if x <= b.at(0) {
      let t = (x - a.at(0)) / (b.at(0) - a.at(0))
      return a.at(1) + (b.at(1) - a.at(1)) * t
    }
  }
  pts.at(pts.len() - 1).at(1)
}

#canvas({
  draw.rect(P(0, 0), P(996, 323), fill: white, stroke: none)
  let panel(ox, title, series) = {
    let x0 = ox + 62; let pw = 360; let y0 = 30; let ph = 230
    let X(e) = x0 + e / 70 * pw
    let Y(v) = y0 + ph - v / 3.2 * ph
    // 网格
    for k in range(1, 7) { draw.line(P(x0, Y(k * 0.5)), P(x0 + pw, Y(k * 0.5)), stroke: 0.4pt + luma(215)) }
    for e in (0, 10, 20, 30, 40, 50, 60, 70) {
      draw.line(P(X(e), y0), P(X(e), y0 + ph), stroke: 0.4pt + luma(215))
      draw.content(P(X(e), y0 + ph + 12), text(size: 7pt)[#e], anchor: "center")
    }
    for v in (0, 0.5, 1, 1.5, 2, 2.5, 3) {
      draw.content(P(x0 - 8, Y(v)), text(size: 7pt)[#if v == 0 { "0" } else { str(v) }], anchor: "east")
    }
    // 曲线
    for s in series {
      let pts = ()
      for i in range(0, 281) {
        let e = i / 280 * 70
        pts.push(P(X(e), Y(interp(e, s.at(1)))))
      }
      draw.line(..pts, stroke: 1.1pt + s.at(0))
    }
    draw.rect(P(x0, y0), P(x0 + pw, y0 + ph), fill: none, stroke: 0.8pt + black)
    // 对数尖峰在 log 轴下表现为单点，这里用小竖线标记
    for s in series {
      for pk in s.at(2) { draw.line(P(X(pk.at(0)), Y(3.15)), P(X(pk.at(0)), Y(3.0)), stroke: 0.9pt + s.at(0)) }
    }
    draw.content(P(x0 + pw / 2, y0 + ph + 30), text(size: 9pt)[轮次], anchor: "center")
    draw.content(P(ox + 20, y0 + ph / 2), text(size: 9pt, rotate(-90deg)[重构损失]), anchor: "center")
    draw.content(P(x0, y0 - 12), text(size: 9pt, title), anchor: "start")
  }
  // 左：修改前，base loss ~0.15（低平）
  let base = ((0, 0.10), (5, 0.06), (60, 0.02), (70, 0.015))
  let vae = ((0, 0.55), (10, 0.72), (40, 0.78), (70, 0.80))
  let elbo = ((0, 0.45), (10, 0.58), (40, 0.62), (70, 0.64))
  panel(0, [（a）无重参数化], ((blue, base, ((4, 0), (8, 0)),), (red, vae, ((5, 0), (30, 0)),), (green, elbo, ((3, 0), (28, 0)),)))
  // 右：修改后
  let base2 = ((0, 0.12), (5, 0.05), (65, 0.12), (70, 0.10))
  let vae2 = ((0, 0.60), (8, 0.42), (30, 0.30), (65, 0.28), (66, 1.3), (67, 0.9), (70, 0.30))
  let elbo2 = ((0, 0.48), (8, 0.34), (30, 0.24), (65, 0.22), (66, 1.1), (67, 0.75), (70, 0.24))
  panel(500, [（b）有重参数化], ((blue, base2, ((15, 0),),), (red, vae2, ((48, 0), (66, 0)),), (green, elbo2, ((46, 0), (66, 0)),)))
})
