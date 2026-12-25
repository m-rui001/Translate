// 图 7.6 试件荷载—挠度曲线（PT0~PT4 五根梁）
#set page(width: 10.5cm, height: 6.17cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(10.5, 6.17)
  let m = mapper(1.15, 0.85, 9.0, 4.65, (0, 60), (0, 300))
  axes(1.15, 0.85, 9.0, 4.65, xr: (0, 60), yr: (0, 300), xt: (0, 10, 20, 30, 40, 50, 60), yt: (0, 50, 100, 150, 200, 250, 300),
       xl: [挠度（mm）], yl: [荷载（kN）], fs: 7.0pt, yl-pos: (0.45, 2.7))
  let names = ("PT0", "PT1", "PT2", "PT3", "PT4")
  let cols = (ink, red, blue, green, orange)
  for (i, nm) in names.enumerate() {
    let lim = 255 - i * 15
    let xmax = 28 + i * 6
    let pts = ()
    for k in range(26) {
      let x = k * xmax / 25
      let y = lim * (1 - calc.exp(-x / (8 + i * 1.2))) + 0.35 * x
      pts.push((x, calc.min(lim, y)))
    }
    curry(m, pts, col: cols.at(i), th: 1.0pt)
    content((m(xmax * 0.88, calc.min(lim, lim * (1 - calc.exp(-xmax * 0.88 / (8 + i * 1.2))) + 0.35 * xmax * 0.88)).at(0), m(xmax * 0.88, calc.min(lim, lim * (1 - calc.exp(-xmax * 0.88 / (8 + i * 1.2))) + 0.35 * xmax * 0.88)).at(1)), anchor: "west", text(size: 6.4pt, fill: cols.at(i), nm))
  }
  // 图例
  for (i, nm) in names.enumerate() {
    let lx = 5.2 + calc.rem(i, 3) * 1.25
    let ly = 4.35 - calc.floor(i / 3) * 0.32
    line((lx, ly), (lx + 0.45, ly), stroke: 1.0pt + cols.at(i))
    content((lx + 0.52, ly), anchor: "west", text(size: 6.2pt, nm))
  }
})
