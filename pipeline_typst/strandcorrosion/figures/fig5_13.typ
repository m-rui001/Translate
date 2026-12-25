// 图 5.13 箍筋延缓黏结退化的作用（归一化黏结强度随腐蚀损失变化）
#set page(width: 10.2cm, height: 8.2cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(10.2, 8.2)
  let m = mapper(1.25, 1.0, 8.25, 6.3, (0, 30), (0, 1.2))
  axes(1.25, 1.0, 8.25, 6.3, xr: (0, 30), yr: (0, 1.2), xt: (0, 5, 10, 15, 20, 25, 30), yt: (0, 0.2, 0.4, 0.6, 0.8, 1.0, 1.2),
       xf: v => str(calc.round(v, digits: 0)), yf: v => str(calc.round(v, digits: 1)),
       xl: [腐蚀损失（%）], yl: [归一化黏结强度], fs: 7.4pt, yl-pos: (0.5, 4.15))
  // 曲线（由原图趋势：箍筋约束下退化较慢）
  let plain = ((0, 1.0), (2, 0.93), (4, 0.8), (6, 0.65), (8, 0.52), (10, 0.43), (13, 0.32), (16, 0.25), (20, 0.2), (25, 0.17), (30, 0.14))
  let stirr = ((0, 1.0), (2, 0.97), (4, 0.9), (6, 0.82), (8, 0.73), (10, 0.65), (13, 0.54), (16, 0.45), (20, 0.38), (25, 0.32), (30, 0.27))
  curry(m, plain, col: ink, th: 1.1pt, dash: "dashed")
  curry(m, stirr, col: red, th: 1.2pt)
  // 数据点
  marks(m, ((3, 0.97), (5, 0.88), (7, 0.72), (9, 0.61), (12, 0.47), (15, 0.37), (19, 0.28), (24, 0.23)), col: red, kind: "circle", r: 0.06, filled: false)
  marks(m, ((3, 0.91), (5, 0.8), (7, 0.63), (9, 0.51), (12, 0.38), (15, 0.29), (19, 0.22), (24, 0.18)), col: ink, kind: "square", r: 0.055, filled: false)
  // 图例
  line((5.4, 7.6), (6.2, 7.6), stroke: 1.2pt + red)
  content((6.3, 7.6), anchor: "west", text(size: 7.2pt)[有箍筋])
  line((5.4, 7.25), (6.2, 7.25), stroke: (paint: ink, thickness: 1.1pt, dash: "dashed"))
  content((6.3, 7.25), anchor: "west", text(size: 7.2pt)[无箍筋])
})
