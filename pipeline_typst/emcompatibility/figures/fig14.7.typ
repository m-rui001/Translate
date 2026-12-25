// 图 14.7 两电路之间的地环路（Data line 与 Signal ground 构成的 Ground loop）
#import "./_kit.typ": *
#fig(386, 204, 11.0, u => {
  let bc = rgb("#1f4e9c")
  // 两个电路框
  rect(u, 18, 22, 136, 118, fill: white, stroke: 1.0pt + ink)
  txt(u, 77, 62, "电路1", size: 8pt)
  rect(u, 262, 22, 380, 118, fill: white, stroke: 1.0pt + ink)
  txt(u, 321, 62, "电路2", size: 8pt)
  // 数据线
  ln(u, (136, 40), (262, 40), stroke: 0.9pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.4))
  txt(u, 199, 30, "数据线", size: 8pt)
  // 信号地连线（折线）
  pl(u, ((136, 64), (144, 64), (144, 150), (262, 150), (262, 64), (250, 64)), stroke: 1.0pt + ink)
  txt(u, 199, 74, "信号地", size: 8pt)
  // 地平面
  ln(u, (10, 170), (378, 170), stroke: 1.0pt + ink)
  for i in range(0, 40) {
    let x = 16 + i * 9.2
    ln(u, (x, 180), (x + 6, 172), stroke: 0.35pt + rgb("#777777"))
  }
  ln(u, (10, 174), (378, 174), stroke: 0.7pt + ink)
  // 接地竖线
  ln(u, (144, 150), (144, 170), stroke: 1.0pt + ink)
  ln(u, (262, 150), (262, 170), stroke: 1.0pt + ink)
  circ(u, 144, 170, 3.5, fill: ink)
  circ(u, 262, 170, 3.5, fill: ink)
  // 地符号
  ln(u, (144, 184), (144, 190), stroke: 0.9pt + ink)
  ln(u, (134, 190), (154, 190), stroke: 1.0pt + ink)
  ln(u, (138, 195), (150, 195), stroke: 1.0pt + ink)
  ln(u, (262, 184), (262, 190), stroke: 0.9pt + ink)
  ln(u, (252, 190), (272, 190), stroke: 1.0pt + ink)
  ln(u, (256, 195), (268, 195), stroke: 1.0pt + ink)
  // 地环路椭圆（蓝色）
  let pts = range(0, 40).map(i => {
    let t = i / 40.0 * 2 * calc.pi
    (203 + 54 * calc.cos(t), 122 + 36 * calc.sin(t))
  })
  curve(u, pts, close: true, stroke: 1.2pt + bc)
  arr(u, (240, 88), (248, 94), col: bc, t: 1.2pt, scale: 0.45)
  arr(u, (166, 156), (158, 150), col: bc, t: 1.2pt, scale: 0.45)
  txt(u, 203, 122, "接地环路", size: 10pt, fill: bc)
})
