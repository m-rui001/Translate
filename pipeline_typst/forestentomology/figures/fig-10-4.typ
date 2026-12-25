// 图 10.4 小蠹虫成虫侧面照（7 幅：顶部 1 幅大图 + 下方 3 行 2 列；矢量示意近似）
// 原图 1198×1720 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1198
#let PH = 1720
#let W = 12.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "zh", region: "cn")

// 侧面小蠹虫（示意）
#let beetle(cx, cy, L, headCol, elytraCol, dark: rgb("#33261E")) = {
  let h = L * 0.30
  for off in (-0.30, -0.06, 0.18) {
    let bx = cx + off * L
    draw.line(P(bx, cy + h * 0.35), P(bx - L * 0.02, cy + h * 0.80),
      P(bx + L * 0.07, cy + h * 1.05), stroke: 4pt + dark)
    draw.line(P(bx + L * 0.07, cy + h * 1.05), P(bx + L * 0.12, cy + h * 1.32),
      stroke: 3pt + rgb("#8A5A32"))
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

#let scale-bar(x0, y, x1) = draw.line(P(x0, y), P(x1, y), stroke: 4pt + rgb("#111111"))

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 顶部大图（居中）
  beetle(600, 270, 880, rgb("#3B2E2A"), rgb("#4A2E28"))
  scale-bar(780, 640, 1000)

  // 第二行：2 幅红褐色
  beetle(300, 840, 470, rgb("#8A3A20"), rgb("#7A3E28"))
  beetle(880, 840, 470, rgb("#8A3A20"), rgb("#7A3E28"))
  scale-bar(240, 1060, 530)
  scale-bar(840, 1060, 1050)

  // 第三行：2 幅黑头 + 红褐鞘翅
  beetle(300, 1270, 470, rgb("#2E2C2C"), rgb("#5A2E26"))
  beetle(880, 1270, 470, rgb("#2A2828"), rgb("#5A2E26"))
  scale-bar(380, 1470, 560)
  scale-bar(920, 1470, 1110)

  // 第四行：2 幅黑头 + 红褐鞘翅
  beetle(300, 1540, 440, rgb("#2E2C2C"), rgb("#5A2E26"))
  beetle(880, 1540, 440, rgb("#242222"), rgb("#5A2E26"))
  scale-bar(400, 1705, 550)
  scale-bar(940, 1705, 1120)
})
