// 图 5.14 混凝土抗拉强度对黏结强度演化的影响（不同 f_ct 曲线族）
#set page(width: 10.2cm, height: 7.9cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(10.2, 7.9)
  let m = mapper(1.25, 1.0, 8.2, 6.05, (0, 30), (0, 1.2))
  axes(1.25, 1.0, 8.2, 6.05, xr: (0, 30), yr: (0, 1.2), xt: (0, 5, 10, 15, 20, 25, 30), yt: (0, 0.2, 0.4, 0.6, 0.8, 1.0, 1.2),
       xf: v => str(calc.round(v, digits: 0)), yf: v => str(calc.round(v, digits: 1)),
       xl: [腐蚀损失（%）], yl: [归一化黏结强度], fs: 7.4pt, yl-pos: (0.5, 4.05))
  let cols = (blue, red, green, orange, ink)
  let labels = ([$f_("ct") = 2.0$ MPa], [$f_("ct") = 2.5$ MPa], [$f_("ct") = 3.0$ MPa], [$f_("ct") = 3.5$ MPa], [$f_("ct") = 4.0$ MPa])
  let f = (0.42, 0.46, 0.50, 0.54, 0.58)
  for i in range(5) {
    let r = f.at(i)
    let pts = ()
    for k in range(31) {
      let x = k
      let y = if x < 3 { 1.0 } else { calc.max(0.05, 1 - calc.pow((x - 3) / (26 * (0.85 + r * 0.3)), 1.35)) }
      pts.push((x, y))
    }
    curry(m, pts, col: cols.at(i), th: 1.0pt)
    let yy = 5.9 - i * 0.32
    line((6.0, yy), (6.5, yy), stroke: 1.0pt + cols.at(i))
    content((6.6, yy), anchor: "west", text(size: 7pt, fill: cols.at(i), labels.at(i)))
  }
})
