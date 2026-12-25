// 图 9.17 不同锈蚀 PC 梁的协调系数（CL：锈蚀损失）随弯矩比的变化
#set page(width: 14.5cm, height: 8.6cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(14.5, 8.6)
  let m = mapper(1.1, 0.95, 9.8, 5.6, (0, 1.0), (0.4, 1.1))
  axes(1.1, 0.95, 9.8, 5.6, xr: (0, 1.0), yr: (0.4, 1.1), xt: (0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0), yt: (0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0, 1.1),
       xf: v => str(calc.round(v, digits: 1)), yf: v => str(calc.round(v, digits: 1)),
       xl: [弯矩比 $R_M$], yl: [协调系数 $Ω$], fs: 6.6pt, yl-pos: (0.45, 3.3))
  // 水平线 Ω=1.0 与 Ω=0.66
  line(m(0, 1.0), m(1.0, 1.0), stroke: (paint: gray, thickness: 0.5pt, dash: "dashed"))
  line(m(0, 0.66), m(1.0, 0.66), stroke: (paint: gray, thickness: 0.5pt, dash: "dashed"))
  lbl(m(0, 1.0).at(0) - 0.55, m(0, 1.0).at(1), [$Ω=1.0$], size: 6.0pt)
  lbl(m(0, 0.66).at(0) - 0.55, m(0, 0.66).at(1), [$Ω=0.66$], size: 6.0pt)
  // 各梁曲线：平台 → 下降 → 平台 0.66
  let curves = (
    ("PE0", 1.0, blue, 0.0),
    ("PE5", 0.98, red, 0.05),
    ("PE6", 0.95, green, 0.10),
    ("PE7", 0.90, orange, 0.14),
    ("PE2", 0.82, purple, 0.2),
    ("PE3", 0.74, teal, 0.26),
    ("PE1", 0.68, lblue, 0.3),
  )
  for (nm, r1, col, off) in curves {
    let pts = ()
    // 平台 1.0
    pts.push((0, 1.0))
    pts.push((r1 - 0.18, 1.0))
    for k in range(1, 9) {
      let t = k / 8
      pts.push((r1 - 0.18 + 0.18 * t, 1.0 - (1.0 - 0.66) * t))
    }
    pts.push((1.0, 0.66 - 0.02 * off))
    curry(m, pts, col: col, th: 0.95pt)
  }
  // 右侧图例（曲线对应试件）
  for (i, (nm, r1, col, off)) in curves.enumerate() {
    let ly = 5.9 - i * 0.42
    line((11.35, ly), (11.95, ly), stroke: col + 0.95pt)
    content((12.08, ly), anchor: "west", text(size: 5.8pt, fill: col, nm))
  }
  // 右下表格：试件 / 锈蚀损失
  let tx = 5.9
  let ty = 2.2
  let rows = (
    ("试件", "PE0", "PE1", "PE2", "PE3", "PE4", "PE5", "PE6"),
    ("锈蚀损失", "0%", "71.70%", "46%", "61.70%", "80.70%", "12%", "19.50%"),
  )
  let cwd = (0.85, 0.66, 0.85, 0.7, 0.85, 0.8, 0.62, 0.78)
  for (r, row) in rows.enumerate() {
    let x = tx
    let y = ty - r * 0.32
    for (c, cell) in row.enumerate() {
      content((x + cwd.at(c) / 2, y), anchor: "center", text(size: 5.0pt, cell))
      x += cwd.at(c)
    }
    line((tx, y - 0.16), (tx + 6.11, y - 0.16), stroke: 0.35pt + ink)
  }
  rect((tx - 0.05, ty - 0.5), (tx + 6.15, ty + 0.18), stroke: 0.4pt + ink, fill: none)
})
