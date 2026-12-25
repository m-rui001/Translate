// 图 10.7 小蠹虫成虫侧面照与受害林木（4 幅：3 幅虫体 + 1 幅林地照片；矢量示意近似）
// 原图 1376×879 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1376
#let PH = 879
#let W = 14cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "zh", region: "cn")

#let beetle(cx, cy, L, headCol, elytraCol, dark: rgb("#3A2A1E")) = {
  let h = L * 0.30
  for off in (-0.30, -0.05, 0.18) {
    let bx = cx + off * L
    draw.line(P(bx, cy + h * 0.35), P(bx - L * 0.03, cy + h * 0.80),
      P(bx + L * 0.07, cy + h * 1.05), stroke: 4.5pt + rgb("#8A5A30"))
    draw.line(P(bx + L * 0.07, cy + h * 1.05), P(bx + L * 0.12, cy + h * 1.32),
      stroke: 3.2pt + rgb("#B88040"))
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
    draw.line(P(ex0 + L * 0.05, yy), P(ex1 - L * 0.12, yy), stroke: 0.7pt + dark.lighten(20%))
  }
  let px0 = cx - L * 0.48
  let px1 = cx - L * 0.10
  let pron = ((px0, cy - h * 0.36), (px1, cy - h * 0.50), (px1, cy + h * 0.45),
    (px0 + L * 0.04, cy + h * 0.48), (px0 - L * 0.02, cy + h * 0.10), (px0 - L * 0.02, cy - h * 0.16))
  draw.line(..pron.map(p => P(p.at(0), p.at(1))), close: true,
    fill: headCol, stroke: 1.2pt + dark)
  let hx = px0 - L * 0.005
  draw.circle(P(hx, cy - h * 0.02), radius: L * 0.085 * u, fill: headCol.darken(15%), stroke: 1.2pt + dark)
  draw.circle(P(hx - L * 0.01, cy - h * 0.08), radius: L * 0.018 * u, fill: rgb("#151110"), stroke: none)
  draw.line(P(hx + L * 0.01, cy + h * 0.10), P(hx - L * 0.05, cy + h * 0.16), stroke: 2pt + dark)
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 左上：棕色小蠹虫 ----
  beetle(330, 190, 560, rgb("#9A5E30"), rgb("#A86430"))
  draw.line(P(400, 430), P(670, 430), stroke: 4pt + rgb("#111111"))

  // ---- 右上：林地照片（示意）----
  draw.rect(P(748, 24), P(1350, 520), fill: rgb("#DCE1DA"), stroke: none)
  // 远处天空/山丘
  draw.line(P(748, 300), P(830, 250), P(930, 280), P(1050, 240), P(1160, 270), P(1250, 230), P(1350, 260),
    P(1350, 340), P(748, 340), close: true, fill: rgb("#C9D2C4"), stroke: none)
  // 地面（灰绿）
  draw.rect(P(748, 340), P(1350, 520), fill: rgb("#7A7E66"), stroke: none)
  draw.rect(P(748, 430), P(1350, 520), fill: rgb("#9AA07E"), stroke: none)
  // 裸树（细树干 + 少量枝）
  for (x, h) in ((800, 260), (860, 300), (930, 230), (990, 320), (1050, 250),
    (1120, 330), (1190, 250), (1250, 300), (1310, 220)) {
    let base = 470
    draw.line(P(x, base), P(x + 6, base - h), stroke: 3pt + rgb("#4A4438"))
    for k in range(3) {
      let yy = base - h * (0.45 + 0.18 * k)
      draw.line(P(x + 5, yy), P(x - 30 + k * 12, yy - 32), stroke: 1.4pt + rgb("#4A4438"))
      draw.line(P(x + 5, yy), P(x + 42 - k * 10, yy - 28), stroke: 1.4pt + rgb("#4A4438"))
    }
  }
  // 中部绿色灌丛
  for (x, y, r) in ((780, 390, 32), (820, 380, 28), (1090, 385, 34), (1160, 380, 26)) {
    draw.circle(P(x, y), radius: r * u, fill: rgb("#3E5A32"), stroke: none)
  }
  // 右侧建筑（灰白）
  draw.rect(P(1150, 285), P(1280, 340), fill: rgb("#C8C4BC"), stroke: 0.8pt + rgb("#888888"))
  draw.line(P(1130, 285), P(1210, 255), P(1300, 285), stroke: 2pt + rgb("#888888"))

  // ---- 左下：浅棕色小蠹虫 ----
  beetle(320, 690, 520, rgb("#B58A4A"), rgb("#B08040"))
  draw.line(P(410, 850), P(680, 850), stroke: 4pt + rgb("#111111"))

  // ---- 右下：深棕色小蠹虫 ----
  beetle(1010, 690, 530, rgb("#8A4A2A"), rgb("#8A4526"))
  draw.line(P(1160, 845), P(1330, 845), stroke: 4pt + rgb("#111111"))
})
