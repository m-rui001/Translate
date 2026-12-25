// 批次效应聚类热图：样本列聚类、基因行聚类及注释色条。原图 1536×960。
#set page(width: 15cm, height: 9.375cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 15.0 / 1536
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)
#let cr(x) = int(calc.round(x))
// RdYlBu 发散色阶：-3 蓝，0 浅黄，3 红
#let rdbu(v) = {
  let t = calc.max(-3.0, calc.min(3.0, v)) / 3   // -1..1
  if t >= 0 { rgb(cr(255 - 10 * t), cr(245 - 170 * t), cr(170 - 90 * t)) }
  else { let s = -t; rgb(cr(215 - 170 * s), cr(235 - 80 * s), cr(245 - 65 * s)) }
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1536, 960), fill: white, stroke: none)
  // 色标（顶部右侧）
  for k in range(12) {
    draw.rect(P(1130 + k * 14, 52), P(1144 + k * 14, 300), fill: rdbu(3 - k * 6 / 11), stroke: none)
  }
  draw.rect(P(1130, 52), P(1298, 300), stroke: 0.6pt + rgb("#aaaaaa"))
  for v in (3, 2, 1, 0, -1, -2, -3) {
    let yy = 52 + (3 - v) / 6 * 248
    draw.content(P(1306, yy), text(size: 8pt)[#v], anchor: "west")
  }
  // 列树状图（简化：两组分支）
  let cols = 12
  let hx0 = 330
  let hx1 = 1010
  let cw = (hx1 - hx0) / cols
  let top = 180
  // 顶部树状线：两个主分支
  draw.line(P(hx0 + 0.5 * cw, 92), P(hx0 + 0.5 * cw, 120), P(hx0 + 2.5 * cw, 120), P(hx0 + 2.5 * cw, 152), stroke: 0.9pt + black)
  draw.line(P(hx0 + 2.5 * cw, 120), P(hx0 + 5 * cw, 120), P(hx0 + 5 * cw, 152), stroke: 0.9pt + black)
  for c in range(6) {
    draw.line(P(hx0 + (c + 0.5) * cw, 152), P(hx0 + (c + 0.5) * cw, top), stroke: 0.9pt + black)
  }
  draw.line(P(hx0 + 6.5 * cw, 92), P(hx0 + 6.5 * cw, 120), P(hx0 + 9 * cw, 120), stroke: 0.9pt + black)
  draw.line(P(hx0 + 9 * cw, 120), P(hx0 + 9 * cw, 152), stroke: 0.9pt + black)
  draw.line(P(hx0 + 10.5 * cw, 92), P(hx0 + 10.5 * cw, 120), P(hx0 + 9 * cw, 120), stroke: 0.9pt + black)
  for c in range(6, 12) {
    draw.line(P(hx0 + (c + 0.5) * cw, 152), P(hx0 + (c + 0.5) * cw, top), stroke: 0.9pt + black)
  }
  // 三行注释色条：LibrarySelection / group / diagnosis
  let ann = (
    ("文库选择", ("#f28e2b", "#f28e2b", "#f28e2b", "#f28e2b", "#4e79a7", "#4e79a7", "#4e79a7", "#4e79a7", "#e15759", "#e15759", "#e15759", "#e15759")),
    ("分组", ("#7fc97f", "#7fc97f", "#7fc97f", "#7fc97f", "#beaed4", "#beaed4", "#beaed4", "#beaed4", "#fdc086", "#fdc086", "#fdc086", "#fdc086")),
    ("诊断", ("#8dd3c7", "#8dd3c7", "#8dd3c7", "#8dd3c7", "#ffffb3", "#ffffb3", "#ffffb3", "#ffffb3", "#bebada", "#bebada", "#bebada", "#bebada")),
  )
  for (k, (nm, cols_c)) in ann.enumerate() {
    let yy = 190 + k * 22
    for c in range(12) {
      draw.rect(P(hx0 + c * cw, yy), P(hx0 + (c + 1) * cw, yy + 20), fill: rgb(cols_c.at(c)), stroke: 0.4pt + rgb("#ffffff"))
    }
    draw.content(P(hx0 - 8, yy + 10), text(size: 7pt)[#nm], anchor: "east")
  }
  // 热图主体：48 行 × 12 列
  let rows = 48
  let hy0 = 272
  let hh = 15.4
  let cw2 = cw
  for r in range(rows) {
    for c in range(12) {
      // 前 6 列（CASE）与后 6 列（CTRL）在上下半区呈相反表达块
      let v = 0.0
      if c < 6 {
        v = if r < 24 { -1.5 - 0.8 * rnd(r, 1) } else { 1.2 + 0.9 * rnd(r + 100, 2) }
        if r >= 24 and r <= 28 and c == 4 { v = -0.6 }
      } else {
        v = if r < 24 { 1.4 + 0.8 * rnd(r, 3) } else { -1.4 - 0.9 * rnd(r + 100, 4) }
        if r >= 24 and r <= 28 and c == 9 { v = 0.3 }
      }
      if r >= 14 and r <= 17 and c >= 6 and c <= 7 { v = 0.2 }
      draw.rect(P(hx0 + c * cw2, hy0 + r * hh), P(hx0 + (c + 1) * cw2, hy0 + (r + 1) * hh), fill: rdbu(v), stroke: 0.2pt + rgb("#eeeeee"))
    }
  }
  // 左侧行树状图（简化锯齿）
  let lx = hx0 - 8
  draw.line(P(lx - 120, hy0), P(lx - 120, hy0 + rows * hh), stroke: 0.8pt + black)
  for r in range(20) {
    let y = hy0 + (r + 0.5) * rows * hh / 20
    draw.line(P(lx - 120, y), P(lx - 40, y), P(lx - 40, y + 6), stroke: 0.6pt + rgb("#555555"))
  }
  draw.line(P(lx - 40, hy0), P(lx - 40, hy0 + rows * hh), stroke: 0.7pt + black)
  draw.line(P(lx - 40, hy0 + rows * hh / 2), P(lx - 8, hy0 + rows * hh / 2), stroke: 0.7pt + black)
  // 列标签（旋转 90°）
  let names = ("CASE_3", "CTRL_2", "CTRL_1", "CTRL_3", "CASE_1", "CASE_2", "CASE_6", "CASE_4", "CASE_5", "CTRL_5", "CTRL_4", "CTRL_6")
  for (c, nm) in names.enumerate() {
    draw.content(P(hx0 + (c + 0.5) * cw, hy0 - 10), text(size: 7pt, rot(90deg, reflow: true)[#nm]), anchor: "center")
  }
  // 右侧图例：group 与 diagnosis
  let ly = 560
  draw.content(P(1130, ly), text(size: 8pt)[分组], anchor: "west")
  draw.rect(P(1130, ly + 14), P(1146, ly + 28), fill: rgb("#7fc97f"), stroke: none)
  draw.content(P(1152, ly + 21), text(size: 7pt)[CASE], anchor: "west")
  draw.rect(P(1130, ly + 36), P(1146, ly + 50), fill: rgb("#beaed4"), stroke: none)
  draw.content(P(1152, ly + 43), text(size: 7pt)[CTRL], anchor: "west")
  draw.content(P(1130, ly + 84), text(size: 8pt)[diagnosis], anchor: "west")
  let dg = (("normal", "#8dd3c7"), ("GBM", "#ffffb3"), ("LGG", "#bebada"))
  for (k, (nm, col)) in dg.enumerate() {
    draw.rect(P(1130, ly + 98 + k * 22), P(1146, ly + 112 + k * 22), fill: rgb(col), stroke: none)
    draw.content(P(1152, ly + 105 + k * 22), text(size: 7pt)[#nm], anchor: "west")
  }
  draw.content(P(1130, ly + 190), text(size: 8pt)[LibrarySelection], anchor: "west")
  let ls = (("PolyA", "#f28e2b"), ("RANDOM", "#4e79a7"), ("Random", "#e15759"))
  for (k, (nm, col)) in ls.enumerate() {
    draw.rect(P(1130, ly + 204 + k * 22), P(1146, ly + 218 + k * 22), fill: rgb(col), stroke: none)
    draw.content(P(1152, ly + 211 + k * 22), text(size: 7pt)[#nm], anchor: "west")
  }
})
