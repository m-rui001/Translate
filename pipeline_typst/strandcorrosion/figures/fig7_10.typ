// 图 7.10 数值应变与二次传递长度：(a) 应变分布 (b) 二次传递长度
#set page(width: 15cm, height: 7.4cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.0pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 7.4)

  // ---------- (a) 数值应变 ----------
  let m1 = mapper(1.0, 1.05, 6.4, 4.95, (0, 2000), (0, 9000))
  axes(1.0, 1.05, 6.4, 4.95, xr: (0, 2000), yr: (0, 9000), xt: (0, 500, 1000, 1500, 2000), yt: (0, 3000, 6000, 9000),
       xl: [距离（mm）], yl: [应变（$μ ε$）], fs: 6.6pt, yl-pos: (0.28, 2.9))
  let cols = (red, blue, green, orange)
  for i in range(4) {
    let base = 8200 - i * 1500
    let pts = ()
    for k in range(31) {
      let x = k * 2000 / 30
      let y = base * (1 - 0.72 * calc.pow(x / 2000, 1.6))
      pts.push((x, y))
    }
    curry(m1, pts, col: cols.at(i), th: 0.95pt)
  }
  lbl(2.1, 4.15, [初始应变], size: 6pt)
  lbl(3.4, 2.45, [断裂后], size: 6pt)
  lbl(3.8, 0.2, [(a) 数值应变分布], size: 8.4pt)

  // ---------- (b) 二次传递长度 ----------
  let m2 = mapper(8.9, 1.05, 5.8, 4.95, (0, 2000), (0, 3.0))
  axes(8.9, 1.05, 5.8, 4.95, xr: (0, 2000), yr: (0, 3.0), xt: (0, 500, 1000, 1500, 2000), yt: (0, 0.5, 1.0, 1.5, 2.0, 2.5, 3.0),
       xf: v => str(calc.round(v, digits: 0)), yf: v => str(calc.round(v, digits: 1)),
       xl: [断裂位置（mm）], yl: [二次传递长度（m）], fs: 6.4pt, yl-pos: (8.1, 2.9))
  let pts2 = ((300, 1.2), (500, 1.5), (800, 1.9), (1000, 2.2), (1200, 2.45), (1500, 2.15), (1800, 1.55), (1950, 1.25))
  for (x, y) in pts2 { circle(m2(x, y), radius: 0.06, fill: white, stroke: 0.75pt + red) }
  let fit2 = ()
  for k in range(31) {
    let x = k * 2000 / 30
    let y = 0.9 + 1.6 * calc.sin(calc.pi * calc.min(1, x / 1400) / 2) - 0.55 * calc.max(0, (x - 1400) / 600)
    fit2.push((x, calc.max(0.4, y)))
  }
  curry(m2, fit2, col: blue, th: 1.0pt)
  lbl(11.8, 0.2, [(b) 二次传递长度], size: 8.4pt)
})
