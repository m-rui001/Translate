// 图 4.19 自由端拉拔力—滑移曲线（不同锈蚀率 S 系列试件）
#set page(width: 11cm, height: 8.36cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(11, 8.36)
  let m = mapper(1.2, 1.0, 8.9, 6.25, (0, 1.0), (0, 100))
  axes(1.2, 1.0, 8.9, 6.25, xr: (0, 1.0), yr: (0, 100), xt: (0, 0.2, 0.4, 0.6, 0.8, 1.0), yt: (0, 20, 40, 60, 80, 100),
       xf: v => str(calc.round(v, digits: 1)), xl: [滑移（mm）], yl: [拔出力（kN）], fs: 7.2pt, yl-pos: (0.45, 4.1))
  let xs = (0, 0.02, 0.05, 0.09, 0.15, 0.22, 0.32, 0.44, 0.58, 0.74, 0.92)
  // 曲线 + 锈蚀率引线标注
  let curves = (
    (("4.76%", 82, 0.12), (0.12, 0.42)),
    (("5.25%", 74, 0.16), (0.2, 0.46)),
    (("3.17%", 86, 0.14), (0.27, 0.66)),
    (("3.57%", 84, 0.17), (0.36, 0.55)),
    (("2.97%", 81, 0.2), (0.45, 0.52)),
    (("0", 80, 0.24), (0.75, 0.55)),
  )
  for (i, c) in curves.enumerate() {
    let (lab, lim, k) = c.at(0)
    let (ax, ay) = (m(0.9, lim * 0.78).at(0), 0.3)
    let pts = xs.map(x => (x, lim * (1 - calc.exp(-x / k))))
    curry(m, pts, col: ink, th: 0.85pt)
    let (tx, ty) = c.at(1)
    let (px, py) = m(tx, ty)
    lbl(px, py + 0.38, lab, size: 7.4pt)
    arrow((px, py + 0.28), (px + 0.6, py - 0.05), th: 0.55pt)
  }
  // 自由端框注
  rect((m(0.45, 12).at(0), 1.25), (m(0.72, 12).at(0), 1.75), fill: white, stroke: 0.6pt + ink)
  lbl(m(0.585, 12).at(0), 1.5, [自由端], size: 8pt)
})
