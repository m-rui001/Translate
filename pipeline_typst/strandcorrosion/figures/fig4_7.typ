// 图 4.7 拉拔力—滑移曲线：a S-0；b S-5；c R-0；d R-4（不同锈蚀率，加载端与自由端）
#set page(width: 15cm, height: 11.5cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 11.5)
  let xs = (0, 0.03, 0.07, 0.12, 0.2, 0.32, 0.45, 0.6, 0.8, 1.0)
  let panel(x0, y0, tag, curves, note) = {
    let m = mapper(x0, y0, 6.15, 4.55, (0, 1.0), (0, 100))
    axes(x0, y0, 6.15, 4.55, xr: (0, 1.0), yr: (0, 100), xt: (0, 0.2, 0.4, 0.6, 0.8, 1.0), yt: (0, 20, 40, 60, 80, 100),
         xf: v => str(calc.round(v, digits: 1)), xl: [滑移（mm）], yl: [拔出力（kN）], fs: 6.4pt, yl-pos: (x0 - 0.58, y0 + 2.3))
    let cols = (ink, red, blue, green, orange, purple, teal)
    for (i, c) in curves.enumerate() {
      let (lim, k, lab) = c
      let pts = xs.map(x => (x, lim * (1 - calc.exp(-x / k))))
      curry(m, pts, col: cols.at(i), th: 0.9pt)
    }
    // 曲线标签（右侧）
    for (i, c) in curves.enumerate() {
      let (lim, k, lab) = c
      content((x0 + 5.25, y0 + 0.7 + i * 0.3), anchor: "west", text(size: 6.0pt, fill: cols.at(i), lab))
    }
    if note != none {
      rect((x0 + 3.15, y0 + 0.25), (x0 + 4.7, y0 + 0.72), stroke: 0.6pt + ink, fill: white)
      lbl(x0 + 3.93, y0 + 0.48, note, size: 7.4pt, weight: "bold")
    }
    lbl(x0 + 3.07, y0 - 0.62, [(#tag)], size: 9.5pt)
  }
  let cr(lims) = lims.map((l, i) => (l, 0.16 + i * 0.025, "0"))
  // a S-0：0, 2.97, 3.17, 3.57, 4.76, 5.25%
  panel(0.95, 6.55, "a", ((88, 0.14, "0"), (83, 0.16, "2.97%"), (81, 0.17, "3.17%"), (79, 0.18, "3.57%"), (73, 0.2, "4.76%"), (69, 0.22, "5.25%")), [加载端])
  panel(8.1, 6.55, "b", ((86, 0.15, "0"), (81, 0.17, "3.57%"), (78, 0.19, "4.76%"), (72, 0.21, "5.25%")), [加载端])
  panel(0.95, 0.95, "c", ((87, 0.14, "0"), (82, 0.16, "6.47%"), (80, 0.17, "6.50%"), (76, 0.19, "7.54%"), (71, 0.21, "8.12%"), (67, 0.23, "9.24%")), [加载端])
  panel(8.1, 0.95, "d", ((85, 0.15, "0"), (79, 0.17, "6.47%"), (75, 0.19, "8.12%"), (70, 0.22, "9.24%")), [加载端])
})
