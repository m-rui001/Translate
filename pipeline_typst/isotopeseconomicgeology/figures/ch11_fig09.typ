// 图 11.9 HYC 矿床黄铁矿、闪锌矿与方铅矿 δ34S 值的地层变化
#import "iso_lib.typ": *
#set page(width: 10cm, height: 10cm * 899 / 794, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#let W = 794
#let H = 899
#let u = 10cm / W
#context canvas({
  bg(u, W, H)
  let x0 = 80; let y0 = 30; let w = 690; let h = 760
  frame(u, x0, y0, w, h, sw: 1.5pt)
  let fx(v) = x0 + (v + 5) / 25 * w
  let fy(v) = y0 + h - v / 60 * h
  for v in (-5, 0, 5, 10, 15, 20) { ln(u, fx(v), y0 + h, fx(v), y0 + h - 10, w: 1.3pt); txt(u, fx(v), y0 + h + 30, str(v), size: 12pt) }
  for v in (0, 10, 20, 30, 40, 50, 60) { ln(u, x0, fy(v), x0 + 10, fy(v), w: 1.3pt); txt(u, x0 - 12, fy(v), str(v), size: 12pt, anchor: "east") }
  txt(u, x0 + w/2, y0 + h + 85, [$δ^(34)"S"$ (‰)], size: 18pt)
  txt(u, 30, y0 + h/2, [距下盘距离 (m)], size: 18pt, rot: -90deg)
  // 数据系列
  let series(pts, c, kind) = {
    for i in range(pts.len() - 1) { ln(u, fx(pts.at(i).at(0)), fy(pts.at(i).at(1)), fx(pts.at(i+1).at(0)), fy(pts.at(i+1).at(1)), c: c, w: 2pt) }
    for (x, y) in pts {
      if kind == "tri" { tri(u, fx(x), fy(y), 9, fill: c, stroke: black, sw: 0.8pt) }
      else if kind == "dia" { dm(u, fx(x), fy(y), 11, fill: c, stroke: black, sw: 0.8pt) }
      else { rc(u, fx(x) - 8, fy(y) - 8, 16, 16, fill: c, stroke: black, sw: 0.8pt) }
    }
  }
  let gal = ((-4, 1), (-1.2, 2), (0.2, 17), (-0.8, 25), (-2, 31), (1.5, 34), (1, 40), (2.5, 44), (4.2, 47), (3.5, 53))
  let sph = ((4, 2), (7, 2), (4, 3.5), (7.5, 4), (5, 5), (8.5, 6), (7, 10), (4, 16), (3.8, 17), (5.5, 20), (6.8, 32), (4, 34), (3.8, 40), (4.5, 43), (6.5, 44), (8, 46), (7, 53))
  let pyr = ((-4, 1), (-3, 1.5), (0, 4), (1, 4.5), (1.5, 10.5), (-1, 17), (6, 21), (5, 25), (6, 31), (2.5, 35), (7, 40), (8.5, 47), (11.5, 44), (10, 40), (13, 47), (14, 53))
  series(gal, rgb("#2aa0d8"), "tri")
  series(sph, rgb("#f0c040"), "dia")
  series(pyr, rgb("#303030"), "sq")
  txt(u, 230, 80, [方铅矿], size: 14pt); txt(u, 420, 80, [闪锌矿], size: 14pt); txt(u, 650, 80, [黄铁矿], size: 14pt)
})
