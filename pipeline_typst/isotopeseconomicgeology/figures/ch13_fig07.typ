// 图 13.7 超表生、铁板岩型、蚀变 BIF 与 Dales Gorge BIF 的 δ56Fe
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 786 / 1229, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#let W = 1229
#let H = 786
#let u = 15cm / W
#context canvas({
  bg(u, W, H)
  let x0 = 330; let y0 = 25; let w = 820; let h = 540
  frame(u, x0, y0, w, h, sw: 2pt)
  let fx(v) = x0 + (v + 2.4) / 4.0 * w
  for v in range(-24, 17, step: 4) { txt(u, fx(v / 10), y0 + h + 34, str(v / 10), size: 14pt) }
  for v in range(-24, 17, step: 4) { ln(u, fx(v / 10), y0 + h, fx(v / 10), y0 + h - 8, w: 1.2pt) }
  ln(u, x0, y0 + h, x0 + w, y0 + h, w: 2pt)
  txt(u, x0 + w/2, y0 + h + 75, [$δ^(56)"Fe"$], size: 20pt)
  // 热液来源灰带
  rc(u, fx(-0.5), y0, fx(0.0) - fx(-0.5), h, fill: rgb("#c8c8c8"), stroke: none)
  txt(u, fx(-0.25), y0 + 20, [热液], size: 13pt); txt(u, fx(-0.25), y0 + 40, [热液], size: 13pt); txt(u, fx(-0.25), y0 + 60, [来源], size: 13pt)
  txt(u, fx(0), y0 + 30, [海], size: 12pt, rot: -90deg); txt(u, fx(0), y0 + 60, [水], size: 12pt, rot: -90deg)
  // 行分隔
  for yy in (175, 290, 385) { ln(u, x0, y0 + yy, x0 + w, y0 + yy, w: 1.2pt) }
  // 左侧分组标签
  let grp(y, s) = txt(u, 35, y0 + y, s, size: 15pt, rot: -90deg, weight: "bold")
  grp(100, [表生矿石与 BIF]); grp(240, [假象赤铁矿-mplH 矿石]); grp(340, [蚀变 BIF]); grp(470, [Dales Gorge BIF])
  // 行名称
  let row(y, s) = txt(u, 310, y0 + y, s, size: 14pt, anchor: "east")
  row(30, [Packsaddle]); row(62, [Marillana]); row(105, [Tom Price 山（氧化 BIF）])
  row(165, [Channar]); row(210, [Tom Price 山]); row(255, [Paraburdoo]); row(285, [Whaleback 山]); row(310, [Hashimoto])
  row(345, [Tom Price 山（中度蚀变）]); row(370, [东脊（远端蚀变）])
  row(420, [Yampire 峡谷\*]); row(455, [Wittenoom 峡谷\*]); row(500, [Paraburdoo 地区\*\*])
  // 符号
  let circO(x, y) = el(u, fx(x), y, 11, 11, fill: white, stroke: black, sw: 2pt)
  let triO(x, y) = pg(u, ((fx(x), y - 12),(fx(x) + 11, y + 9),(fx(x) - 11, y + 9)), fill: white, stroke: black, sw: 2pt)
  let sqO(x, y, s: 18) = rc(u, fx(x) - s/2, y - s/2, s, s, fill: white, stroke: black, sw: 2pt)
  let dmO(x, y) = pg(u, ((fx(x), y - 13),(fx(x) + 13, y),(fx(x), y + 13),(fx(x) - 13, y)), fill: white, stroke: black, sw: 2pt)
  circO(0.87, y0 + 30); circO(0.96, y0 + 50); circO(0.94, y0 + 105); circO(0.99, y0 + 105); circO(1.05, y0 + 105)
  txt(u, 940, y0 + 52, [MR1167-34.3], size: 12pt, anchor: "west"); txt(u, 1040, y0 + 112, [PA002], size: 12pt, anchor: "west")
  triO(0.34, y0 + 175); triO(0.96, y0 + 205); triO(0.58, y0 + 215); triO(0.76, y0 + 220); triO(0.62, y0 + 240); triO(0.93, y0 + 245); triO(0.62, y0 + 265); triO(0.63, y0 + 280); triO(0.69, y0 + 300)
  txt(u, 420, y0 + 190, [CP001], size: 12pt); txt(u, 440, y0 + 225, [4eMP-1], size: 12pt); txt(u, 830, y0 + 205, [STR001], size: 12pt)
  txt(u, 870, y0 + 230, [PAR-11W1], size: 12pt); txt(u, 790, y0 + 255, [D302-17.6], size: 12pt)
  txt(u, 620, y0 + 275, [D302-13.25], size: 12pt); txt(u, 760, y0 + 300, [HH555-121.8], size: 12pt)
  triO(0.10, y0 + 360); txt(u, 410, y0 + 370, [NTD-09000], size: 12pt)
  sqO(-0.22, y0 + 370); txt(u, 400, y0 + 390, [EC661-242.2], size: 12pt)
  // 箱线图
  let box(y, q1, med, q3, lo, hi, fill) = {
    ln(u, fx(lo), y, fx(q1), y, w: 1.5pt); ln(u, fx(q3), y, fx(hi), y, w: 1.5pt)
    rc(u, fx(q1), y - 12, fx(q3) - fx(q1), 24, fill: fill, stroke: black, sw: 1.5pt)
    ln(u, fx(med), y - 12, fx(med), y + 12, w: 2pt)
  }
  box(y0 + 425, 0.22, 0.5, 0.86, -0.05, 1.1, rgb("#404040"))
  box(y0 + 448, 0.24, 0.58, 0.89, -0.1, 1.07, rgb("#404040"))
  box(y0 + 440, 0.6, 0.7, 0.88, 0.45, 0.95, rgb("#909090"))
  box(y0 + 490, -0.14, 0.08, 0.2, -1.14, 0.8, rgb("#404040"))
  box(y0 + 510, 0.2, 0.55, 0.9, -0.05, 1.0, rgb("#909090"))
  // 图例
  let ly = y0 + h + 110
  txt(u, 90, ly, [BIF（箱线，文献）], size: 14pt, weight: "bold")
  let bx(x, y, fill) = { rc(u, x, y - 8, 35, 16, fill: fill, stroke: black, sw: 1.2pt); ln(u, x - 12, y, x, y, w: 1.2pt); ln(u, x + 35, y, x + 50, y, w: 1.2pt); ln(u, x + 17, y - 8, x + 17, y + 8, w: 1.5pt) }
  bx(100, ly + 30, rgb("#909090")); txt(u, 100, ly + 55, [赤铁矿], size: 14pt)
  bx(220, ly + 30, rgb("#404040")); txt(u, 220, ly + 55, [磁铁矿], size: 14pt)
  txt(u, 520, ly, [蚀变 BIF 和矿石（带误差棒数据）], size: 14pt, weight: "bold")
  sqO(0, 0); rc(u, 530, ly + 20, 24, 24, stroke: black, sw: 2pt); txt(u, 580, ly + 32, [磁铁矿], size: 14pt)
  dmO(0, 0); pg(u, ((640, ly + 18),(655, ly + 32),(640, ly + 46),(625, ly + 32)), fill: white, stroke: black, sw: 2pt); txt(u, 675, ly + 32, [菱铁矿], size: 14pt)
  pg(u, ((775, ly + 18),(790, ly + 44),(760, ly + 44)), fill: white, stroke: black, sw: 2pt); txt(u, 810, ly + 32, [mplH(+假象赤铁矿)], size: 14pt)
  el(u, 955, ly + 32, 11, 11, fill: white, stroke: black, sw: 2pt); txt(u, 990, ly + 32, [假象赤铁矿（表生？）], size: 14pt)
  txt(u, 440, 760, [\* Dales Gorge 数据来自 Heimann 等 (2010)], size: 11pt)
})
