// 图 2.9 蚀坑尺寸频率分布直方图：a 最大深度；b 最大宽度；c 深宽比
#set page(width: 15cm, height: 3.65cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.5pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 3.65)

  // ---------- (a) 最大深度分布 ----------
  let m = mapper(0.95, 0.85, 3.55, 2.15, (0, 3.3), (0, 25))
  axes(0.95, 0.85, 3.55, 2.15, xr: (0, 3.3), yr: (0, 25), xt: (0.3, 0.6, 0.9, 1.2, 1.5, 1.8, 2.1, 2.4, 2.7, 3), yt: (0, 5, 10, 15, 20, 25),
       xl: [最大深度 $H$（mm）], yl: [频率], fs: 6pt, yl-pos: (0.32, 1.92), xl-pos: (2.72, 0.52))
  // 柱：深度 0.15~3.15，步长 0.3
  let xs = range(10).map(i => 0.15 + i * 0.3)
  let hs = (22, 20, 14, 15, 10, 11, 8, 7, 6, 6)
  bars(m, xs, range(10).map(_ => 0.3), hs, fill: rgb("#4a90b8"))
  // 指数衰减拟合曲线
  let pts = range(41).map(i => {
    let x = 0.15 + i * 0.075
    (x, 23 * calc.exp(-0.75 * (x - 0.15)) + 3.5)
  })
  curry(m, pts, col: ink, th: 0.8pt)
  lbl(2.72, 0.16, [(a)], size: 9.5pt)

  // ---------- (b) 最大宽度分布 ----------
  let m2 = mapper(5.55, 0.85, 3.6, 2.15, (1.1, 4.6), (0, 20))
  axes(5.55, 0.85, 3.6, 2.15, xr: (1.1, 4.6), yr: (0, 20), xt: (1.25, 1.5, 1.75, 2, 2.25, 2.5, 2.75, 3, 3.25, 3.5, 3.75, 4, 4.25, 4.5),
       yt: (0, 4, 8, 12, 16, 20), xl: [最大宽度 $L$（mm）], yl: [频率], fs: 5.6pt, yl-pos: (4.95, 1.92), xl-pos: (7.35, 0.52))
  let xs2 = range(14).map(i => 1.25 + i * 0.25)
  let hs2 = (3, 5, 6, 7, 5, 16, 19.5, 7, 17, 13, 12, 8, 0, 0.8)
  bars(m2, xs2, range(14).map(_ => 0.25), hs2, fill: rgb("#4a90b8"))
  lbl(7.35, 0.16, [(b)], size: 9.5pt)

  // ---------- (c) 深宽比分布 + 右副轴 ----------
  let m3 = mapper(10.55, 0.85, 3.55, 2.15, (0.1, 1.42), (0, 30))
  axes(10.55, 0.85, 3.55, 2.15, xr: (0.1, 1.42), yr: (0, 30), xt: (0.15, 0.3, 0.45, 0.6, 0.75, 0.9, 1.05, 1.2, 1.35),
       yt: (0, 5, 10, 15, 20, 25, 30), xl: [深宽比 $H slash L$], yl: [频率], fs: 5.6pt, yl-pos: (9.98, 1.92), xl-pos: (12.32, 0.52))
  // 右侧副轴 0~1.8
  line((14.1, 0.85), (14.1, 3.0), stroke: 0.6pt + ink)
  for i in range(10) {
    let py = 0.85 + i * 0.235
    line((14.1, py), (14.1 + 0.06, py), stroke: 0.5pt + ink)
    content((14.18, py), anchor: "west", text(size: 5.2pt, str(calc.round(i * 0.2, digits: 1))))
  }
  let xs3 = range(9).map(i => 0.15 + i * 0.15)
  let hs3 = (8, 17, 27, 22, 15, 14, 3, 1, 2)
  bars(m3, xs3, range(9).map(_ => 0.15), hs3, fill: rgb("#4a90b8"))
  // 正态分布拟合曲线（对应副轴 0~1.8）
  let pts3 = range(51).map(i => {
    let x = 0.15 + i * (1.2 / 50)
    let z = (x - 0.56) / 0.27
    (x, 27.2 * calc.exp(-0.5 * z * z))
  })
  curry(m3, pts3, col: ink, th: 0.8pt)
  lbl(12.32, 0.16, [(c)], size: 9.5pt)
})
