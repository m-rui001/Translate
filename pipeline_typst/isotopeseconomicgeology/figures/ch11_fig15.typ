// 图 11.15 Macmillan Pass Tom/Jason 铁白云石 δ18O-δ13C 值
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 835 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 835
#let u = 15cm / W
#context canvas({
  bg(u, W, H)
  let x0 = 110; let y0 = 20; let w = 1365; let h = 690
  frame(u, x0, y0, w, h, sw: 1.5pt)
  let fx(v) = x0 + (v - 14) / 14 * w
  let fy(v) = y0 + h - (v + 6) / 10 * h
  for v in (14, 16, 18, 20, 22, 24, 26, 28) { ln(u, fx(v), y0 + h, fx(v), y0 + h - 10, w: 1.2pt); txt(u, fx(v), y0 + h + 28, str(v), size: 13pt) }
  for v in (-6, -4, -2, 0, 2, 4) { ln(u, x0, fy(v), x0 + 10, fy(v), w: 1.2pt); txt(u, x0 - 10, fy(v), str(v), size: 13pt, anchor: "east") }
  txt(u, x0 + w/2, y0 + h + 80, [$δ^(18)"O"_("SMOW")$ (‰)], size: 17pt)
  txt(u, 35, y0 + h/2, [$δ^(13)"C"_("PDB")$ (‰)], size: 17pt, rot: -90deg)
  // 未矿化上泥盆统碳酸盐岩区
  rc(u, fx(21.6), fy(3.8), fx(27.4) - fx(21.6), fy(1.0) - fy(3.8), fill: rgb("#c8e0c8"), stroke: black, sw: 1pt)
  txt(u, (fx(21.6) + fx(27.4))/2, fy(2.7), [未矿化上泥盆统范围], size: 13pt)
  txt(u, (fx(21.6) + fx(27.4))/2, fy(2.1), [碳酸盐岩], size: 13pt)
  // Jason 铁白云石(蓝三角)
  let jr = ((16.0,-4.5),(16.3,-4.3),(16.4,-4.8),(16.9,-3.7),(17.0,-3.5),(17.1,-3.3),(17.5,-2.5),(17.7,-2.1),(18.0,-2.5),(18.2,-2.6))
  for (x, y) in jr { tri(u, fx(x), fy(y), 9, fill: rgb("#2aa0d8"), stroke: black, sw: 0.7pt) }
  ln(u, fx(16), fy(-4.6), fx(18.3), fy(-2.0), c: rgb("#2aa0d8"), w: 2pt)
  txt(u, 210, 330, [Jason 铁白云石最佳拟合线 (R² = 0.80)], size: 12pt, c: rgb("#2aa0d8"))
  ar(u, 380, 380, 400, 480, c: rgb("#2aa0d8"), w: 1.5pt)
  // Tom 铁白云石(橙方块)
  let tm = ((17.9,-4.0),(19.0,-3.2),(19.0,-3.0),(19.2,-3.5),(19.5,-3.2),(19.8,-2.2),(19.8,-3.5),(19.9,-4.9),(20.1,-3.2),(20.2,-2.2))
  for (x, y) in tm { rc(u, fx(x) - 7, fy(y) - 7, 14, 14, fill: rgb("#e87a20"), stroke: black, sw: 0.6pt) }
  ln(u, fx(18.0), fy(-3.8), fx(20.2), fy(-2.8), c: rgb("#e87a20"), w: 2pt)
  txt(u, 900, 490, [Tom 铁白云石最佳拟合线 (R² = 0.11)], size: 12pt, c: rgb("#e87a20"))
  ar(u, 880, 490, 810, 450, c: rgb("#e87a20"), w: 1.5pt)
})
