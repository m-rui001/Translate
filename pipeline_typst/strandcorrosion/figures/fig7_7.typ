// 图 7.7 残余预应力与钢绞线断裂位置的关系（试验与拟合）
#set page(width: 9.0cm, height: 6.6cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(9.0, 6.6)
  let m = mapper(1.15, 0.85, 7.55, 5.05, (0, 2000), (0, 1000))
  axes(1.15, 0.85, 7.55, 5.05, xr: (0, 2000), yr: (0, 1000), xt: (0, 500, 1000, 1500, 2000), yt: (0, 200, 400, 600, 800, 1000),
       xl: [断裂位置（mm）], yl: [残余预应力（MPa）], fs: 7.2pt, yl-pos: (0.35, 2.9))
  // 试验点
  let pts = ((960, 720), (980, 690), (1000, 760), (1450, 560), (1480, 500), (1500, 520), (1950, 300), (1980, 280), (2000, 260))
  for (x, y) in pts {
    circle(m(x, y), radius: 0.07, fill: white, stroke: 0.7pt + ink)
  }
  // 拟合曲线（指数衰减）
  let fit = ()
  for i in range(40) {
    let x = i * 50
    fit.push((x, 860 * calc.exp(-x / 950) + 130))
  }
  curry(m, fit, col: red, th: 1.1pt)
  // 图例
  circle((5.6, 5.55), radius: 0.07, fill: white, stroke: 0.7pt + ink)
  content((5.72, 5.55), anchor: "west", text(size: 6.8pt, [试验值]))
  line((6.9, 5.55), (7.4, 5.55), stroke: 1.1pt + red)
  content((7.52, 5.55), anchor: "west", text(size: 6.8pt, [拟合值]))
})
