// 图 4.18 拉拔力—滑移曲线：a S 系列（0~5.25%）；b R 系列（0~9.24%）
#set page(width: 15cm, height: 6.6cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 6.6)
  let xs = (0, 0.03, 0.07, 0.12, 0.2, 0.3, 0.42, 0.55, 0.7, 0.85, 1.0)
  let panel(x0, tag, curves) = {
    let m = mapper(x0, 1.0, 5.95, 4.3, (0, 1.0), (0, 100))
    axes(x0, 1.0, 5.95, 4.3, xr: (0, 1.0), yr: (0, 100), xt: (0, 0.2, 0.4, 0.6, 0.8, 1.0), yt: (0, 20, 40, 60, 80, 100),
         xf: v => str(calc.round(v, digits: 1)), xl: [滑移（mm）], yl: [拔出力（kN）], fs: 6.4pt, yl-pos: (x0 - 0.58, 3.15))
    let cols = (ink, red, blue, green, orange, purple, teal)
    for (i, c) in curves.enumerate() {
      let (rate, lim) = c
      let pts = xs.map(x => (x, lim * (1 - calc.exp(-x / (0.13 + i * 0.02)))))
      curry(m, pts, col: cols.at(i), th: 0.9pt)
      // 锈蚀率标注
      content((m(0.52 + i * 0.04, lim * 0.92).at(0), m(0.52 + i * 0.04, lim * 0.92).at(1)), anchor: "west", text(size: 6pt, fill: cols.at(i), rate))
    }
    lbl(x0 + 2.97, 0.2, [(#tag)], size: 9.5pt)
  }
  panel(0.95, "a", (("0", 84), ("2.97%", 79), ("3.17%", 76), ("3.57%", 73), ("4.76%", 68), ("5.25%", 64)))
  panel(8.05, "b", (("0", 84), ("6.47%", 76), ("6.50%", 74), ("7.54%", 70), ("8.12%", 66), ("9.24%", 61)))
})
