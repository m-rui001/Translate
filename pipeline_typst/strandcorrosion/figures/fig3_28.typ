// 图 3.28 不同锈蚀长度 LD 下平均锈胀压力—腐蚀损失曲线（A 为起裂点，B 为压力峰值）
#set page(width: 10.5cm, height: 7.76cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(10.5, 7.76)
  let m = mapper(1.35, 1.0, 8.55, 6.15, (0, 0.5), (0, 2.0))
  axes(1.35, 1.0, 8.55, 6.15, xr: (0, 0.5), yr: (0, 2.0), xt: (0, 0.1, 0.2, 0.3, 0.4, 0.5), yt: (0, 0.5, 1, 1.5, 2),
       xf: v => str(calc.round(v, digits: 1)), yf: v => if v == 0 { "0" } else if v == 1 { "1" } else if v == 2 { "2" } else { str(calc.round(v, digits: 1)) },
       xl: [腐蚀损失（%）], yl: [平均锈胀压力（MPa）], fs: 7.2pt, yl-pos: (0.5, 4.0))

  // 各 LD 曲线：起始 0，在约 0.03% 开始起跳，之后达到峰值再下降
  let curve(pts, col, marker) = {
    curry(m, pts, col: col, th: 1.0pt)
    for p in pts {
      let (x, y) = m(p.at(0), p.at(1))
      if marker == "tri" { tri(x, y, s: 0.055, fill: white, stroke: 0.75pt + col) }
      else if marker == "sq" { rect((x - 0.045, y - 0.045), (x + 0.045, y + 0.045), fill: white, stroke: 0.75pt + col) }
      else if marker == "dia" { diam(x, y, s: 0.055, fill: white, stroke: 0.75pt + col) }
      else if marker == "o" { circle((x, y), radius: 0.05, fill: white, stroke: 0.75pt + col) }
    }
  }
  // 构造带平台/峰值的曲线数据
  let mk(scale, off) = {
    let pts = ()
    for i in range(29) {
      let x = i * 0.015
      let y = if x < 0.032 { 0 }
        else if x < 0.09 { scale * (0.55 + 0.45 * calc.sin((x - 0.032) / 0.058 * calc.pi / 2)) }
        else if x < 0.18 { scale * (0.98 - 0.05 * calc.sin((x - 0.09) / 0.09 * calc.pi)) }
        else { scale * calc.max(0, 1 - (x - 0.18) * off) }
      pts.push((x, y))
    }
    pts
  }
  // LD=12D（黄，峰值~1.55，峰在 0.24）
  let c12 = ()
  for i in range(31) {
    let x = i * 0.015
    let y = if x < 0.032 { 0 } else if x < 0.24 { 1.55 * (1 - calc.exp(-(x - 0.032) / 0.07)) } else { 1.55 - 0.9 * (x - 0.24) }
    if y > 0 { c12.push((x, y)) }
  }
  let c13 = ()
  for i in range(31) {
    let x = i * 0.015
    let y = if x < 0.032 { 0 } else if x < 0.22 { 1.22 * (1 - calc.exp(-(x - 0.032) / 0.065)) } else { 1.22 - 1.05 * (x - 0.22) }
    if y > 0 { c13.push((x, y)) }
  }
  let c14 = ()
  for i in range(31) {
    let x = i * 0.015
    let y = if x < 0.032 { 0 } else if x < 0.21 { 1.02 * (1 - calc.exp(-(x - 0.032) / 0.062)) } else { 1.02 - 0.82 * (x - 0.21) }
    if y > 0.01 { c14.push((x, y)) }
  }
  let c15 = ()
  for i in range(31) {
    let x = i * 0.015
    let y = if x < 0.032 { 0 } else if x < 0.21 { 0.78 * (1 - calc.exp(-(x - 0.032) / 0.06)) } else { 0.78 - 0.85 * (x - 0.21) }
    if y > 0.01 { c15.push((x, y)) }
  }
  let c16 = ()
  for i in range(31) {
    let x = i * 0.015
    let y = if x < 0.032 { 0 } else if x < 0.16 { 0.53 * (1 - calc.exp(-(x - 0.032) / 0.055)) } else { 0.53 - 0.9 * (x - 0.16) }
    if y > 0.01 { c16.push((x, y)) }
  }
  // 基准 0 段（各曲线在 x<0.03 均贴零）
  line(m(0, 0), m(0.03, 0), stroke: 1.0pt + ink)
  curve(c12, orange, "tri")
  curve(c13, blue, "tri")
  curve(c14, red, "tri")
  curve(c15, green, "sq")
  curve(c16, ink, "o")

  // 起裂点 A（红圆点：约 0.116%、0.5~1.05 MPa 范围）
  for (yy, col) in ((1.06, red), (0.97, blue), (0.84, red), (0.74, green), (0.49, ink)) {
    circle(m(0.118, yy), radius: 0.075, fill: red, stroke: 0.5pt + ink)
  }
  lbl(0.118 * 8.55 / 0.5 + 1.35, 4.55, [A], size: 9pt, anchor: "south")
  // 峰值点 B（倒三角标注）
  tri(m(0.245, 1.54).at(0), m(0.245, 1.54).at(1), s: 0.075, fill: red, stroke: 0.5pt + ink, dir: "down")
  lbl(m(0.27, 1.54).at(0), m(0.27, 1.54).at(1) + 0.15, [B], size: 9pt)

  // 曲线标注
  let tag(x, y, txt, col) = lbl(x, y, txt, size: 7.6pt)
  tag(8.05, 6.95, [$L_D = 12D$], orange)
  arrow((8.0, 6.78), (7.4, 5.65), col: orange, th: 0.55pt)
  tag(8.9, 5.95, [$L_D = 13D$], blue)
  arrow((8.85, 5.8), (8.15, 4.65), col: blue, th: 0.55pt)
  tag(9.35, 4.9, [$L_D = 14D$], red)
  arrow((9.2, 4.75), (8.0, 3.55), col: red, th: 0.55pt)
  tag(9.35, 3.85, [$L_D = 15D$], green)
  arrow((9.05, 3.72), (8.25, 2.65), col: green, th: 0.55pt)
  tag(5.7, 1.95, [$L_D = 16D$], ink)
  arrow((6.25, 1.95), (6.85, 2.45), col: ink, th: 0.55pt)
})
