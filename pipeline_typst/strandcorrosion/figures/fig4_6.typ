// 图 4.6 荷载—位移曲线：a 不同锈蚀率 S 系列试件；b 不同锈蚀率 R 系列试件
#set page(width: 15cm, height: 6.39cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.2pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 6.39)
  let xs = (0, 0.05, 0.1, 0.15, 0.2, 0.3, 0.4, 0.5, 0.65, 0.8, 1.0)
  let mk(x0, tag, series, ymax) = {
    let m = mapper(x0, 0.95, 5.75, 4.45, (0, 1.0), (0, ymax))
    axes(x0, 0.95, 5.75, 4.45, xr: (0, 1.0), yr: (0, ymax), xt: (0, 0.2, 0.4, 0.6, 0.8, 1.0), yt: (0, 20, 40, 60, 80, 100),
         xf: v => str(calc.round(v, digits: 1)), yl: [拔出力（kN）], xl: [滑移（mm）], fs: 6.4pt, yl-pos: (x0 - 0.58, 3.2))
    let cols = (ink, red, blue, green, orange, purple, teal, blue, red)
    let kinds = ("circle", "square", "tri", "diam", "circle", "square", "tri", "diam", "circle")
    for (i, s) in series.enumerate() {
      let (lim, shape) = s
      let pts = xs.map(x => (x, lim * (1 - calc.exp(-x / 0.16)) * (1 - 0.05 * x)))
      curry(m, pts, col: cols.at(i), th: 0.85pt)
    }
    // 图例
    for (i, s) in series.enumerate() {
      let (lim, lab) = s
      line((x0 + 3.55, 4.35 - i * 0.26), (x0 + 4.0, 4.35 - i * 0.26), stroke: 0.85pt + cols.at(i))
      content((x0 + 4.06, 4.35 - i * 0.26), anchor: "west", text(size: 5.8pt, lab))
    }
    lbl(x0 + 2.87, 0.1, [(#tag)], size: 9.5pt)
  }
  let S = ((82, "0"), (78, "2.97%"), (74, "3.17%"), (70, "3.57%"), (66, "4.76%"), (62, "5.25%"))
  let R = ((84, "0"), (79, "6.47%"), (75, "6.50%"), (72, "7.54%"), (68, "8.12%"), (64, "9.24%"))
  mk(0.95, "a", S, 100)
  mk(8.15, "b", R, 100)
})
