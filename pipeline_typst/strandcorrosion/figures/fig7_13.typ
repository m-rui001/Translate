// 图 7.13 断裂钢绞线的二次传递长度与残余预应力（双纵轴关系图）
#set page(width: 10.0cm, height: 6.6cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.2pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(10.0, 6.6)
  let m = mapper(1.15, 0.9, 8.0, 5.15, (0, 2000), (0, 3.0))
  axes(1.15, 0.9, 8.0, 5.15, xr: (0, 2000), yr: (0, 3.0), xt: (0, 500, 1000, 1500, 2000), yt: (0, 0.5, 1.0, 1.5, 2.0, 2.5, 3.0),
       xf: v => str(calc.round(v, digits: 0)), yf: v => str(calc.round(v, digits: 1)),
       xl: [断裂位置（mm）], yl: [二次传递长度（m）], fs: 6.8pt, yl-pos: (0.3, 2.95))
  // 右纵轴：残余预应力（MPa）
  let rx = 8.0 + 1.15
  line((rx, m(0, 0).at(1)), (rx, m(0, 3.0).at(1)), stroke: 0.6pt + ink)
  for v in (0, 200, 400, 600, 800) {
    let yy = m(0, v / 400).at(1)
    line((rx, yy), (rx + 0.06, yy), stroke: 0.5pt + ink)
    content((rx + 0.1, yy), anchor: "west", text(size: 6.2pt, str(v)))
  }
  content((rx + 0.75, (m(0, 0).at(1) + m(0, 3.0).at(1)) / 2), anchor: "center", text(size: 6.8pt, trot([残余预应力（MPa）])))
  // 左轴：二次传递长度
  let pts1 = ((300, 1.2), (500, 1.55), (800, 1.9), (1000, 2.2), (1200, 2.4), (1500, 2.1), (1800, 1.55), (1950, 1.25))
  for (x, y) in pts1 { circle(m(x, y), radius: 0.06, fill: white, stroke: 0.8pt + red) }
  curry(m, ((200, 1.1), (500, 1.55), (900, 2.0), (1200, 2.45), (1500, 2.15), (2000, 1.15)), col: red, th: 0.95pt)
  // 残余预应力（右轴）
  let rpts = ((300, 730), (500, 690), (800, 630), (1000, 590), (1200, 540), (1500, 450), (1800, 340), (1950, 300))
  for (x, v) in rpts {
    let yy = m(0, v / 400).at(1)
    let (px, _) = m(x, 0)
    tri(px, yy, s: 0.08, fill: white, stroke: 0.8pt + blue)
  }
  curry(m, ((200, 750 / 400), (500, 690 / 400), (900, 620 / 400), (1200, 540 / 400), (1500, 450 / 400), (2000, 270 / 400)), col: blue, th: 0.95pt)
  // 图例
  circle((5.4, 6.0), radius: 0.06, fill: white, stroke: 0.8pt + red)
  content((5.55, 6.0), anchor: "west", text(size: 6.2pt, [二次传递长度]))
  tri(7.2, 6.0, s: 0.08, fill: white, stroke: 0.8pt + blue)
  content((7.38, 6.0), anchor: "west", text(size: 6.2pt, [残余预应力]))
})
