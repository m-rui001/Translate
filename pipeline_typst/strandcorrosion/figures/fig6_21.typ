// 图 6.21 材料参数对钢绞线锈蚀后传递长度的影响：a 泊松比；b 混凝土弹性模量
#set page(width: 15cm, height: 7.0cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.2pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 7.0)

  // ---------- (a) 泊松比的影响 ----------
  let m1 = mapper(1.0, 1.1, 5.75, 4.75, (0, 100), (0, 2.5))
  axes(1.0, 1.1, 5.75, 4.75, xr: (0, 100), yr: (0, 2.5), xt: (0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100), yt: (0, 0.5, 1.0, 1.5, 2.0, 2.5),
       xf: v => str(calc.round(v, digits: 0)), yf: v => str(calc.round(v, digits: 1)),
       xl: [腐蚀损失（%）], yl: [归一化传递长度], fs: 6.4pt, yl-pos: (0.42, 3.4))
  let curves1 = ((3.4, 0.7, [$ν_p = 0.2$], red), (2.7, 0.58, [$ν_p = 0.3$], green), (2.05, 0.46, [$ν_p = 0.4$], blue))
  for (base, slope, lab, col) in curves1 {
    let pts = ()
    for i in range(51) {
      let x = i * 2
      let y = base - slope * calc.ln(1 + x / 8) * (1 - x / 260)
      pts.push((x, calc.max(0.3, y)))
    }
    curry(m1, pts, col: col, th: 1.0pt)
    content((m1(13, base - 0.15).at(0), m1(13, base - 0.15).at(1)), anchor: "west", text(size: 6.2pt, fill: col, lab))
  }
  lbl(3.87, 0.25, [（a）钢绞线泊松比], size: 7.4pt)

  // ---------- (b) 混凝土弹性模量的影响 ----------
  let m2 = mapper(8.15, 1.1, 5.75, 4.75, (0, 100), (0, 2.0))
  axes(8.15, 1.1, 5.75, 4.75, xr: (0, 100), yr: (0, 2.0), xt: (0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100), yt: (0, 0.5, 1.0, 1.5, 2.0),
       xf: v => str(calc.round(v, digits: 0)), yf: v => str(calc.round(v, digits: 1)),
       xl: [腐蚀损失（%）], yl: [归一化传递长度], fs: 6.4pt, yl-pos: (7.58, 3.4))
  let curves2 = ((1.52, 0.35, [$3.0×10^4$], blue), (1.36, 0.32, [$3.25×10^4$], red), (1.2, 0.28, [$3.45×10^4$], ink))
  for (base, slope, lab, col) in curves2 {
    let pts = ()
    for i in range(51) {
      let x = i * 2
      let y = base + slope * calc.ln(1 + x / 10) - 0.0008 * x
      pts.push((x, calc.min(1.98, y)))
    }
    curry(m2, pts, col: col, th: 1.0pt)
    let ylab = if col == blue { 1.72 } else if col == red { 1.45 } else { 1.15 }
    content((m2(45, ylab).at(0), m2(45, ylab).at(1)), anchor: "west", text(size: 6.2pt, fill: col, lab))
  }
  lbl(11.0, 0.25, [（b）混凝土弹性模量], size: 7.4pt)
})
