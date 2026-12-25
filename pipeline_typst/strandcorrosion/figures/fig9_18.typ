// 图 9.18 锈蚀 PC 结构的极限协调系数与锈蚀损失关系
#set page(width: 12.0cm, height: 8.6cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.0pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(12.0, 8.6)
  let m = mapper(1.15, 1.45, 10.5, 5.9, (0, 100), (0.4, 1.2))
  axes(1.15, 1.45, 10.5, 5.9, xr: (0, 100), yr: (0.4, 1.2), xt: (0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100), yt: (0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0, 1.1, 1.2),
       xf: v => str(calc.round(v, digits: 0)), yf: v => str(calc.round(v, digits: 1)), fs: 6.6pt,
       xl: [锈蚀损失 $ρ$（%）], yl: [协调系数 $Ω$], yl-pos: (0.45, 3.6))
  // 数据点
  let pts = (("PE0", 0, 1.0), ("PE5", 12.1, 1.0), ("PE6", 19.5, 0.79), ("PE7", 27.0, 0.74), ("PE2", 46.0, 0.68), ("PE3", 61.7, 0.66), ("PE1", 71.7, 0.67), ("PE4", 80.7, 0.66))
  for (nm, x, y) in pts {
    let (px, py) = m(x, y)
    circle((px, py), radius: 0.07, fill: rgb("#e8a06a"), stroke: 0.6pt + ink)
    if nm == "PE0" { content((px + 0.12, py + 0.12), anchor: "west", text(size: 6.0pt, nm)) }
    else if nm == "PE5" { content((px + 0.12, py + 0.12), anchor: "west", text(size: 6.0pt, nm)) }
    else if nm == "PE6" { content((px + 0.1, py + 0.14), anchor: "south", text(size: 6.0pt, nm)) }
    else if nm == "PE7" { content((px + 0.12, py + 0.05), anchor: "west", text(size: 6.0pt, nm)) }
    else if nm == "PE2" { content((px + 0.12, py + 0.12), anchor: "west", text(size: 6.0pt, nm)) }
    else if nm == "PE3" { content((px - 0.1, py - 0.16), anchor: "north", text(size: 6.0pt, nm)) }
    else if nm == "PE1" { content((px + 0.1, py + 0.12), anchor: "west", text(size: 6.0pt, nm)) }
    else { content((px + 0.1, py - 0.14), anchor: "north", text(size: 6.0pt, nm)) }
  }
  // 竖向过渡线（约 ρ=6% 与 70%）
  line(m(6, 0.4), m(6, 1.1), stroke: (paint: gray, thickness: 0.45pt, dash: "dashed"))
  line(m(70, 0.6), m(70, 1.05), stroke: (paint: gray, thickness: 0.45pt, dash: "dashed"))
  // 顶部参数表
  let tx = 2.8
  let ty = 6.95
  let r1 = (("PE0", "PE1", "PE2", "PE3", "PE4", "PE5", "PE6", "PE7"), ("1.0", "0.67", "0.68", "0.66", "0.66", "1.0", "0.79", "0.74"))
  for (r, row) in r1.enumerate() {
    let x = tx
    let y = ty - r * 0.34
    for (c, cell) in row.enumerate() {
      content((x + 0.36, y), anchor: "center", text(size: 5.8pt, cell))
      x += 0.72
    }
    line((tx, y - 0.17), (tx + 5.76, y - 0.17), stroke: 0.4pt + ink)
  }
  line((tx, ty + 0.17), (tx + 5.76, ty + 0.17), stroke: 0.4pt + ink)
})
