// 图 6.9 试验与预测预应力：a A 组（PA1~PA3）；b B 组（PB1~PB3）
#set page(width: 16.5cm, height: 11.6cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.0pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(16.5, 11.6)
  let pw = 4.2
  let ph = 2.5
  let x0s = (1.55, 6.75, 11.95)
  let cols = (red, blue, green)

  let row(y0, tags, pred, amp0) = {
    for i in range(3) {
      let x0 = x0s.at(i)
      let m = mapper(x0, y0, pw, ph, (0, 200), (0, 0.7))
      axes(x0, y0, pw, ph, xr: (0, 200), yr: (0, 0.7),
        xt: (0, 25, 50, 75, 100, 125, 150, 175, 200),
        yt: (0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7),
        xf: v => str(calc.round(v, digits: 0)),
        yf: v => str(calc.round(v, digits: 1)),
        xl: [梁长/cm], yl: [归一化预应力], fs: 5.8pt,
        yl-pos: (x0 - 0.46, y0 + ph / 2))
      let pts = ()
      for k in range(13) {
        let x = k * 200 / 12
        let y = (amp0 - i * 0.04) * calc.pow(calc.sin((x / 200) * calc.pi), 0.85) + 0.03
        pts.push((x, y))
      }
      curry(m, pts, col: cols.at(i), th: 0.95pt)
      marks(m, pts, col: ink, kind: "circle", r: 0.035, filled: true)
      // 单行图例（避免压住曲线）
      let ly = y0 + ph + 0.36
      circle((x0 + 0.85, ly), radius: 0.05, fill: ink, stroke: none)
      content((x0 + 0.98, ly), anchor: "west", text(size: 6.2pt)[试验 #tags.at(i)])
      line((x0 + 2.12, ly), (x0 + 2.48, ly), stroke: 0.95pt + cols.at(i))
      content((x0 + 2.58, ly), anchor: "west", text(size: 6.2pt, fill: cols.at(i))[预测 #pred.at(i)])
    }
  }

  row(8.0, ("PA1", "PA2", "PA3"), ("PA1", "PA2", "PA3"), 0.60)
  lbl(8.85, 6.98, [（a）A 组], size: 8.6pt)

  row(2.55, ("PB1", "PB2", "PB3"), ("PB1", "PB2", "PB3"), 0.58)
  lbl(8.85, 1.53, [（b）B 组], size: 8.6pt)
})
