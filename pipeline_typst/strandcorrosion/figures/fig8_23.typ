// 图 8.23 试件挠度延性系数与锈蚀损失关系（含破坏模式标注）
#set page(width: 15.0cm, height: 8.8cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.0pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 8.8)
  let m = mapper(1.1, 0.95, 8.0, 5.5, (0, 90), (1.0, 4.0))
  axes(1.1, 0.95, 8.0, 5.5, xr: (0, 90), yr: (1.0, 4.0), xt: (0, 10, 20, 30, 40, 50, 60, 70, 80, 90), yt: (1.0, 1.5, 2.0, 2.5, 3.0, 3.5, 4.0),
       xf: v => str(calc.round(v, digits: 0)), yf: v => str(calc.round(v, digits: 1)),
       xl: [锈蚀损失 $ρ$（%）], yl: [挠度延性系数（$μ$）], fs: 6.8pt, yl-pos: (0.5, 3.2))
  let pts = (("D1", 0, 3.52), ("PE5", 12.1, 3.0), ("PE6", 19.5, 2.55), ("PE7", 27.0, 3.07), ("PE2", 46.0, 2.38), ("PE3", 61.7, 2.47), ("PE1", 73.7, 2.35), ("PE4", 84.7, 2.04))
  for (nm, x, y) in pts {
    let (px, py) = m(x, y)
    circle((px, py), radius: 0.065, fill: white, stroke: 0.9pt + red)
    let dx = if nm == "PE4" { -0.12 } else if nm == "PE7" { -0.12 } else if nm == "PE6" { -0.12 } else { 0.12 }
    let dy = if nm == "PE6" { -0.12 } else { 0.12 }
    content((px + dx, py + dy), anchor: if dx < 0 { "east" } else { "west" }, text(size: 6.2pt, nm))
  }
  // 拟合曲线（分段：先下降后趋缓）
  let fit = ()
  for k in range(36) {
    let x = k * 85 / 35
    let y = 3.35 - 0.75 * (1 - calc.exp(-x / 28)) - 0.38 * (x / 85)
    fit.push((x, calc.max(1.9, y)))
  }
  curry(m, fit, col: blue, th: 1.2pt)
  line(m(0, 3.52), m(85, 3.52), stroke: (paint: ink, thickness: 0.55pt, dash: "dashed"))
  // 破坏模式标注
  content((m(56, 3.72).at(0), m(56, 3.72).at(1)), anchor: "center", text(size: 6.4pt, [混凝土压碎]))
  line((m(52, 3.68).at(0), m(52, 3.68).at(1)), (m(34, 3.15).at(0), m(34, 3.15).at(1)), stroke: 0.5pt + ink)
  content((m(50, 1.92).at(0), m(50, 1.92).at(1)), anchor: "center", text(size: 6.4pt, [钢丝断裂]))
  line((m(46, 2.0).at(0), m(46, 2.0).at(1)), (m(35, 2.42).at(0), m(35, 2.42).at(1)), stroke: 0.5pt + ink)
  content((m(26, 2.55).at(0), m(26, 2.55).at(1)), anchor: "west", text(size: 6.0pt, [PE6 (CC+WR)]))
})
