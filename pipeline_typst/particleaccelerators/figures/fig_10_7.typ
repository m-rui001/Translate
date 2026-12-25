// 图 10.8  不同能量下径向运动 1000 圈稳定性极限：R' (rad) vs R (m)（10、12、22、43、85 MeV）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 10.09cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#let W = 1064
#let H = 716
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let lcg(seed) = calc.rem(seed * 1103515245 + 12345, 2147483648)
#let rnd(seed) = lcg(seed) / 2147483648
// 叶形稳定性边界：左尖点 (rt,0)，上边界上升到 (rp, pk) 后陡降，下边界对称
#let leaf(X, Y, rt, rp, pk, n: 90) = {
  let pts = ()
  // 上边界：rt → rp（幂律上凸）；右边界：垂降至 −pk；下边界：回到 rt
  for k in range(0, n + 1) {
    let t = k / n
    let r = rt + (rp - rt) * t
    let v = pk * calc.pow(t, 0.72) * (1 + 0.02 * calc.sin(t * 20))
    pts.push(P(X(r), Y(v)))
  }
  for k in range(1, 16) {
    let t = k / 15
    let r = rp + 0.006 * calc.sin(t * calc.pi)
    let v = pk - 2 * pk * t
    pts.push(P(X(r), Y(v)))
  }
  for k in range(1, n + 1) {
    let t = 1 - k / n
    let r = rt + (rp - rt) * t
    let v = -pk * calc.pow(t, 0.72) * (1 + 0.02 * calc.sin(t * 20))
    pts.push(P(X(r), Y(v)))
  }
  draw.line(..pts, close: true, stroke: (paint: black, thickness: 0.6pt), fill: none)
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 102
  let x1 = 1032
  let y0 = 38
  let y1 = 662
  let yc = (y0 + y1) / 2
  let X(r) = x0 + (r - 4.2) / 1.0 * (x1 - x0)
  let Y(v) = yc - v / 0.17 * ((y1 - y0) / 2)
  draw.content(P(540, 8), anchor: "north", text(13pt)[R'  (rad) 随 R   (m) 变化])
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 1pt), fill: none)
  draw.line(P(x0, yc), P(x1, yc), stroke: (paint: black, thickness: 1pt))
  // 横轴 R：4.2..5.0（步长 0.2），上下两侧；次刻度 0.05
  for k in range(0, 19) {
    let r = 4.2 + k * 0.05
    if r <= 5.0 + 1e-6 {
      let len = if calc.rem(k, 4) == 0 { 10 } else { 5 }
      draw.line(P(X(r), y1), P(X(r), y1 - len), stroke: 0.7pt)
      draw.line(P(X(r), y0), P(X(r), y0 + len), stroke: 0.7pt)
      if calc.rem(k, 4) == 0 { draw.content(P(X(r), y1 + 26), anchor: "center", text(11pt)[#(if k == 0 { "4.2" } else { str(calc.round(r, digits: 1)) })]) }
    }
  }
  // 纵轴 R'：−0.15..0.15（步长 0.05），左右两侧
  for k in range(-3, 4) {
    let v = k * 0.05
    draw.line(P(x0, Y(v)), P(x0 + 10, Y(v)), stroke: 0.7pt)
    draw.line(P(x1, Y(v)), P(x1 - 10, Y(v)), stroke: 0.7pt)
    let lab = if k == 0 { "0.0" } else if k < 0 { "−" + str(calc.round(-v, digits: 2)) } else { str(calc.round(v, digits: 2)) }
    draw.content(P(x0 - 10, Y(v)), anchor: "east", text(11pt)[#lab])
  }
  // 稳定性边界（点线感：用小圆点描线）
  // 10 MeV：叶形边界 rt=4.24, rp=4.385, pk=0.143；内椭圆中心 (4.375,0)
  leaf(X, Y, 4.24, 4.388, 0.143)
  leaf(X, Y, 4.325, 4.50, 0.160)
  // 12 MeV 大环（与 10 MeV 部分重叠）——单独画更窄的叶
  leaf(X, Y, 4.285, 4.50, 0.105)
  leaf(X, Y, 4.52, 4.632, 0.105)
  leaf(X, Y, 4.72, 4.812, 0.079)
  leaf(X, Y, 4.93, 5.00, 0.073)
  // 10 MeV 内小椭圆（调谐）
  let ell(cx, cy, rx, ry, th: 0deg) = {
    let pts = ()
    for k in range(0, 61) {
      let t = k / 60 * 2 * calc.pi
      let x = rx * calc.cos(t)
      let y = ry * calc.sin(t)
      pts.push(P(X(cx + x * calc.cos(th) - y * calc.sin(th)), Y(cy + x * calc.sin(th) + y * calc.cos(th))))
    }
    draw.line(..pts, close: true, stroke: (paint: black, thickness: 1.2pt))
  }
  ell(4.375, 0.0, 0.012, 0.023)
  // 文字标签
  draw.content(P(X(4.30), Y(0.143)), anchor: "east", text(12pt)[10 MeV])
  draw.content(P(X(4.455), Y(0.138)), anchor: "west", text(12pt)[12 MeV])
  draw.content(P(X(4.62), Y(0.10)), anchor: "west", text(12pt)[22])
  draw.content(P(X(4.805), Y(0.066)), anchor: "west", text(12pt)[43])
  draw.content(P(X(4.985), Y(0.062)), anchor: "west", text(12pt)[85])
  draw.content(P(X(4.375), Y(-0.025)), anchor: "north", text(11pt)[(0.3036)])
  draw.content(P(X(4.36), Y(-0.112)), anchor: "center", text(12pt)[$ν_R$=0.3150])
  draw.content(P(X(4.36), Y(-0.145)), anchor: "center", text(12pt)[$(ν_r$=0.3080)])
  draw.content(P(X(4.565), Y(-0.085)), anchor: "center", text(12pt)[0.3214])
  draw.content(P(X(4.565), Y(-0.108)), anchor: "center", text(11pt)[(0.3128)])
  draw.content(P(X(4.775), Y(-0.082)), anchor: "center", text(12pt)[0.3209])
  draw.content(P(X(4.775), Y(-0.105)), anchor: "center", text(11pt)[(0.3153)])
  draw.content(P(X(4.955), Y(-0.05)), anchor: "center", text(12pt)[0.3218])
  draw.content(P(X(4.955), Y(-0.073)), anchor: "center", text(11pt)[(0.3180)])
})
