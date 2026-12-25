// 图 3.29 不同锈蚀长度 LD 下裂缝宽度—腐蚀损失曲线
#set page(width: 10.5cm, height: 8.6cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(10.5, 8.6)
  let m = mapper(1.2, 1.0, 8.85, 6.85, (0, 3), (0, 0.6))
  axes(1.2, 1.0, 8.85, 6.85, xr: (0, 3), yr: (0, 0.6), xt: (0, 0.5, 1, 1.5, 2, 2.5, 3), yt: (0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6),
       xf: v => str(calc.round(v, digits: 1)), yf: v => str(calc.round(v, digits: 1)),
       xl: [腐蚀损失（%）], yl: [裂缝宽度（mm）], fs: 7.2pt, yl-pos: (0.48, 4.45))

  // 6 条曲线：LD=12D~16D（自下而上），采用原图数据点间距
  let xs = (0.0, 0.15, 0.3, 0.45, 0.6, 0.75, 0.9, 1.05, 1.2, 1.35, 1.5, 1.65, 1.8, 1.95, 2.1, 2.25, 2.4, 2.55, 2.7, 2.85, 3.0)
  let mk(scale, pw, offset) = xs.map(x => (x, offset + scale * calc.pow(x / 3, pw)))
  let curves = (
    (mk(0.30, 1.65, 0.0), rgb("#9a7a1a"), "x"),
    (mk(0.35, 1.7, 0.0), teal, "tri"),
    (mk(0.41, 1.75, 0.0), blue, "sq"),
    (mk(0.465, 1.8, 0.0), red, "diam"),
    (mk(0.52, 1.85, 0.0), ink, "circle"),
  )
  for c in curves {
    let (pts, col, kind) = c
    curry(m, pts, col: col, th: 0.95pt)
    for p in pts {
      let (x, y) = m(p.at(0), p.at(1))
      if kind == "x" { line((x - 0.045, y - 0.045), (x + 0.045, y + 0.045), stroke: 0.7pt + col); line((x - 0.045, y + 0.045), (x + 0.045, y - 0.045), stroke: 0.7pt + col) }
      else if kind == "tri" { tri(x, y, s: 0.055, fill: white, stroke: 0.75pt + col) }
      else if kind == "sq" { rect((x - 0.045, y - 0.045), (x + 0.045, y + 0.045), fill: white, stroke: 0.75pt + col) }
      else if kind == "diam" { diam(x, y, s: 0.055, fill: white, stroke: 0.75pt + col) }
      else if kind == "circle" { circle((x, y), radius: 0.055, fill: white, stroke: 0.75pt + col) }
    }
  }
  // 标注（LD=12D~16D，自下而上）
  let lab(x, y, txt, col, ax, ay) = {
    lbl(x, y, txt, size: 7.6pt)
    arrow((ax, ay), (x + 0.05, y - 0.16), col: col, th: 0.6pt)
  }
  lab(1.45, 3.05, [$L_D = 12D$], blue, 1.65, 2.65)
  lab(3.35, 4.25, [$L_D = 13D$], red, 3.35, 3.85)
  lab(5.05, 5.15, [$L_D = 14D$], blue, 4.95, 4.7)
  lab(6.7, 5.75, [$L_D = 15D$], green, 6.6, 5.35)
  lab(8.35, 6.85, [$L_D = 16D$], ink, 8.15, 6.35)
})
