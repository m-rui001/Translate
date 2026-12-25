// 样本相关性矩阵热图（10 个样本，含行列树状图与分组注释）。原图 1536×960。
#set page(width: 15cm, height: 9.375cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 15.0 / 1536
#let P(x, y) = (x * u, -y * u)
#let cr(x) = int(calc.round(x))
// 相关性色阶 0.94（蓝）→ 0.96（浅黄）→ 1.0（红）
#let ccol(v) = {
  let t = calc.max(0.94, calc.min(1.0, v))
  let s = (t - 0.94) / 0.06
  if s < 0.33 { let q = s / 0.33; rgb(cr(55 + 190 * q), cr(110 + 115 * q), cr(180 - 5 * q)) }
  else if s < 0.66 { let q = (s - 0.33) / 0.33; rgb(cr(245 + 5 * q), cr(225 - 55 * q), cr(175 - 105 * q)) }
  else { let q = (s - 0.66) / 0.34; rgb(cr(250 - 20 * q), cr(170 - 135 * q), cr(70 - 55 * q)) }
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1536, 960), fill: white, stroke: none)
  let x0 = 135
  let y0 = 190
  let cw = 43
  let ch = 57
  // 行/列顺序
  let labs = ("CASE_2", "CASE_4", "CASE_5", "CASE_1", "CASE_3", "CTRL_5", "CTRL_2", "CTRL_4", "CTRL_1", "CTRL_3")
  // 相关性值矩阵（手写近似：组内高、组间低，个别样本对显著偏低）
  let vals = (
    (1.000, 0.996, 0.985, 0.987, 0.986, 0.952, 0.968, 0.972, 0.973, 0.971),
    (0.994, 1.000, 0.985, 0.987, 0.986, 0.953, 0.967, 0.972, 0.973, 0.971),
    (0.985, 0.985, 1.000, 0.992, 0.991, 0.942, 0.962, 0.966, 0.968, 0.966),
    (0.987, 0.987, 0.992, 1.000, 0.994, 0.946, 0.963, 0.968, 0.970, 0.968),
    (0.986, 0.986, 0.991, 0.994, 1.000, 0.945, 0.964, 0.969, 0.970, 0.968),
    (0.961, 0.961, 0.948, 0.949, 0.948, 1.000, 0.990, 0.989, 0.984, 0.982),
    (0.952, 0.952, 0.965, 0.962, 0.964, 0.991, 1.000, 0.995, 0.987, 0.985),
    (0.956, 0.956, 0.968, 0.966, 0.968, 0.990, 0.996, 1.000, 0.987, 0.985),
    (0.957, 0.957, 0.970, 0.968, 0.970, 0.984, 0.987, 0.987, 1.000, 0.992),
    (0.958, 0.958, 0.970, 0.968, 0.970, 0.982, 0.985, 0.985, 0.992, 1.000),
  )
  // 绘制热图单元格
  for r in range(10) {
    for c in range(10) {
      draw.rect(P(x0 + c * cw, y0 + r * ch), P(x0 + (c + 1) * cw, y0 + (r + 1) * ch),
        fill: ccol(vals.at(r).at(c)), stroke: 1.0pt + rgb("#666666"))
    }
    draw.content(P(x0 + 10 * cw + 12, y0 + (r + 0.5) * ch), text(size: 11pt)[#(labs.at(r))], anchor: "west")
    draw.content(P(x0 + (r + 0.5) * cw, y0 + 10 * ch + 14), text(size: 10pt, rot(-90deg, reflow: true)[#(labs.at(r))]), anchor: "center")
  }
  // 顶部注释条：group 与 source_name
  for c in range(10) {
    draw.rect(P(x0 + c * cw, 144), P(x0 + (c + 1) * cw, 162), fill: if c < 5 { rgb("#2ec4d0") } else { rgb("#c78ae0") }, stroke: 0.5pt + white)
    draw.rect(P(x0 + c * cw, 168), P(x0 + (c + 1) * cw, 186), fill: if c < 5 { rgb("#9acd32") } else { rgb("#e88a84") }, stroke: 0.5pt + white)
  }
  draw.content(P(x0 + 10 * cw + 14, 153), text(size: 12pt, weight: "bold")[分组], anchor: "west")
  draw.content(P(x0 + 10 * cw + 14, 177), text(size: 12pt, weight: "bold")[来源名称], anchor: "west")
  // 顶部列树状图（简化）
  let ty = 40
  let m1 = x0 + 2.5 * cw
  let m2 = x0 + 7.5 * cw
  draw.line(P(m1, 74), P(m1, 100), P(m2, 100), P(m2, 74), stroke: 1.0pt + black)
  draw.line(P(m1, 100), P(x0 + 2.5 * cw, 112), stroke: 1.0pt + black)
  for (a, b, y) in ((0, 5, 128), (5, 10, 112)) {
    draw.line(P(x0 + (a + 0.5) * cw, 128), P(x0 + (b - 0.5) * cw, 128), stroke: 0.9pt + black)
  }
  draw.line(P(x0 + 2.5 * cw, 100), P(x0 + 2.5 * cw, 118), P(x0 + 0.5 * cw, 118), P(x0 + 0.5 * cw, 128), stroke: 0.9pt + black)
  draw.line(P(x0 + 2.5 * cw, 118), P(x0 + 4.5 * cw, 118), P(x0 + 4.5 * cw, 128), stroke: 0.9pt + black)
  draw.line(P(x0 + 7.5 * cw, 100), P(x0 + 7.5 * cw, 118), P(x0 + 5.5 * cw, 118), P(x0 + 5.5 * cw, 128), stroke: 0.9pt + black)
  draw.line(P(x0 + 7.5 * cw, 118), P(x0 + 9.5 * cw, 118), P(x0 + 9.5 * cw, 128), stroke: 0.9pt + black)
  // 左侧行树状图（简化）
  let lx = x0 - 8
  draw.line(P(60, y0 + 5 * ch), P(60, y0 + 5 * ch), stroke: 1.0pt + black)
  draw.line(P(60, y0 + 2.5 * ch), P(80, y0 + 2.5 * ch), P(80, y0 + 2.5 * ch), stroke: 0.9pt + black)
  for k in range(5) {
    let yy = y0 + (k + 0.5) * ch
    draw.line(P(lx - 30, yy), P(lx, yy), stroke: 0.7pt + black)
  }
  draw.line(P(lx - 30, y0 + 0.5 * ch), P(lx - 30, y0 + 4.5 * ch), stroke: 0.8pt + black)
  draw.line(P(lx - 30, y0 + 2.5 * ch), P(52, y0 + 2.5 * ch), stroke: 0.8pt + black)
  // 右侧色标 0.94..1
  let cbx = 760
  let cby = 160
  let cbh = 420
  for k in range(40) {
    draw.rect(P(cbx, cby + k * cbh / 40), P(cbx + 26, cby + (k + 1) * cbh / 40), fill: ccol(1 - k / 39 * 0.06), stroke: none)
  }
  for v in (1, 0.99, 0.98, 0.97, 0.96, 0.95, 0.94) {
    let yy = cby + (1 - v) / 0.06 * cbh
    draw.content(P(cbx + 32, yy), text(size: 11pt)[#v], anchor: "west")
  }
  // 右侧图例
  let gx = 850
  draw.content(P(gx, 240), text(size: 14pt, weight: "bold")[分组], anchor: "west")
  draw.rect(P(gx, 270), P(gx + 28, 298), fill: rgb("#2ec4d0"), stroke: none)
  draw.content(P(gx + 36, 284), text(size: 12pt)[CASE], anchor: "west")
  draw.rect(P(gx, 310), P(gx + 28, 338), fill: rgb("#c78ae0"), stroke: none)
  draw.content(P(gx + 36, 324), text(size: 12pt)[CTRL], anchor: "west")
  draw.content(P(gx, 400), text(size: 14pt, weight: "bold")[来源名称], anchor: "west")
  draw.rect(P(gx, 430), P(gx + 28, 458), fill: rgb("#9acd32"), stroke: none)
  draw.content(P(gx + 36, 444), text(size: 12pt)[转移性癌症], anchor: "west")
  draw.rect(P(gx, 470), P(gx + 28, 498), fill: rgb("#e88a84"), stroke: none)
  draw.content(P(gx + 36, 484), text(size: 12pt)[正常结肠], anchor: "west")
})
