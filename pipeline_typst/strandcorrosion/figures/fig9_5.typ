// 图 9.5 不同条件下的荷载—变形响应：(a) PD8 ~ (h) PD2
#set page(width: 15.0cm, height: 7.6cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.2pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 7.6)
  let names = ("PD8", "PD3", "PD4", "PD7", "PD6", "PD5", "PD1", "PD2")
  let tags = ("a", "b", "c", "d", "e", "f", "g", "h")
  let maxL = (118, 112, 116, 88, 84, 68, 46, 33)
  for (i, nm) in names.enumerate() {
    let col = calc.rem(i, 4)
    let row = calc.floor(i / 4)
    let x0 = 1.0 + col * 3.55
    let y0 = 4.0 - row * 3.2
    let m = mapper(x0, y0, 2.85, 2.0, (0, 30), (0, 120))
    axes(x0, y0, 2.85, 2.0, xr: (0, 30), yr: (0, 120), xt: (0, 10, 20, 30), yt: (0, 40, 80, 120),
         xf: v => str(calc.round(v, digits: 0)), yf: v => str(calc.round(v, digits: 0)), fs: 4.8pt,
         xl: [位移（mm）], yl: [荷载（kN）], yl-pos: (x0 - 0.62, y0 + 1.0))
    let lim = maxL.at(i)
    let pts = ()
    for k in range(31) {
      let x = k * 30 / 30
      let y = lim * (1 - calc.exp(-x / 6.0)) / (1 - calc.exp(-30 / 6.0)) * (1 + 0.12 * calc.sin(x / 3))
      pts.push((x, calc.min(lim, y)))
    }
    curry(m, pts, col: red, th: 0.8pt)
    // 第二条（不同黏结/滑移条件）
    let pts2 = ()
    for k in range(31) {
      let x = k * 27 / 30
      let y = lim * 0.82 * (1 - calc.exp(-x / 8.0)) / (1 - calc.exp(-27 / 8.0))
      pts2.push((x, y))
    }
    curry(m, pts2, col: blue, th: 0.7pt, dash: "dashed")
    lbl(x0 + 1.42, y0 + 2.28, [(#tags.at(i)) #nm], size: 6.2pt)
  }
})
