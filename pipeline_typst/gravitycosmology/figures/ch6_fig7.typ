// 图 6.7：l=2 phi 模标度实频对致密度 M/R（左）与广义致密度 eta（右）的普适关系
#set page(width: 15cm, height: (15 * 648 / 1173) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1173
#let H = 648
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let panels = ((40, 0.09, 0.11, $M slash R$, 0.0), (640, 0.09, 0.11, $eta (M_⊙ "m"^(-1)) times 10^(-3)$, 1.0))
  for (ox, ymin, ymax, xlab, iseta) in panels {
    let oy = 35
    let w = 480
    let h = 300
    let Xp = (v) => ox + (if iseta == 0.0 { (v - 0.10) / 0.24 } else { (v - 0.10) / 0.22 }) * w
    let Yp = (v) => oy + (ymax - v) / (ymax - ymin) * h
    axis-box(P, ox, oy, ox + w, oy + h, (0.1, 0.15, 0.2, 0.25, 0.3), (0.09, 0.095, 0.1, 0.105, 0.11), fs: 7pt)
    draw.content(P(ox + w / 2, oy + h + 34), text(size: 8pt, xlab))
    draw.content(P(ox - 46, oy + h / 2), text(size: 8pt, rotate(-90deg, reflow: true)[$hat(omega)_R slash omega_0$]))
    // 五条近似平行曲线（GR 黑，标量场质量对应紫/蓝/绿/橙）
    let curves = ((ink, "solid", 0.0), (purple, "solid", 0.0006), (blue, "solid", 0.0012), (green, "solid", 0.0018), (rgb("#e67e22"), "solid", 0.0024))
    for (col, dsh, off) in curves {
      let pts = ()
      for k in range(0, 8) {
        let x = if iseta == 0.0 { 0.11 + k * 0.03 } else { 0.11 + k * 0.027 }
        let y = if iseta == 0.0 { 0.091 + (x - 0.11) * 0.075 + off * 0.6 } else { 0.0915 + (x - 0.11) * 0.068 + off * 0.55 }
        pts.push((x, y))
      }
      plot-line(Xp, Yp, P, pts, col, smooth: false, w: 1.2pt)
    }
    // 残留小图
    let ry = oy + h + 60
    let rh = 110
    let RY = (v) => ry + (0 - v) / (-6) * rh
    let RX = (v) => ox + (if iseta == 0.0 { (v - 0.10) / 0.24 } else { (v - 0.10) / 0.22 }) * w
    draw.rect(P(ox, ry), P(ox + w, ry + rh), stroke: 0.7pt + ink)
    draw.content(P(ox - 30, ry + rh / 2), text(size: 6pt, rotate(-90deg, reflow: true)[$|1 - F slash F_"fit" |$]))
    for v in (-2, -3, -4, -5, -6) { draw.content(P(ox - 5, RY(v)), anchor: "east", text(size: 5.5pt)[$10^(#v)$]) }
    for k in range(0, 90) {
      let x = 0.10 + calc.rem(k * 0.6180339887, 0.22)
      let y = -2.3 - 2.8 * calc.abs(calc.sin(k * 1.618))
      draw.circle(P(RX(x), RY(y)), radius: 1.6 * u, fill: if calc.rem(k, 3) == 0 { ink } else if calc.rem(k, 3) == 1 { blue } else { rgb("#e67e22") })
    }
    // 左上角图例
    let leg = (("GR", ink), ($m_phi = 0.343 "neV"$, purple), ($m_phi = 0.108 "neV"$, blue), ($m_phi = 0.034 "neV"$, green), ($m_phi = 0.011 "neV"$, rgb("#e67e22")))
    if iseta == 0.0 {
      for (i, e) in leg.enumerate() {
        draw.content(P(ox + 8, oy + 8 + i * 15), anchor: "north-west", text(size: 7pt, fill: e.at(1), e.at(0)))
      }
    }
  }
})
