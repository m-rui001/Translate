// 图 2.3：四个面板中总流体压强分布（上：理想流体；下：黏滞解）
#set page(width: 15cm, height: (15 * 628 / 1205) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1205
#let H = 628
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let torus-panel(ox, oy, s1v, m2v, betav, peak, width) = {
    let w = 455
    let h = 210
    let X(v) = ox + v / 18.5 * w
    let Y(v) = oy + (8 - v) / 8 * h
    draw.rect(P(ox, oy), P(ox + w, oy + h), stroke: 0.7pt + ink)
    // 由边界曲线围成的彩色区域（底部为 y=0）
    let xs = (0.0, 2.0, 4.4, 4.8, 6.0, 8.0, 10.0, 12.0, 14.0, 16.0, 18.5)
    let ys = (0.0, 1.9, 2.0, 0.08, 0.4, 1.8, 3.1, 4.3, 4.95, 4.9, 3.0)
    let top = ()
    for i in range(0, xs.len()) { top.push((xs.at(i), ys.at(i))) }
    let fillpts = ()
    for p in top { fillpts.push(P(X(p.at(0)), Y(p.at(1)))) }
    fillpts.push(P(X(18.5), Y(0)))
    fillpts.push(P(X(0), Y(0)))
    // 红色背景填充
    draw.line(..fillpts, close: true, fill: rgb("#8c1d34"), stroke: 0.6pt + rgb("#5a1020"))
    // 蓝色低温核心：位于 x~9.3, y~0.9 的椭圆
    draw.circle(P(X(9.3), Y(0.9)), radius: 1.55 * (w / 18.5) * u, fill: rgb("#9ecae1"), stroke: none)
    draw.circle(P(X(9.3), Y(0.9)), radius: 1.15 * (w / 18.5) * u, fill: rgb("#4292c6"), stroke: none)
    draw.circle(P(X(9.3), Y(0.85)), radius: 0.68 * (w / 18.5) * u, fill: rgb("#08519c"), stroke: none)
    // 左侧小蓝色楔形区与黑色区域
    draw.line(P(X(0), Y(0)), P(X(0), Y(2.0)), P(X(1.2), Y(2.25)), P(X(2.2), Y(1.75)), P(X(2.9), Y(1.0)), P(X(4.35), Y(0.2)), P(X(4.35), Y(0)), close: true, fill: rgb("#1f4e8c"), stroke: 0.5pt + ink)
    draw.line(P(X(0), Y(0)), P(X(0), Y(2.0)), P(X(0.7), Y(2.3)), P(X(1.6), Y(2.15)), P(X(2.4), Y(1.5)), P(X(2.9), Y(0.8)), P(X(2.95), Y(0)), close: true, fill: rgb("#111111"), stroke: 0.5pt + ink)
    // 一条白色分界线
    draw.catmull(P(X(1.15), Y(2.15)), P(X(1.45), Y(1.35)), P(X(1.85), Y(0.65)), P(X(2.25), Y(0.25)), stroke: 1.4pt + white)
    // 轴标签与刻度
    draw.content(P(X(9.25), oy + h + 22), text(size: 8.5pt)[$r sin theta$])
    draw.content(P(ox - 42, oy + h / 2), text(size: 8.5pt, rotate(-90deg, reflow: true)[$r cos theta$]))
    for v in (0, 5, 10, 15) { draw.content(P(X(v), oy + h + 12), text(size: 7pt, str(v))) }
    for v in (0, 2, 4, 6, 8) { draw.content(P(ox - 8, Y(v)), anchor: "east", text(size: 7pt, str(v))) }
    // 左上角参数文字
    draw.content(P(ox + 8, oy + 10), anchor: "north-west", text(size: 8pt)[$s_1 = #s1v$])
    draw.content(P(ox + 8, oy + 26), anchor: "north-west", text(size: 8pt)[$m_2 = #m2v$])
    draw.content(P(ox + 8, oy + 42), anchor: "north-west", text(size: 8pt)[$beta_(m,c) = #betav$])
    // 右侧色标 0..1
    let cbx = ox + w + 10
    let n = 40
    for i in range(0, n) {
      let t = i / (n - 1)
      let col = if t < 0.15 { rgb("#3b4cc0") } else if t < 0.30 { rgb("#6fa8dc") } else if t < 0.45 { rgb("#c6dbef") } else if t < 0.60 { rgb("#f7e6b0") } else if t < 0.75 { rgb("#f4a582") } else if t < 0.90 { rgb("#d6604d") } else { rgb("#8c1d34") }
      draw.rect(P(cbx, oy + h - i * h / n), P(cbx + 10, oy + h - (i + 1) * h / n), fill: col, stroke: none)
    }
    draw.rect(P(cbx, oy), P(cbx + 10, oy + h), stroke: 0.5pt + ink)
    for (v, f) in ((0.0, 1.0), (0.2, 0.8), (0.4, 0.6), (0.6, 0.4), (0.8, 0.2), (1.0, 0.0)) {
      draw.content(P(cbx + 14, oy + f * h), anchor: "west", text(size: 6.2pt, str(v)))
      draw.line(P(cbx + 10, oy + f * h), P(cbx + 12, oy + f * h), stroke: 0.4pt + ink)
    }
  }
  torus-panel(68, 25, 0, 0, $10^3$, 5.0, 455)
  torus-panel(700, 25, 0, 0, $10^(-3)$, 5.0, 455)
  torus-panel(68, 330, 0.05, 0.01, $10^3$, 4.6, 455)
  torus-panel(700, 330, 0.05, 0.01, $10^(-3)$, 4.2, 455)
})
