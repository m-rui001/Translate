// 图 10.5 小蠹虫成虫侧面照（3 幅纵向排列；矢量示意近似）
// 原图 903×1679 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 903
#let PH = 1679
#let W = 11cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "zh", region: "cn")

#let beetle(cx, cy, L, headCol, elytraCol, dark: rgb("#2A221E")) = {
  let h = L * 0.30
  for off in (-0.30, -0.05, 0.18) {
    let bx = cx + off * L
    draw.line(P(bx, cy + h * 0.35), P(bx - L * 0.02, cy + h * 0.85),
      P(bx + L * 0.08, cy + h * 1.15), stroke: 4.5pt + dark)
    draw.line(P(bx + L * 0.08, cy + h * 1.15), P(bx + L * 0.14, cy + h * 1.42),
      stroke: 3.2pt + rgb("#9A5A2E"))
  }
  let ex0 = cx - L * 0.12
  let ex1 = cx + L * 0.52
  let back = ((ex0, cy - h * 0.46), (ex1 - L * 0.10, cy - h * 0.45),
    (ex1, cy - h * 0.14), (ex1, cy + h * 0.22), (ex1 - L * 0.08, cy + h * 0.46),
    (ex0, cy + h * 0.45))
  draw.line(..back.map(p => P(p.at(0), p.at(1))), close: true,
    fill: elytraCol, stroke: 1.2pt + dark)
  for i in range(5) {
    let yy = cy - h * 0.24 + i * h * 0.13
    draw.line(P(ex0 + L * 0.05, yy), P(ex1 - L * 0.12, yy), stroke: 0.7pt + dark.lighten(25%))
  }
  let px0 = cx - L * 0.48
  let px1 = cx - L * 0.10
  let pron = ((px0, cy - h * 0.36), (px1, cy - h * 0.50), (px1, cy + h * 0.45),
    (px0 + L * 0.04, cy + h * 0.48), (px0 - L * 0.02, cy + h * 0.10), (px0 - L * 0.02, cy - h * 0.16))
  draw.line(..pron.map(p => P(p.at(0), p.at(1))), close: true,
    fill: headCol, stroke: 1.2pt + dark)
  let hx = px0 - L * 0.005
  draw.circle(P(hx, cy - h * 0.02), radius: L * 0.085 * u, fill: headCol.darken(18%), stroke: 1.2pt + dark)
  draw.circle(P(hx - L * 0.01, cy - h * 0.08), radius: L * 0.018 * u, fill: rgb("#151110"), stroke: none)
  draw.line(P(hx + L * 0.01, cy + h * 0.10), P(hx - L * 0.05, cy + h * 0.16), stroke: 2pt + dark)
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 顶部：黑头 + 紫红鞘翅
  beetle(430, 210, 760, rgb("#3B3230"), rgb("#5A2A2E"))
  draw.line(P(650, 545), P(830, 545), stroke: 4pt + rgb("#111111"))

  // 中部：全黑
  beetle(440, 830, 800, rgb("#2A2A2C"), rgb("#2E2E30"))
  draw.line(P(700, 1230), P(860, 1230), stroke: 4pt + rgb("#111111"))

  // 底部：全黑（略小）
  beetle(450, 1450, 760, rgb("#2A282A"), rgb("#2C2A2C"))
  draw.line(P(720, 1665), P(880, 1665), stroke: 4pt + rgb("#111111"))
})
