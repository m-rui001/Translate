// 图 10.8 心理物理阈值测定：左表为各刺激级“是”反应次数与比例，右图为心理测量曲线及内插阈值 5.2
#set page(width: 14cm, height: 5.15cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.4pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1140
#let H = 419
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let orange = rgb("#c87a20")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 左：表格（中文表头，列宽与字号匹配避免压字）=====
  let tx = 10
  let ty = 10
  let cw = (150, 200, 190)
  let tw = cw.at(0) + cw.at(1) + cw.at(2)
  let rh = 30
  // 表头（三层文字，高 62 px）
  draw.rect(P(tx, ty), P(tx + tw, ty + 62), fill: white, stroke: 1.4pt + ink)
  draw.line(P(tx + cw.at(0), ty), P(tx + cw.at(0), ty + 62), stroke: 0.9pt + ink)
  draw.line(P(tx + cw.at(0) + cw.at(1), ty), P(tx + cw.at(0) + cw.at(1), ty + 62), stroke: 0.9pt + ink)
  draw.line(P(tx, ty + 62), P(tx + tw, ty + 62), stroke: 1.2pt + ink)
  draw.content(P(tx + cw.at(0) / 2, ty + 31), anchor: "center", text(size: 8.4pt, weight: "bold", fill: ink)[刺激级])
  draw.content(P(tx + cw.at(0) + cw.at(1) / 2, ty + 15), anchor: "center", text(size: 8.0pt, weight: "bold", fill: ink)[“是”反应次数])
  draw.content(P(tx + cw.at(0) + cw.at(1) / 2, ty + 31), anchor: "center", text(size: 7.8pt, fill: ink)[（每级 50 次试验）])
  draw.content(P(tx + cw.at(0) + cw.at(1) + cw.at(2) / 2, ty + 15), anchor: "center", text(size: 8.0pt, weight: "bold", fill: ink)[占总数的百分比])
  draw.content(P(tx + cw.at(0) + cw.at(1) + cw.at(2) / 2, ty + 31), anchor: "center", text(size: 7.8pt, fill: ink)[（该刺激级）])
  // 表体 9 行
  let rows = ((1, 3, 6), (2, 4, 8), (3, 5, 10), (4, 11, 22), (5, 21, 42), (6, 38, 76), (7, 48, 96), (8, 50, 100), (9, 50, 100))
  for (i, r) in rows.enumerate() {
    let y = ty + 62 + i * rh
    draw.rect(P(tx, y), P(tx + tw, y + rh), fill: white, stroke: 0.8pt + ink)
    draw.line(P(tx + cw.at(0), y), P(tx + cw.at(0), y + rh), stroke: 0.8pt + ink)
    draw.line(P(tx + cw.at(0) + cw.at(1), y), P(tx + cw.at(0) + cw.at(1), y + rh), stroke: 0.8pt + ink)
    draw.content(P(tx + cw.at(0) / 2, y + rh / 2), anchor: "center", text(size: 8.8pt, fill: ink)[#r.at(0)])
    draw.content(P(tx + cw.at(0) + cw.at(1) / 2, y + rh / 2), anchor: "center", text(size: 8.8pt, fill: ink)[#r.at(1)])
    draw.content(P(tx + cw.at(0) + cw.at(1) + cw.at(2) / 2, y + rh / 2), anchor: "center", text(size: 8.8pt, fill: ink)[#r.at(2)])
  }

  // ===== 右：心理测量曲线 =====
  let x0 = 650
  let x1 = 1120
  let y0 = 28
  let y1 = 372
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.2pt + ink)
  // 坐标映射：x 0..10 → 1..9；y 0..100
  let fx(v) = x0 + (v - 0.3) / 9.4 * (x1 - x0)
  let fy(v) = y1 - v / 100 * (y1 - y0)
  for v in (0, 20, 40, 60, 80, 100) {
    draw.line(P(x0, fy(v)), P(x1, fy(v)), stroke: 0.3pt + luma(215))
    draw.line(P(x0 - 5, fy(v)), P(x0, fy(v)), stroke: 0.7pt + ink)
    draw.content(P(x0 - 9, fy(v)), anchor: "east", text(size: 8.4pt, fill: ink)[#v])
  }
  for v in range(1, 10) {
    draw.line(P(fx(v), y1), P(fx(v), y1 + 5), stroke: 0.7pt + ink)
    draw.content(P(fx(v), y1 + 16), anchor: "center", text(size: 8.4pt, fill: ink)[#v])
  }
  draw.content(P((x0 + x1) / 2, y1 + 40), anchor: "center", text(size: 9pt, fill: ink)[刺激级])
  draw.content(P(x0 - 48, (y0 + y1) / 2), anchor: "center", text(size: 9pt, fill: ink, rotate(-90deg, reflow: true)[“是”反应百分比]))
  // 数据点与连线
  let data = ((1, 6), (2, 8), (3, 10), (4, 22), (5, 42), (6, 76), (7, 96), (8, 100), (9, 100))
  draw.line(..data.map(((x, y)) => P(fx(x), fy(y))), stroke: 2.2pt + orange)
  for (x, y) in data { draw.circle(P(fx(x), fy(y)), radius: 5 * u, fill: ink, stroke: none) }
  // 50% 虚线与内插阈值 5.2
  draw.line(P(fx(0.3), fy(50)), P(fx(5.2), fy(50)), stroke: (paint: ink, thickness: 1.0pt, dash: (5pt, 4pt)))
  draw.line(P(fx(5.2), fy(50)), P(fx(5.2), fy(0)), stroke: (paint: ink, thickness: 1.0pt, dash: (5pt, 4pt)))
  draw.content(P(fx(0.3), fy(50) - 14), anchor: "west", text(size: 8.4pt, fill: ink)[50%])
  draw.line(..(P(fx(5.2), fy(0)), P(fx(5.2) - 4, fy(4)), P(fx(5.2) + 4, fy(4))), close: true, fill: ink, stroke: none)
  draw.content(P(fx(0.6), fy(10)), anchor: "west", text(size: 8.4pt, fill: ink)[内插阈值 = 5.2])
})
