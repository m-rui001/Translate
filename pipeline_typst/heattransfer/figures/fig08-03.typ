// 图 8.3 Churchill–Chu 对竖直等温表面数据的关联（适用全部 Pr 范围）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16.13cm, height: 7.74cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1849
#let ph = 951
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.5pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 双对数图：Ra* ∈ [1e-1, 1e12]，Nu ∈ [1e-2, 1e4]
  let x0 = 205.0
  let x1 = 1795.0
  let yt = 40.0
  let yb = 745.0
  let X(r) = x0 + (x1 - x0) * (calc.log(r, base: 10) + 1.0) / 13.0
  let Y(n) = yb - (yb - yt) * (calc.log(n, base: 10) + 2.0) / 6.0
  draw.rect(P(x0, yt), P(x1, yb), stroke: 3.0pt)
  // 刻度
  for pp in range(-1, 13) {
    let xx = X(calc.pow(10, pp))
    draw.line(P(xx, yb), P(xx, yb - 26), stroke: 1.8pt)
    draw.line(P(xx, yt), P(xx, yt + 26), stroke: 1.8pt)
    if pp in (-1, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12) {
      L(xx, yb + 40, $10^#pp$, size: 15pt)
    }
    for m in range(2, 10) {
      let xm = X(m * calc.pow(10, pp))
      if xm > x0 + 5 and xm < x1 - 5 {
        draw.line(P(xm, yb), P(xm, yb - 16), stroke: 1.2pt)
        draw.line(P(xm, yt), P(xm, yt + 16), stroke: 1.2pt)
      }
    }
  }
  for pp in range(-2, 5) {
    let yy = Y(calc.pow(10, pp))
    draw.line(P(x0, yy), P(x0 + 26, yy), stroke: 1.8pt)
    draw.line(P(x1, yy), P(x1 - 26, yy), stroke: 1.8pt)
    L(x0 - 52, yy + 4, $10^#pp$, size: 15pt)
    for m in range(2, 10) {
      let ym = Y(m * calc.pow(10, pp))
      if ym > yt + 5 and ym < yb - 5 {
        draw.line(P(x0, ym), P(x0 + 16, ym), stroke: 1.2pt)
        draw.line(P(x1, ym), P(x1 - 16, ym), stroke: 1.2pt)
      }
    }
  }
  // 轴标题
  L(80, (yt + yb) / 2, [$"努塞尔数, Nu"_L = overline(h) L \/ k$], size: 16pt, rot: -90deg)
  L((x0 + x1) / 2, yb + 105, [$"Ra"_L \/ [1 + (0.492 \/ "Pr")^(9 \/ 16)]^(16 \/ 9)$], size: 16pt)
  // 关联式曲线：Nu = 0.68 + 0.67 Ra^(1/4)（纵轴自变量已含 Pr 修正）
  let line = ()
  for i in range(0, 141) {
    let lx = -1.0 + 13.0 * i / 140.0
    let r = calc.pow(10, lx)
    let nn = 0.68 + 0.67 * calc.pow(r, 0.25)
    line.push((X(r), Y(nn)))
  }
  draw.line(..line.map(p => P(p.at(0), p.at(1))), stroke: 2.8pt + rgb("#111"))
  // 数据点（空心圆，沿曲线分布）
  let centers = ((-1.0, 1.1), (-0.5, 1.3), (0.0, 1.6), (0.4, 1.8), (0.9, 2.1), (1.3, 2.6), (1.8, 3.3), (2.2, 4.3), (2.6, 5.5), (3.0, 7.2), (3.4, 9.5), (3.8, 12.5), (4.2, 17), (4.6, 22), (5.0, 29), (5.4, 38), (5.8, 49), (6.2, 63), (6.6, 80), (7.0, 100), (7.4, 125), (7.8, 155), (8.2, 190), (8.6, 230), (9.0, 275), (9.4, 330), (9.8, 390), (10.2, 455), (10.6, 530), (11.0, 610), (11.4, 700), (11.8, 800), (12.0, 870))
  for c in centers {
    // 围绕中心点散布若干点
    for k in range(0, 4) {
      let sx = calc.sin(c.at(0) * 7.3 + k * 13.1) * 4375.0
      let sy = calc.sin(c.at(0) * 3.7 + k * 7.9) * 1234.0
      let rx = sx - calc.floor(sx)
      let ry = sy - calc.floor(sy)
      let lxx = c.at(0) + (rx - 0.5) * 0.28
      let lny = calc.log(c.at(1), base: 10) + (ry - 0.5) * 0.16
      if lxx > -0.95 and lny > -2.0 and lny < 4.0 {
        draw.circle(P(X(calc.pow(10, lxx)), Y(calc.pow(10, lny))), radius: 8 * u, fill: white, stroke: 2.0pt)
      }
    }
  }
  // 公式标注与长引线
  L(560, 170, [$"Nu"_L = 0.68 + 0.67 "Ra"_L^(1 \/ 4) \/ [1 + (0.492 \/ "Pr")^(9 \/ 16)]^(4 \/ 9)$], size: 16pt, anchor: "start")
  draw.line(P(430, 190), P(350, 190), P(455, 430), stroke: 2.4pt)
  arrow((455, 430), (500, 445), stroke: 2.4pt)
  // 图例
  draw.circle(P(1265, 430), radius: 12 * u, fill: white, stroke: 2.0pt)
  L(1295, 420, [数据汇总自], size: 15pt, anchor: "start")
  L(1295, 465, [Churchill 与 Chu], size: 15pt, anchor: "start")
})
