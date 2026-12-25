// 图：施石膏后 Ca²⁺ 替换可交换 Na⁺ 的示意
// 原图：figures/p282_1.jpg（823×636 px）
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 13
#let PW = 823
#let PH = 636
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 11pt, lang: "en")
#let blue = rgb(15, 110, 150)
#let light = rgb(196, 148, 98)
#let dark = rgb(120, 74, 38)
// 土壤颗粒（带下方阴影与白色短划线）
#let particle(cx, cy, rx, ry) = {
  let pts = ((cx - rx, cy - ry * 0.2), (cx - rx * 0.55, cy - ry * 0.9), (cx + rx * 0.55, cy - ry * 0.85), (cx + rx * 0.95, cy - ry * 0.1), (cx + rx * 0.55, cy + ry * 0.55), (cx - rx * 0.5, cy + ry * 0.6), (cx - rx * 0.95, cy + ry * 0.35))
  let bot = ((cx - rx * 0.98, cy + ry * 0.1), (cx - rx * 0.5, cy + ry * 0.95), (cx + rx * 0.55, cy + ry * 0.95), (cx + rx, cy + ry * 0.1), (cx + rx * 0.55, cy + ry * 0.55), (cx - rx * 0.5, cy + ry * 0.6))
  draw.line(..bot.map(p => P(p.at(0), p.at(1))), close: true, fill: dark, stroke: none)
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: light, stroke: 0.8pt + rgb(150, 105, 60))
  // 白色短划线（两排）
  for row in (0, 1) {
    for j in range(0, 5) {
      let x = cx - rx * 0.55 + j * rx * 0.28 + (if row == 0 { 0 } else { rx * 0.12 })
      let y = cy - ry * 0.25 + row * ry * 0.22
      draw.line(P(x, y), P(x + rx * 0.12, y), stroke: 1.6pt + white)
    }
  }
}
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  // 左上：石膏提供的 Ca²⁺ 与 SO₄²⁻
  draw.content(P(160, 100), text(size: 14pt)[钙#super[2+]], anchor: "center")
  draw.content(P(305, 100), text(size: 14pt)[SO#sub[4]#super[2-]], anchor: "center")
  // 弯曲箭头（石膏 → 下方土壤颗粒）
  draw.line(P(196, 142), P(218, 205), P(222, 270), P(210, 318), stroke: 2pt + blue)
  draw.line(P(210, 318), P(198, 300), stroke: 2pt + blue)
  draw.line(P(210, 318), P(224, 302), stroke: 2pt + blue)

  // 下方左侧：钠质土颗粒 + 8 个 Na⁺
  particle(225, 438, 165, 70)
  for (x, y) in ((86, 400), (212, 382), (317, 394), (8, 468), (388, 486), (115, 540), (202, 572), (319, 560)) {
    draw.content(P(x, y), text(size: 14pt)[钠#super[+]], anchor: "center")
  }

  // 斜向上箭头：交换后的颗粒
  draw.line(P(366, 342), P(481, 222), stroke: 2pt + blue)
  draw.line(P(481, 222), P(460, 229), stroke: 2pt + blue)
  draw.line(P(481, 222), P(464, 241), stroke: 2pt + blue)

  // 右上：钙质土颗粒 + 4 个 Ca²⁺
  particle(598, 128, 165, 68)
  for (x, y) in ((448, 58), (586, 32), (736, 48), (788, 140)) {
    draw.content(P(x, y), text(size: 14pt)[钙#super[2+]], anchor: "center")
  }

  // 右侧向下箭头（Na⁺ 淋洗进入溶液）
  draw.line(P(687, 280), P(687, 628), stroke: 2pt + blue)
  draw.line(P(687, 635), P(676, 616), stroke: 2pt + blue)
  draw.line(P(687, 635), P(698, 616), stroke: 2pt + blue)
  for y in (387, 457, 510, 572) {
    draw.content(P(625, y), text(size: 14pt)[钠#super[+]], anchor: "center")
    draw.content(P(736, y), text(size: 14pt)[钠#super[+]], anchor: "center")
  }
})
