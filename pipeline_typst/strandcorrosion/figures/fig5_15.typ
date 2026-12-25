// 图 5.15 虚拟裂缝数量对黏结强度的影响（n=1~5 曲线族）
#set page(width: 10.2cm, height: 7.9cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(10.2, 7.9)
  let m = mapper(1.25, 1.0, 8.2, 6.05, (0, 30), (0, 1.2))
  axes(1.25, 1.0, 8.2, 6.05, xr: (0, 30), yr: (0, 1.2), xt: (0, 5, 10, 15, 20, 25, 30), yt: (0, 0.2, 0.4, 0.6, 0.8, 1.0, 1.2),
       xf: v => str(calc.round(v, digits: 0)), yf: v => str(calc.round(v, digits: 1)),
       xl: [腐蚀损失（%）], yl: [归一化黏结强度], fs: 7.4pt, yl-pos: (0.5, 4.05))
  let cols = (blue, red, green, orange, ink)
  let labels = ("n = 1", "n = 2", "n = 3", "n = 4", "n = 5")
  for i in range(5) {
    let pts = ()
    let shift = 2.0 + i * 0.8
    let pw = 1.5 - i * 0.08
    for k in range(31) {
      let x = k
      let y = if x < shift { 1.0 } else { calc.max(0.03, 1 - calc.pow((x - shift) / (27 - i * 1.5), pw)) }
      pts.push((x, y))
    }
    curry(m, pts, col: cols.at(i), th: 1.0pt, dash: if i >= 3 { "dashed" } else { none })
    let yy = 5.9 - i * 0.32
    line((6.0, yy), (6.5, yy), stroke: 1.0pt + cols.at(i))
    content((6.6, yy), anchor: "west", text(size: 7pt, fill: cols.at(i), labels.at(i)))
  }
})
