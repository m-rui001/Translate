// 图 12.6 德兰士瓦超群块状、层状、角砾岩型铁矿石全岩氧同位素数据
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 800 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 800
#let u = 15cm / W
#context canvas({
  bg(u, W, H)
  let x0 = 25; let w = 1450
  let fx(v) = x0 + (v + 8) / 14 * w
  ln(u, fx(-8), 650, fx(6), 650, w: 2pt); ln(u, fx(-8), 640, fx(-8), 660, w: 2pt); ln(u, fx(6), 640, fx(6), 660, w: 2pt)
  for v in range(-8, 7, step: 2) { ln(u, fx(v), 650, fx(v), 638, w: 2pt); txt(u, fx(v), 690, str(v), size: 22pt) }
  txt(u, fx(-1), 750, [$δ^(18)"O"_("bulk")$ 铁矿石 (‰)], size: 26pt)
  let dot(x, y, c) = el(u, fx(x), y, 13, 13, fill: c, stroke: black, sw: 2pt)
  // Sishen
  for x in (-2.9,-2.7,-2.55,-2.4,-2.25,-2.1,-1.95,-1.8,-1.65,-1.55,-1.45,-1.3,-1.15,-1.0,-0.85,-0.6,-0.45,-0.3,-0.2,-0.05,0.1,0.2,0.35,0.6,1.3,2.1,2.3,2.6,2.8,3.0) { dot(x, 55, rgb("#3a6ab0")) }
  txt(u, 1050, 105, [Sishen (n = 27)], size: 22pt)
  // Beeshoek
  for x in (-2.75,-2.6,-2.4,-1.45,-1.1,-0.15) { dot(x, 200, rgb("#e84040")) }
  txt(u, 580, 250, [Beeshoek (n = 6)], size: 22pt)
  // Kolomela
  for x in (-2.9,-2.6,-2.2,-2.05,-1.9,-1.45,-1.3,-1.15,-1.0,-0.75,-0.6,-0.45,-0.15,-0.05,1.75,2.15,2.9) { dot(x, 340, rgb("#1f7a40")) }
  txt(u, 930, 390, [Kolomela (n = 17)], size: 22pt)
  // Thabazimbi
  for x in (-4.0,-3.4,-2.4,-1.65,-1.4,-1.25,-0.8,-0.45,1.45,1.8,3.4) { dot(x, 490, rgb("#8a8ad0")) }
  txt(u, 250, 540, [Thabazimbi (n = 13)], size: 22pt)
})
