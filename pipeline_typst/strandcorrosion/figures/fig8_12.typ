// 图 8.12 PD 组的开裂荷载：表 8.6 裂缝统计与归一化开裂荷载—锈蚀损失关系
#set page(width: 11.5cm, height: 13.3cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(11.5, 13.3)

  // ---------- 表 8.6 ----------
  lbl(5.75, 12.85, [表 8.6   PD 组试件裂缝统计], size: 7.4pt)
  let cols = (1.15, 1.1, 1.2, 1.0, 1.55, 1.1, 1.1, 1.5, 1.0)
  let heads = ([试件编号], [锈蚀损失/%], [开裂荷载/kN], [裂缝数量], [裂缝数量降幅/%], [平均间距/cm], [间距增大/%], [最大裂缝宽度/mm], [宽度增大/%])
  let rows = (
    ("D4", "0", "58", "6", "—", "13.2", "—", "1.51", "—"),
    ("PD8", "1.28", "60", "9", "−50", "9.3", "−30", "0.75", "−50"),
    ("PD3", "6.35", "45", "8", "−33", "9.6", "−20", "0.91", "−40"),
    ("PD4", "9.82", "40", "9", "−50", "10.0", "−24", "1.32", "−13"),
    ("PD7", "35.89", "35", "5", "17", "16.0", "21", "1.49", "−1"),
    ("PD6", "48.04", "35", "5", "17", "13.3", "1", "1.76", "17"),
    ("PD5", "55.10", "25", "3", "50", "18.0", "36", "2.50", "66"),
    ("PD1", "77.90", "15", "3", "50", "18.5", "40", "3.48", "130"),
    ("PD2", "100", "10", "3", "50", "10.0", "24", "3.70", "145"),
  )
  let tx = 0.35
  let ty = 12.35
  let rh = 0.52
  // 表头（2 行）
  let x = tx
  for (c, h) in heads.enumerate() {
    rect((x, ty - rh), (x + cols.at(c), ty), stroke: 0.4pt + ink, fill: none)
    content((x + cols.at(c) / 2, ty - rh / 2), anchor: "center", text(size: 5.4pt, h))
    x += cols.at(c)
  }
  line((tx, ty - 2 * rh), (tx + 10.95, ty - 2 * rh), stroke: 0.4pt + ink)
  for (r, row) in rows.enumerate() {
    let y = ty - (r + 2) * rh
    let x = tx
    for (c, cell) in row.enumerate() {
      content((x + cols.at(c) / 2, y + rh / 2), anchor: "center", text(size: 5.6pt, cell))
      x += cols.at(c)
    }
    line((tx, y), (tx + 10.95, y), stroke: 0.3pt + luma(170))
  }
  line((tx, ty - 10 * rh), (tx + 10.7, ty - 10 * rh), stroke: 0.4pt + ink)

  // ---------- 图表：开裂荷载比 vs 锈蚀损失 ----------
  let m = mapper(1.45, 1.35, 9.6, 5.3, (0, 100), (0, 1.2))
  axes(1.45, 1.35, 9.6, 5.3, xr: (0, 100), yr: (0, 1.2), xt: (0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100), yt: (0, 0.2, 0.4, 0.6, 0.8, 1.0, 1.2),
       xf: v => str(calc.round(v, digits: 0)), yf: v => str(calc.round(v, digits: 1)),
       xl: [锈蚀水平（%）], yl: [开裂荷载比 $η_c$], fs: 6.6pt, yl-pos: (0.62, 4.0))
  // 试验点
  let pts = (("D4", 0, 1.0), ("PD8", 1.28, 1.04), ("PD3", 6.35, 0.78), ("PD4", 9.82, 0.69), ("PD7", 35.89, 0.61), ("PD6", 48.04, 0.61), ("PD5", 55.10, 0.44), ("PD1", 77.90, 0.26), ("PD2", 100, 0.18))
  for (nm, x, y) in pts {
    let (px, py) = m(x, y)
    circle((px, py), radius: 0.065, fill: white, stroke: 1.0pt + red)
    if nm == "PD4" {
      content((px + 0.15, py - 0.1), anchor: "west", text(size: 6.2pt, nm))
    } else if nm == "PD8" {
      content((px + 0.12, py + 0.12), anchor: "west", text(size: 6.2pt, nm))
    } else if nm == "D4" {
      content((px + 0.1, py - 0.15), anchor: "north", text(size: 6.2pt, nm))
    } else if nm == "PD5" {
      content((px - 0.12, py - 0.16), anchor: "north", text(size: 6.2pt, nm))
    } else if nm == "PD7" {
      content((px - 0.15, py - 0.08), anchor: "east", text(size: 6.2pt, nm))
    } else {
      content((px + 0.12, py + 0.1), anchor: "west", text(size: 6.2pt, nm))
    }
  }
  // 拟合曲线
  let fit = ()
  for k in range(31) {
    let x = k * 100 / 30
    fit.push((x, 1.0 / calc.pow(1 + x / 28, 1.05)))
  }
  curry(m, fit, col: ink, th: 1.6pt)
  // 拟合曲线标注
  arrow((m(45, 0.50).at(0), m(45, 0.50).at(1)), (m(38, 0.42).at(0), m(38, 0.42).at(1)), th: 0.55pt)
  content((m(45, 0.52).at(0), m(45, 0.52).at(1)), anchor: "south", text(size: 6.4pt, [拟合曲线]))
  // 试验值标注
  arrow((m(14, 0.42).at(0), m(14, 0.42).at(1)), (m(10.5, 0.64).at(0), m(10.5, 0.64).at(1)), th: 0.55pt)
  content((m(14, 0.4).at(0), m(14, 0.4).at(1)), anchor: "north", text(size: 6.4pt, [试验值]))
  // 右上表（No. 与 ρ）
  let tx2 = 6.5
  let ty2 = 4.95
  let r1 = (("编号", "D4", "PD8", "PD3", "PD4", "PD7"), ("ρ (%)", "0", "1.28", "6.35", "9.82", "35.89"), ("编号", "PD6", "PD5", "PD1", "PD2", ""), ("ρ (%)", "48.04", "55.10", "77.90", "100", ""))
  for (r, row) in r1.enumerate() {
    let x = tx2
    let y = ty2 - r * 0.3
    for (c, cell) in row.enumerate() {
      let cw = if c == 0 { 0.55 } else { 0.68 }
      content((x + cw / 2, y), anchor: "center", text(size: 5.2pt, cell))
      x += cw
    }
    line((tx2, y - 0.16), (tx2 + 3.95, y - 0.16), stroke: 0.35pt + ink)
  }
  rect((tx2 - 0.05, ty2 - 0.98), (tx2 + 3.95, ty2 + 0.18), stroke: 0.4pt + ink, fill: none)
})
