// 图 6.20 材料参数对膨胀压力的影响：a 钢绞线泊松比；b 混凝土弹性模量
#set page(width: 15cm, height: 7.4cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.2pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 7.4)

  // ---------- (a) 泊松比沿传递长度方向对膨胀压力的影响 ----------
  let m1 = mapper(0.95, 1.15, 5.8, 5.1, (0, 1.0), (0, 80))
  axes(0.95, 1.15, 5.8, 5.1, xr: (0, 1.0), yr: (0, 80), xt: (0, 0.2, 0.4, 0.6, 0.8, 1.0), yt: (0, 10, 20, 30, 40, 50, 60, 70, 80),
       xf: v => str(calc.round(v, digits: 1)), xl: [传递长度方向归一化距离], yl: [膨胀压力（MPa）], fs: 6.4pt, yl-pos: (0.42, 3.7))
  let curves1 = ((40, 2.2, [$ν_p = 0.2$], blue), (30, 1.9, [$ν_p = 0.3$], red), (20, 1.5, [$ν_p = 0.4$], green))
  for (lim, k, lab, col) in curves1 {
    let pts = ()
    for i in range(31) {
      let x = i / 30
      pts.push((x, lim * calc.exp(-x / (0.18 + k * 0.12)) + (lim * 0.08) * (1 - x)))
    }
    curry(m1, pts, col: col, th: 1.0pt)
    content((m1(0.45, lim * 0.55).at(0), m1(0.45, lim * 0.55).at(1)), anchor: "west", text(size: 6.4pt, fill: col, lab))
  }
  lbl(3.85, 0.25, [（a）泊松比], size: 8pt)

  // ---------- (b) 混凝土弹性模量 ----------
  let m2 = mapper(8.1, 1.15, 5.8, 5.1, (0, 1.0), (0, 40))
  axes(8.1, 1.15, 5.8, 5.1, xr: (0, 1.0), yr: (0, 40), xt: (0, 0.2, 0.4, 0.6, 0.8, 1.0), yt: (0, 5, 10, 15, 20, 25, 30, 35, 40),
       xf: v => str(calc.round(v, digits: 1)), xl: [传递长度方向归一化距离], yl: [膨胀压力（MPa）], fs: 6.4pt, yl-pos: (7.55, 3.7))
  let curves2 = ((30, 2.2, [$3.0×10^4$], ink), (20, 1.9, [$3.25×10^4$], red), (13, 1.5, [$3.45×10^4$], blue))
  for (lim, k, lab, col) in curves2 {
    let pts = ()
    for i in range(31) {
      let x = i / 30
      pts.push((x, lim * calc.exp(-x / (0.16 + k * 0.1)) + (lim * 0.25) * (1 - calc.exp(-x / 0.4))))
    }
    curry(m2, pts, col: col, th: 1.0pt)
    content((m2(0.5, lim * 0.6).at(0), m2(0.5, lim * 0.6).at(1)), anchor: "west", text(size: 6.4pt, fill: col, lab))
  }
  lbl(11.0, 0.25, [（b）混凝土弹性模量], size: 8pt)
  // 图例
  let lx = 5.1
  let ly = 6.4
  line((lx, ly), (lx + 0.5, ly), stroke: 1.0pt + blue)
  content((lx + 0.58, ly), anchor: "west", text(size: 6.2pt, [$ν_p = 0.2$]))
  line((lx, ly - 0.28), (lx + 0.5, ly - 0.28), stroke: 1.0pt + red)
  content((lx + 0.58, ly - 0.28), anchor: "west", text(size: 6.2pt, [$ν_p = 0.3$]))
  line((lx, ly - 0.56), (lx + 0.5, ly - 0.56), stroke: 1.0pt + green)
  content((lx + 0.58, ly - 0.56), anchor: "west", text(size: 6.2pt, [$ν_p = 0.4$]))
})
