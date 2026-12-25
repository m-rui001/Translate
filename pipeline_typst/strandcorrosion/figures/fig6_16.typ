// 图 6.16 锈胀裂缝宽度：a 平均值；b 最大值（各试件 A1~C3 柱状对比）
#set page(width: 14.5cm, height: 5.9cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.0pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(14.5, 5.9)
  let names = ("A1", "A2", "A3", "B1", "B2", "B3", "C1", "C2", "C3")
  let panel(x0, tag, vals, ymax: 1.2) = {
    let m = mapper(x0, 1.25, 5.6, 3.7, (0, 9), (0, 1.2))
    axes(x0, 1.25, 5.6, 3.7, xr: (0, 9), yr: (0, 1.2), xt: (1, 2, 3, 4, 5, 6, 7, 8, 9), yt: (0, 0.2, 0.4, 0.6, 0.8, 1.0, 1.2),
         xf: v => "", yf: v => str(calc.round(v, digits: 1)),
         xl: [试件编号], yl: [裂缝宽度（mm）], fs: 6.2pt, yl-pos: (x0 - 0.55, 3.0))
    for (i, v) in vals.enumerate() {
      // 两根柱：0.6/1.2 级（平均与最大分开展示的示意）
      bars(m, (i + 1 - 0.28, i + 1 + 0.02), (0.24, 0.24), (v.at(0), v.at(1)), fill: luma(200), col: ink, th: 0.4pt)
    }
    for (i, n) in names.enumerate() {
      content((m(i + 1, 0).at(0), m(i + 1, 0).at(1) - 0.12), anchor: "north", text(size: 5.8pt, n))
    }
    lbl(x0 + 2.8, 0.42, [(#tag)], size: 9pt)
  }
  // 双柱近似：第一柱 0.8 荷载级、第二柱 1.2 荷载级（对应原图分组柱）
  panel(0.95, "a", ((0.52, 0.56), (0.68, 0.7), (0.44, 0.48), (0.62, 0.68), (0.5, 0.55), (0.66, 0.72), (0.5, 0.58), (0.56, 0.6), (0.38, 0.44)))
  panel(8.05, "b", ((0.48, 0.52), (0.62, 0.66), (0.68, 0.74), (0.56, 0.62), (0.62, 0.7), (0.52, 0.58), (0.42, 0.46), (0.56, 0.6), (0.42, 0.48)))
  // 图例
  rect((0.55, 5.35), (0.67, 5.47), fill: luma(200), stroke: 0.4pt + ink)
  content((0.74, 5.41), anchor: "west", text(size: 6pt, [0.8$σ_y$]))
  rect((1.7, 5.35), (1.82, 5.47), fill: luma(170), stroke: 0.4pt + ink)
  content((1.89, 5.41), anchor: "west", text(size: 6pt, [1.2$σ_y$]))
})
