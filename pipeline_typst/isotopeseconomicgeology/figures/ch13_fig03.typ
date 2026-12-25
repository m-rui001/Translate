// 图 13.3 不同铁氧化物/硅酸铁相 δ56Fe 范围（热液来源与 Ore/Jaspilite 分组）
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 1050 / 1486, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#let W = 1486
#let H = 1050
#let u = 15cm / W
#context canvas({
  bg(u, W, H)
  let x0 = 200; let y0 = 25; let w = 900; let h = 830
  frame(u, x0, y0, w, h, sw: 1.5pt)
  let fx(v) = x0 + (v + 1.4) / 3.4 * w
  for v in (-1.0, -0.5, 0.0, 0.5, 1.0, 1.5, 2.0) {
    ln(u, fx(v), y0 + h, fx(v), y0 + h - 10, w: 1.3pt)
    txt(u, fx(v), y0 + h + 26, str(v), size: 9pt)
  }
  txt(u, x0 + w / 2, y0 + h + 62, [$δ^(56)"Fe"$ (‰)], size: 10.5pt)
  // 热液来源灰带
  rc(u, fx(-0.5), y0 + 18, fx(0.0) - fx(-0.5), h - 36, fill: rgb("#d8d8d8"), stroke: rgb("#a0a0a0"), sw: 1pt, dash: "dashed")
  txt(u, fx(-0.25), y0 + 38, [热液来源], size: 8.5pt)
  // 虚线分隔 Jaspilite / Ore
  ln(u, x0, 205, x0 + w, 205, w: 1.5pt, dash: "dashed")
  txt(u, 45, 115, [碧玉铁质岩], size: 9pt, rot: -90deg)
  txt(u, 45, 520, [矿石], size: 9pt, rot: -90deg)
  ar(u, 145, 45, 145, 195, w: 1.5pt); ar(u, 145, 195, 145, 45, w: 1.5pt)
  ar(u, 145, 215, 145, 830, w: 1.5pt); ar(u, 145, 830, 145, 215, w: 1.5pt)
  // 数据点
  let sq(x, y) = rc(u, fx(x) - 9, y - 9, 18, 18, fill: black)
  let triD(x, y) = pg(u, ((fx(x), y - 12),(fx(x) + 11, y + 9),(fx(x) - 11, y + 9)), fill: black, stroke: black)
  let triO(x, y) = pg(u, ((fx(x), y - 12),(fx(x) + 11, y + 9),(fx(x) - 11, y + 9)), fill: white, stroke: rgb("#c04040"), sw: 1.3pt)
  let dmD(x, y) = pg(u, ((fx(x), y - 12),(fx(x) + 12, y),(fx(x), y + 12),(fx(x) - 12, y)), fill: black, stroke: black)
  let mpl(x, y) = rc(u, fx(x) - 11, y - 11, 22, 22, fill: rgb("#e8e030"), stroke: rgb("#3a6ab0"), sw: 2pt)
  let circ(x, y) = el(u, fx(x), y, 9, 9, fill: black)
  sq(0.50, 115); sq(1.80, 115)
  ln(u, fx(0.65), 150, fx(1.78), 150, w: 1.5pt); ln(u, fx(0.65), 138, fx(0.65), 162, w: 1.5pt); ln(u, fx(1.78), 138, fx(1.78), 162, w: 1.5pt)
  txt(u, fx(1.21), 122, [碧玉铁质岩\*], size: 8.5pt)
  triD(0.43, 270); triD(0.69, 270); triD(0.82, 270); triD(0.93, 270); triD(1.01, 270); triD(1.06, 270)
  triO(0.57, 350); triO(0.64, 350); triO(0.71, 350); triO(0.72, 350); triO(1.14, 350)
  dmD(0.46, 430); dmD(0.66, 430); dmD(0.97, 430)
  mpl(0.46, 510); mpl(0.58, 510); mpl(0.68, 510); mpl(1.10, 510)
  circ(-0.35, 600)
  // 图例
  let lx = 1175; let ly = 250
  let it(y, draw, name) = { draw(lx, y); txt(u, lx + 30, y, name, size: 9pt, anchor: "west") }
  it(ly, (x, y) => rc(u, x - 9, y - 9, 18, 18, fill: black), [碧玉铁质岩])
  it(ly + 52, (x, y) => pg(u, ((x, y - 12),(x + 11, y + 9),(x - 11, y + 9)), fill: black, stroke: black), [磁铁矿])
  it(ly + 104, (x, y) => pg(u, ((x, y - 12),(x + 11, y + 9),(x - 11, y + 9)), fill: white, stroke: rgb("#c04040"), sw: 1.3pt), [假象赤铁矿])
  it(ly + 156, (x, y) => pg(u, ((x, y - 12),(x + 12, y),(x, y + 12),(x - 12, y)), fill: black, stroke: black), [他形赤铁矿])
  it(ly + 208, (x, y) => rc(u, x - 11, y - 11, 22, 22, fill: rgb("#e8e030"), stroke: rgb("#3a6ab0"), sw: 2pt), [微片状赤铁矿])
  it(ly + 260, (x, y) => el(u, x, y, 9, 9, fill: black), [板状赤铁矿])
  txt(u, 1085, 600, [\* 时间区间据], size: 8.5pt, anchor: "west")
  txt(u, 1085, 632, [Fabre 等 (2011)。], size: 8.5pt, anchor: "west")
})
