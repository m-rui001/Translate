// 图 13.8 铁氧化物 δ56Fe 随年龄变化（Carajás 与 Hamersley）
#import "iso_lib.typ": *
#set page(width: 13cm, height: 13cm * 899 / 1063, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#let W = 1063
#let H = 899
#let u = 13cm / W
#let red = rgb("#e82020")
#let green = rgb("#2a9a4a")
#let purple = rgb("#9a4aa8")
#let cyan = rgb("#20b8b8")
#let blue = rgb("#2a5a9a")
#let gray = rgb("#c8c8c8")
#context canvas({
  bg(u, W, H)
  let x0 = 120; let y0 = 25; let w = 860; let h = 520
  frame(u, x0, y0, w, h, sw: 2pt)
  let fx(v) = x0 + v / 3.0 * w
  let fy(v) = y0 + h - (v + 2.0) / 4.0 * h
  for v in range(0, 31, step: 5) { ln(u, fx(v / 10), y0 + h, fx(v / 10), y0 + h - 10, w: 1.5pt); txt(u, fx(v / 10), y0 + h + 28, str(v / 10), size: 15pt) }
  for v in range(-20, 21, step: 5) { ln(u, x0, fy(v / 10), x0 + 10, fy(v / 10), w: 1.5pt); txt(u, x0 - 12, fy(v / 10), str(v / 10), size: 15pt, anchor: "east") }
  txt(u, 45, y0 + h/2, [$δ^(56)"Fe"$], size: 24pt, rot: -90deg)
  txt(u, x0 + w/2, y0 + h + 78, [年龄 (Ma)], size: 24pt)
  // 热液来源带
  rc(u, x0, fy(0.0), w, fy(-0.5) - fy(0.0), fill: gray, stroke: none)
  ln(u, x0, fy(0.0), x0 + w, fy(0.0), w: 1.5pt, dash: "dashed"); ln(u, x0, fy(-0.5), x0 + w, fy(-0.5), w: 1.5pt, dash: "dashed")
  txt(u, x0 + 20, fy(-0.12), [热液], size: 15pt); txt(u, x0 + 20, fy(-0.3), [来源], size: 15pt)
  // 数据点
  let sq(x, y, c) = rc(u, fx(x) - 8, fy(y) - 8, 16, 16, fill: c, stroke: black, sw: 0.8pt)
  let tri(x, y, c) = pg(u, ((fx(x), fy(y) - 10),(fx(x) + 9, fy(y) + 7),(fx(x) - 9, fy(y) + 7)), fill: c, stroke: black, sw: 0.8pt)
  let circ(x, y, c) = el(u, fx(x), fy(y), 8, 8, fill: c, stroke: black, sw: 0.8pt)
  let dmO(x, y) = pg(u, ((fx(x), fy(y) - 10),(fx(x) + 10, fy(y)),(fx(x), fy(y) + 10),(fx(x) - 10, fy(y))), fill: white, stroke: blue, sw: 2pt)
  let dmD(x, y) = pg(u, ((fx(x), fy(y) - 10),(fx(x) + 10, fy(y)),(fx(x), fy(y) + 10),(fx(x) - 10, fy(y))), fill: blue, stroke: blue)
  let cross(x, y, c) = { ln(u, fx(x) - 7, fy(y) - 7, fx(x) + 7, fy(y) + 7, w: 1.8pt, c: c); ln(u, fx(x) - 7, fy(y) + 7, fx(x) + 7, fy(y) - 7, w: 1.8pt, c: c) }
  let star(x, y, c) = { for a in (0deg, 45deg, 90deg, 135deg) { let dx = calc.cos(a) * 10; let dy = calc.sin(a) * 10; ln(u, fx(x) - dx, fy(y) - dy, fx(x) + dx, fy(y) + dy, w: 1.8pt, c: c) } }
  sq(2.75, 1.95, red)
  for (x, y) in ((1.70,1.28),(1.70,0.94),(1.70,0.64),(1.70,0.48),(1.70,0.70),(1.66,0.52)) { tri(x, y, green) }
  for (x, y) in ((1.68,0.60),(1.68,0.62)) { cross(x, y, purple) }
  star(1.70, 0.34, purple); star(2.55, 1.05, cyan)
  for (x, y) in ((2.52,1.05),(2.52,0.96),(2.52,0.78),(2.52,0.55),(2.52,0.40),(2.52,0.20),(2.52,-0.22),(2.52,-0.62),(2.52,-1.28)) { tri(x, y, purple) }
  for (x, y) in ((2.52,0.34),(2.52,0.06),(2.52,0.10)) { dmO(x, y) }
  for (x, y) in ((2.52,-0.06),(2.52,-0.10),(2.52,-0.85),(2.52,-0.95)) { dmO(x, y) }
  for (x, y) in ((2.02,0.34),(2.02,0.25),(2.02,0.04),(2.02,-0.10),(2.02,-0.28),(2.02,-0.50),(2.02,-0.62),(2.02,-0.78)) { dmD(x, y) }
  for (x, y) in ((2.0,1.52),(2.0,1.38),(2.0,1.20),(2.0,1.08),(2.75,1.0),(2.75,1.05),(2.75,1.15),(2.75,1.45),(2.75,1.55),(2.75,1.60)) { circ(x, y, blue) }
  sq(2.75, 0.64, red); star(2.73, 0.18, cyan)
  // 图例框
  rc(u, 30, 690, 1005, 195, stroke: black, sw: 2pt)
  txt(u, 450, 720, [图例], size: 25pt, weight: "bold")
  let it(x, y, draw, name) = { draw(x, y); txt(u, x + 30, y, name, size: 18pt, anchor: "west") }
  it(130, 760, (x, y) => rc(u, x - 8, y - 8, 16, 16, fill: red, stroke: black, sw: 0.8pt), [卡拉加斯 Jp])
  it(130, 800, (x, y) => pg(u, ((x, y - 10),(x + 9, y + 7),(x - 9, y + 7)), fill: green, stroke: black, sw: 0.8pt), [卡拉加斯 Mag])
  it(130, 840, (x, y) => { ln(u, x - 7, y - 7, x + 7, y + 7, w: 1.8pt, c: purple); ln(u, x - 7, y + 7, x + 7, y - 7, w: 1.8pt, c: purple) }, [卡拉加斯矿石])
  it(130, 878, (x, y) => { for a in (0deg, 45deg, 90deg, 135deg) { ln(u, x - calc.cos(a)*10, y - calc.sin(a)*10, x + calc.cos(a)*10, y + calc.sin(a)*10, w: 1.8pt, c: cyan) } }, [Hamersley BIF])
  it(600, 760, (x, y) => pg(u, ((x, y - 10),(x + 9, y + 7),(x - 9, y + 7)), fill: purple, stroke: black, sw: 0.8pt), [Hamersley 矿石])
  it(600, 800, (x, y) => el(u, x, y, 8, 8, fill: blue, stroke: black, sw: 0.8pt), [卡拉加斯 Jp (Fabre 等 2011)])
  it(600, 840, (x, y) => pg(u, ((x, y - 10),(x + 10, y),(x, y + 10),(x - 10, y)), fill: white, stroke: blue, sw: 2pt), [QF 条带状赤铁石英岩])
  it(600, 878, (x, y) => pg(u, ((x, y - 10),(x + 10, y),(x, y + 10),(x - 10, y)), fill: blue, stroke: blue), [QF 矿石])
})
