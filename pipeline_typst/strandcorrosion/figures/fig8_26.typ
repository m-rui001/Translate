// 图 8.26 协调系数：D1 与 PE 组试验/计算协调系数随锈蚀损失的变化（含参数表）
#set page(width: 13.5cm, height: 7.4cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(13.5, 7.4)
  let m = mapper(1.35, 0.95, 11.3, 5.65, (0, 90), (0.4, 1.1))
  axes(1.35, 0.95, 11.3, 5.65, xr: (0, 90), yr: (0.4, 1.1), xt: (0, 10, 20, 30, 40, 50, 60, 70, 80, 90), yt: (0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0, 1.1),
       xf: v => str(calc.round(v, digits: 0)), yf: v => str(calc.round(v, digits: 1)), fs: 7.0pt,
       xl: [锈蚀损失 $ρ$（%）], yl: [协调系数 $Ω$], yl-pos: (0.55, 3.7))
  // 数据点（空心红圆）
  let pts = (("D1", 0, 1.0), ("PE5", 12.1, 0.95), ("PE6", 19.5, 0.78), ("PE7", 27.0, 0.67), ("PE2", 46.0, 0.61), ("PE3", 61.7, 0.56), ("PE1", 73.7, 0.55), ("PE4", 84.7, 0.53))
  for (nm, x, y) in pts {
    let (px, py) = m(x, y)
    circle((px, py), radius: 0.075, fill: white, stroke: 1.0pt + red)
    let off = if nm == "D1" { (0.08, -0.14) } else if nm == "PE5" { (-0.05, -0.18) } else if nm == "PE6" { (0.05, -0.18) } else if nm == "PE7" { (-0.12, 0.1) } else if nm == "PE2" { (-0.1, -0.18) } else if nm == "PE3" { (-0.08, 0.14) } else if nm == "PE1" { (-0.1, 0.15) } else { (-0.12, 0.1) }
    content((px + off.at(0), py + off.at(1)), anchor: "center", text(size: 6.8pt, nm))
  }
  // 拟合曲线（红色虚线）
  let fit = ()
  for k in range(37) {
    let x = k * 85 / 36
    let y = 1.0 - 0.0058 * x + 0.000004 * x * x
    fit.push((x, calc.max(0.53, y)))
  }
  curry(m, fit, col: red, th: 1.0pt, dash: "dashed")
  // 注释箭头
  arrow((m(26, 0.56).at(0), m(26, 0.56).at(1)), (m(27, 0.65).at(0), m(27, 0.65).at(1)), th: 0.6pt, col: red)
  content((m(26, 0.54).at(0), m(26, 0.54).at(1)), anchor: "north", text(size: 6.8pt, [计算值]))
  arrow((m(52, 0.53).at(0), m(52, 0.53).at(1)), (m(59, 0.585).at(0), m(59, 0.585).at(1)), th: 0.6pt, col: red)
  content((m(52, 0.51).at(0), m(52, 0.51).at(1)), anchor: "north", text(size: 6.8pt, [拟合曲线]))
  // 参数表
  let tx = 6.1
  let ty = 5.95
  let rows = (
    ("编号", "D1", "PE5", "PE6", "PE7"),
    ("ρ(%)", "0", "12.1", "19.5", "27.0"),
    ("Ω", "1", "0.95", "0.78", "0.67"),
    ("编号", "PE2", "PE3", "PE1", "PE4"),
    ("ρ(%)", "46.0", "61.7", "73.7", "84.7"),
    ("Ω", "0.61", "0.56", "0.55", "0.53"),
  )
  let cw = (0.62, 0.78, 0.78, 0.78, 0.78)
  for (r, row) in rows.enumerate() {
    let x = tx
    let y = ty - r * 0.4
    for (c, cell) in row.enumerate() {
      content((x + cw.at(c) / 2, y - 0.2), anchor: "center", text(size: 6.0pt, cell))
      x += cw.at(c)
    }
    let yy = y - 0.4
    line((tx, yy), (tx + 3.74, yy), stroke: 0.4pt + ink)
  }
})
