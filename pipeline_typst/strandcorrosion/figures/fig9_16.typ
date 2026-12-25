// 图 9.16 试验与预测抗弯承载力对比：M_cal,s/M_exp 与 M_cal,p/M_exp 随锈蚀损失变化
#set page(width: 12.0cm, height: 8.9cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.2pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(12.0, 8.9)
  let m = mapper(1.15, 0.95, 10.6, 5.9, (0, 100), (0.6, 1.4))
  axes(1.15, 0.95, 10.6, 5.9, xr: (0, 100), yr: (0.6, 1.4), xt: (0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100), yt: (0.6, 0.7, 0.8, 0.9, 1.0, 1.1, 1.2, 1.3, 1.4),
       xf: v => str(calc.round(v, digits: 0)), yf: v => str(calc.round(v, digits: 1)), fs: 6.8pt,
       xl: [腐蚀损失（%）], yl: [比值 $M_"cal" \/ M_"exp"$], yl-pos: (0.4, 3.3))
  // 系列 1：M_cal,s / M_exp（红方块）
  let s1 = (("PE0", 0, 1.0), ("PE5", 12.1, 1.02), ("PE7", 27.0, 1.0), ("PE6", 19.5, 0.98), ("PE2", 46.0, 1.18), ("PE3", 61.7, 1.27), ("PE1", 73.7, 1.21), ("PE4", 84.7, 1.14))
  for (nm, x, y) in s1 {
    let (px, py) = m(x, y)
    rect((px - 0.06, py - 0.06), (px + 0.06, py + 0.06), fill: white, stroke: 0.9pt + red)
  }
  // 系列 2：M_cal,p / M_exp（蓝三角）
  let s2 = (("PE0", 0, 1.0), ("PE5", 12.1, 0.99), ("PE7", 27.0, 1.02), ("PE6", 19.5, 0.98), ("PE2", 46.0, 1.05), ("PE3", 61.7, 1.13), ("PE1", 73.7, 1.08), ("PE4", 84.7, 1.01))
  for (nm, x, y) in s2 {
    let (px, py) = m(x, y)
    tri(px, py, s: 0.075, fill: white, stroke: 0.9pt + blue)
  }
  // 折线连接
  let line1 = (m(0, 1.0), m(12.1, 1.02), m(19.5, 0.98), m(27.0, 1.0), m(46.0, 1.18), m(61.7, 1.27), m(73.7, 1.21), m(84.7, 1.14))
  let line2 = (m(0, 1.0), m(12.1, 0.99), m(19.5, 0.98), m(27.0, 1.02), m(46.0, 1.05), m(61.7, 1.13), m(73.7, 1.08), m(84.7, 1.01))
  line(..line1, stroke: (paint: red, thickness: 0.9pt))
  line(..line2, stroke: (paint: blue, thickness: 0.9pt))
  // 水平参考线
  line(m(0, 1.0), m(100, 1.0), stroke: (paint: ink, thickness: 0.45pt, dash: "dashed"))
  // 标注
  let lbls = (("PE0", 0, 0.96), ("PE5", 12.1, 1.07), ("PE7", 27.0, 1.05), ("PE6", 19.5, 0.93), ("PE2", 46.0, 1.22), ("PE3", 61.7, 1.32), ("PE1", 73.7, 1.27), ("PE4", 84.7, 1.18))
  for (nm, x, y) in lbls {
    let (px, py) = m(x, y)
    if nm == "PE0" {
      content((px + 0.12, py - 0.10), anchor: "north", text(size: 5.6pt, nm))
    } else {
      content((px, py), anchor: "center", text(size: 5.6pt, nm))
    }
  }
  // 图例（置于图上方）
  rect((2.4, 7.72), (8.8, 8.34), stroke: 0.45pt + ink, fill: white)
  rect((2.7, 7.97), (2.82, 8.09), fill: white, stroke: 0.9pt + red)
  content((2.94, 8.03), anchor: "west", text(size: 6.4pt, [$M_"cal",s \/ M_"exp"$]))
  tri(5.3, 8.03, s: 0.075, fill: white, stroke: 0.9pt + blue)
  content((5.48, 8.03), anchor: "west", text(size: 6.4pt, [$M_"cal",p \/ M_"exp"$]))
})
