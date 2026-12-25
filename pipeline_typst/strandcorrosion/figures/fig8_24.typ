// 图 8.24 试件极限强度比：归一化极限强度—锈蚀损失曲线（表 8.10 已在正文排印）
#set page(width: 15.0cm, height: 9.7cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 9.7)

  // ---------- 极限强度比曲线 ----------
  let m = mapper(1.2, 0.95, 12.2, 7.9, (0, 90), (0, 1.2))
  axes(1.2, 0.95, 12.2, 7.9, xr: (0, 90), yr: (0, 1.2), xt: (0, 10, 20, 30, 40, 50, 60, 70, 80, 90), yt: (0, 0.2, 0.4, 0.6, 0.8, 1.0, 1.2),
       xf: v => str(calc.round(v, digits: 0)), yf: v => str(calc.round(v, digits: 1)),
       xl: [锈蚀损失 $ρ$（%）], yl: [极限强度比 $η_u$], fs: 6.8pt, yl-pos: (0.45, 4.9))
  // 试验点与理论点
  let ex = (("D1", 0, 1.0), ("PE5", 12.1, 0.87), ("PE6", 19.5, 0.83), ("PE7", 27.0, 0.76), ("PE2", 46.0, 0.56), ("PE3", 61.7, 0.42), ("PE1", 73.7, 0.36), ("PE4", 84.7, 0.31))
  let th = (("D1", 0, 1.0), ("PE5", 12.1, 0.90), ("PE6", 19.5, 0.85), ("PE7", 27.0, 0.80), ("PE2", 46.0, 0.66), ("PE3", 61.7, 0.53), ("PE1", 73.7, 0.44), ("PE4", 84.7, 0.35))
  for (nm, x, y) in ex {
    let (px, py) = m(x, y)
    circle((px, py), radius: 0.065, fill: white, stroke: 0.9pt + red)
    content((px + 0.1, py + 0.1), anchor: "west", text(size: 5.8pt, fill: red, nm))
  }
  for (nm, x, y) in th {
    let (px, py) = m(x, y)
    tri(px, py, s: 0.075, fill: white, stroke: 0.8pt + blue)
  }
  // 拟合曲线（试验）与理论曲线
  let fexp = ()
  let fth = ()
  for k in range(37) {
    let x = k * 90 / 36
    fexp.push((x, 1.0 - 0.0082 * x + 0.00001 * x * x))
    fth.push((x, 1.0 - 0.0075 * x + 0.000004 * x * x))
  }
  curry(m, fexp, col: red, th: 1.2pt)
  curry(m, fth, col: blue, th: 1.0pt, dash: "dashed")
  // 注释
  arrow((m(28, 0.55).at(0), m(28, 0.55).at(1)), (m(22, 0.72).at(0), m(22, 0.72).at(1)), th: 0.5pt)
  content((m(28, 0.53).at(0), m(28, 0.53).at(1)), anchor: "north", text(size: 6.2pt, [试验强度]))
  arrow((m(56, 0.9).at(0), m(56, 0.9).at(1)), (m(50, 0.72).at(0), m(50, 0.72).at(1)), th: 0.5pt)
  content((m(57, 0.92).at(0), m(57, 0.92).at(1)), anchor: "west", text(size: 6.2pt, [拟合曲线（理论）]))
  arrow((m(80, 0.82).at(0), m(80, 0.82).at(1)), (m(76, 0.5).at(0), m(76, 0.5).at(1)), th: 0.5pt)
  content((m(80, 0.84).at(0), m(80, 0.84).at(1)), anchor: "west", text(size: 6.2pt, [理论强度]))
  arrow((m(30, 0.28).at(0), m(30, 0.28).at(1)), (m(26, 0.55).at(0), m(26, 0.55).at(1)), th: 0.5pt)
  content((m(30, 0.26).at(0), m(30, 0.26).at(1)), anchor: "north", text(size: 6.2pt, [拟合曲线（试验）]))
  // 图例
  circle((9.8, 8.35), radius: 0.065, fill: white, stroke: 0.9pt + red)
  content((9.95, 8.35), anchor: "west", text(size: 6.2pt, [试验点]))
  tri(11.1, 8.35, s: 0.075, fill: white, stroke: 0.8pt + blue)
  content((11.25, 8.35), anchor: "west", text(size: 6.2pt, [理论点]))
})
