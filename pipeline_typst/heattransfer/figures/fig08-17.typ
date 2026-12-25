// 图 8.17 习题 8.5 的构型（方形截面通道的倾斜段示意）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 9.43cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 638
#let ph = 547
#let u = 11.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.6pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 方形截面通道：左上端为正方形开口（透视），向右下延伸
  // 端面四边形（透视菱形）
  let a = (105, 360)
  let b = (200, 430)
  let c = (280, 375)
  let d = (185, 305)
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), P(c.at(0), c.at(1)), P(d.at(0), d.at(1)), close: true, stroke: 4.2pt)
  // 端面内部手绘阴影（表示朝向）
  for k in range(0, 5) {
    draw.line(P(140 + k * 16, 350 + k * 4), P(240 + k * 14, 385 + k * 3), stroke: 1.6pt)
  }
  // 斜切过渡到长直通道（矩形截面）
  // 截面四角 → 长通道四角
  let b2 = (215, 300)
  let c2 = (250, 170)
  let d2 = (620, 105)
  let e2 = (650, 240)
  draw.line(P(b.at(0), b.at(1)), P(b2.at(0), b2.at(1)), P(d2.at(0), d2.at(1)), stroke: 4.2pt)
  draw.line(P(c.at(0), c.at(1)), P(e2.at(0), e2.at(1)), P(c2.at(0), c2.at(1)), stroke: 4.2pt)
  draw.line(P(d.at(0), d.at(1)), P(230, 300), P(255, 140), P(560, 80), stroke: 2.4pt)
  // 长通道上下边（透视）
  draw.line(P(230, 300), P(620, 105), stroke: 3.0pt)
  draw.line(P(250, 170), P(650, 240), stroke: 3.0pt)
  draw.line(P(250, 170), P(620, 105), stroke: 3.0pt)
  draw.line(P(230, 300), P(650, 240), stroke: 3.0pt)
  // 长通道右端面
  draw.line(P(620, 105), P(660, 150), P(650, 240), stroke: 3.0pt)
  // 截面阴影小点（粗糙表面示意）
  for k in range(0, 40) {
    let rx = calc.sin(k * 12.7) * 437.0
    let ry = calc.sin(k * 27.3 + 1.0) * 91.0
    let fx = rx - calc.floor(rx)
    let fy = ry - calc.floor(ry)
    let xx = 250 + fx * 370
    let yy = 172 + fy * 70 + (xx - 250) * (-0.22)
    draw.circle(P(xx, yy), radius: 1.8 * u, fill: rgb("#444"), stroke: none)
  }
  // 尺寸标注：20 cm（纵向与横向）
  // 纵向（沿管长，上方）
  draw.line(P(235, 290), P(290, 100), stroke: 1.8pt)
  draw.line(P(625, 100), P(680, 150), stroke: 1.8pt)
  arrow((285, 102), (330, 175), stroke: 2.2pt)
  arrow((580, 230), (630, 160), stroke: 2.2pt)
  draw.line(P(285, 102), P(580, 230), stroke: 0.1pt)
  // 20 cm 引线（弯曲）
  draw.line(P(300, 175), P(340, 70), P(360, 55), stroke: 2.4pt)
  L(400, 55, [20 cm], size: 16pt)
  // 横向（截面宽）
  draw.line(P(140, 415), P(360, 510), stroke: 2.2pt)
  arrow((360, 510), (455, 480), stroke: 2.2pt)
  draw.line(P(455, 480), P(560, 425), stroke: 2.0pt)
  L(545, 490, [20 cm], size: 16pt)
})
