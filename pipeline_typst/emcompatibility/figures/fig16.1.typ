// 图 16.1 混合信号 PCB 的 AGND 与 GND 分区及 ADC—μC 跨区连接
#import "./_kit.typ": *
#fig(247, 129, 9.5, u => {
  let blue = rgb("#2f88c5")
  // 灰色 PCB 底板
  rect(u, 14, 10, 232, 120, fill: rgb("#d4d4d4"), stroke: 0.8pt + blue)
  // 分区白线
  ln(u, (112, 12), (112, 118), stroke: 4.0pt + white)
  ln(u, (112, 12), (112, 118), stroke: 0.8pt + rgb("#aaaaaa"), dash: (5pt, 4pt))
  // ADC 与 μC 蓝块
  rect(u, 44, 32, 96, 66, fill: rgb("#2f6fb5"), stroke: 0.5pt + ink)
  txt(u, 70, 50, "ADC", size: 8pt, fill: white)
  rect(u, 150, 32, 200, 68, fill: rgb("#2f6fb5"), stroke: 0.5pt + ink)
  txt(u, 175, 50, "µC", size: 8pt, fill: white)
  // 水平蓝线连接
  ln(u, (96, 48), (150, 48), stroke: 1.4pt + blue)
  // AGND / GND 文字
  txt(u, 62, 94, "AGND", size: 10pt)
  txt(u, 178, 94, "GND", size: 10pt)
  // 蓝色虚线回流路径
  curve(u, ((96, 56), (104, 60), (118, 92), (126, 84), (140, 50), (150, 56)), stroke: 1.2pt + blue, dash: (4pt, 3pt))
  arr(u, (132, 58), (150, 56), col: blue, t: 1.0pt, scale: 0.35)
  arr(u, (118, 92), (124, 86), col: blue, t: 1.0pt, scale: 0.35)
})
