// 图 5.6 黏结强度预测与试验结果对比：a 12.7 mm 钢绞线；b 15.2 mm 钢绞线
#set page(width: 15cm, height: 6.27cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 6.27)
  let panel(x0, tag, series) = {
    let m = mapper(x0, 0.95, 4.65, 4.6, (0, 10), (0, 10))
    axes(x0, 0.95, 4.65, 4.6, xr: (0, 10), yr: (0, 10), xt: (0, 2, 4, 6, 8, 10), yt: (0, 2, 4, 6, 8, 10),
         xl: [试验黏结强度（MPa）], yl: [预测黏结强度（MPa）], fs: 6.0pt, yl-pos: (x0 - 0.52, 3.25))
    // 1:1 线与 ±10% 线
    line(m(0, 0), m(10, 10), stroke: 1.0pt + ink)
    line(m(0, 0), m(9.1, 10), stroke: (paint: ink, thickness: 0.65pt, dash: "dashed"))
    line(m(0, 0), m(10, 9.1), stroke: (paint: ink, thickness: 0.65pt, dash: "dashed"))
    content((m(3.6, 4.3).at(0), m(3.6, 4.3).at(1)), text(size: 5.8pt)[+10%])
    content((m(6.0, 4.9).at(0), m(6.0, 4.9).at(1)), text(size: 5.8pt)[-10%])
    // 数据系列：各文献符号 + 蓝色/红/绿/紫
    let cols = (blue, red, green, purple, orange, teal, ink)
    let kinds = ("circle", "square", "tri", "diam", "cross", "sq", "circle")
    for (i, s) in series.enumerate() {
      let pts = s.at(1)
      for p in pts {
        let (x, y) = m(p.at(0), p.at(1))
        let col = cols.at(calc.rem(i, 7))
        if kinds.at(i) == "circle" { circle((x, y), radius: 0.045, fill: white, stroke: 0.65pt + col) }
        else if kinds.at(i) == "square" { rect((x - 0.04, y - 0.04), (x + 0.04, y + 0.04), fill: white, stroke: 0.65pt + col) }
        else if kinds.at(i) == "tri" { tri(x, y, s: 0.05, fill: white, stroke: 0.65pt + col) }
        else if kinds.at(i) == "diam" { diam(x, y, s: 0.05, fill: white, stroke: 0.65pt + col) }
        else if kinds.at(i) == "cross" { line((x - 0.04, y - 0.04), (x + 0.04, y + 0.04), stroke: 0.65pt + col); line((x - 0.04, y + 0.04), (x + 0.04, y - 0.04), stroke: 0.65pt + col) }
        else { sq(x, y, s: 0.08, fill: col, stroke: none) }
      }
    }
    // 图例
    let lx = x0 + 0.15
    let ly = 9.55
    for (i, s) in series.enumerate() {
      let col = cols.at(calc.rem(i, 7))
      sq(lx + 0.08, ly - i * 0.3, s: 0.07, fill: col, stroke: none)
      content((lx + 0.2, ly - i * 0.3), anchor: "west", text(size: 5.3pt, fill: ink, s.at(0)))
    }
    lbl(x0 + 2.32, 0.15, [(#tag)], size: 9pt)
  }
  panel(0.95, "a", (("Rehm B.", ((1.0, 1.2), (1.5, 1.7), (2.0, 2.1))), ("Untrauer R.", ((1.4, 1.3), (1.9, 1.8), (2.3, 2.4))), ("Lutz L.", ((2.5, 2.5), (3.0, 2.9), (3.5, 3.6))), ("Martin H.", ((3.4, 3.3), (4.0, 4.1))), ("Morris J.", ((2.0, 2.2), (2.6, 2.4))), ("Darwin D.", ((4.5, 4.5), (5.1, 5.0)))))
  panel(8.05, "b", (("Rehm B.", ((1.5, 1.7), (2.0, 2.2), (2.5, 2.6), (3.0, 2.8))), ("Untrauer R.", ((2.5, 2.3), (3.0, 3.2))), ("Lutz L.", ((3.5, 3.6), (4.2, 4.0))), ("Martin H.", ((4.0, 3.8), (4.6, 4.5))), ("Morris J.", ((5.0, 5.2), (5.8, 5.5))), ("Darwin D.", ((6.2, 6.4), (7.0, 7.1))), ("Shirai", ((2.2, 2.0), (3.2, 3.1)))))
})
