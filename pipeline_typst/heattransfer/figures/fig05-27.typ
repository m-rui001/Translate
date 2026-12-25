// 图 5.27 若干其瞬态冷却可作为一维解之积处理的固体
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 15.54cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1831
#let ph = 2032
#let u = 14.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let ell(c, rx, ry, stroke: 2pt, dash: none, n: 48) = {
  let pts = ()
  for j in range(0, n) {
    let a = 2 * calc.pi * j / n
    pts = pts + (P(c.at(0) + rx * calc.cos(a), c.at(1) + ry * calc.sin(a)),)
  }
  pts = pts + (pts.first(),)
  draw.line(..pts, stroke: stroke, dash: dash)
}
#let arrow(a, b, stroke: 1.1pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // ============ (a) 短粗圆柱：无限大平板 × 无限长圆柱 ============
  // 虚线平板（倾斜透视长方体）
  draw.line(P(180, 330), P(900, 100), P(970, 270), P(260, 500), P(180, 330), stroke: 1.8pt, dash: (14pt, 9pt))
  draw.line(P(260, 500), P(260, 780), P(970, 540), P(970, 270), stroke: 1.8pt, dash: (14pt, 9pt))
  // 圆柱（实线）：顶面椭圆 + 两侧竖线 + 底面弧
  ell((550, 270), 80, 24, stroke: 2.4pt)
  draw.line(P(470, 270), P(470, 520), stroke: 2.4pt)
  draw.line(P(630, 270), P(630, 520), stroke: 2.4pt)
  ell((550, 520), 80, 24, stroke: 2.4pt)
  // 虚线圆柱延长部分
  draw.line(P(470, 520), P(470, 780), stroke: 1.8pt, dash: (14pt, 9pt))
  draw.line(P(630, 520), P(630, 780), stroke: 1.8pt, dash: (14pt, 9pt))
  ell((550, 780), 80, 24, stroke: 1.8pt, dash: (10pt, 8pt))
  // 文字 a.)
  L(1040, 100, [a.) 粗短圆柱的温度响应，], size: 12pt, anchor: "start")
  L(1040, 155, [可视为无限大平板与], size: 12pt, anchor: "start")
  L(1040, 210, [无限长圆柱解], size: 12pt, anchor: "start")
  L(1040, 265, [的乘积。], size: 12pt, anchor: "start")

  // ============ (b) 角点：三个半无限区域解之积 ============
  // 三个坐标轴
  let ox = 830.0
  let oy = 1220.0
  arrow((ox, oy), (ox + 430, oy - 190), stroke: 2.6pt) // x1
  arrow((ox, oy), (ox - 260, oy - 260), stroke: 2.6pt) // x2
  arrow((ox, oy), (ox, oy - 500), stroke: 2.6pt)       // x3
  L(1290, 1010, $x_1$, size: 13pt)
  L(545, 935, $x_2$, size: 13pt)
  L(880, 690, $x_3$, size: 13pt)
  // 三个用虚线/实线表示的半无限块体（透视立方体）
  draw.line(P(830, 1220), P(1010, 1080), P(1250, 950), stroke: 2.0pt)
  draw.line(P(830, 1220), P(770, 1040), P(810, 920), stroke: 2.0pt)
  draw.line(P(810, 920), P(1160, 760), P(1250, 950), stroke: 2.0pt)
  draw.line(P(1160, 760), P(1160, 1230), P(1250, 1300), stroke: 2.0pt)
  // 锯齿断裂边（近似用折线）
  let zigline(a, b, n: 5) = {
    let pts = ()
    for i in range(0, n + 1) {
      let t = i / n
      let x = a.at(0) + (b.at(0) - a.at(0)) * t + (if calc.odd(i) { 14 } else { -14 })
      let y = a.at(1) + (b.at(1) - a.at(1)) * t + (if calc.odd(i) { -10 } else { 10 })
      pts = pts + (P(x, y),)
    }
    pts
  }
  draw.line(..zigline((900, 1040), (1140, 900)), stroke: 2.0pt)
  draw.line(..zigline((880, 1180), (1200, 1000)), stroke: 2.0pt)
  draw.line(..zigline((1210, 1030), (1210, 1240)), stroke: 2.0pt)
  // 内部点 (x1,x2,x3)
  draw.circle(P(1080, 1040), radius: 7 * u, fill: black, stroke: none)
  L(1120, 1000, $(x_1, x_2, x_3)$, size: 12pt)
  // 投影辅助线与坐标刻度 x1,x2,x3
  draw.line(P(1080, 1040), P(1080, 1200), stroke: 1.3pt)
  draw.line(P(1080, 1040), P(940, 1120), stroke: 1.3pt)
  draw.line(P(1080, 1040), P(1080, 880), stroke: 1.3pt)
  L(930, 1175, $x_3$, size: 12pt)
  L(885, 1240, $x_2$, size: 12pt)
  L(1190, 1170, $x_1$, size: 12pt)
  // 文字 b.)
  L(60, 790, [b.) 角部内一点的温度响应，], size: 12pt, anchor: "start")
  L(60, 845, [可视为三个半无限], size: 12pt, anchor: "start")
  L(60, 900, [区域解], size: 12pt, anchor: "start")
  L(60, 955, [的乘积。], size: 12pt, anchor: "start")

  // ============ (c) 长细方棒：两个无限大平板解之积 ============
  // 长棒（实线，波浪端）
  draw.line(P(300, 1560), P(980, 1840), stroke: 2.6pt)
  draw.line(P(300, 1560), P(300, 1430), P(980, 1710), P(980, 1840), stroke: 2.6pt)
  draw.line(P(300, 1430), P(980, 1710), stroke: 2.6pt)
  // 左端波浪线
  let wl = ()
  for i in range(0, 21) {
    let t = i / 20.0
    wl = wl + (P(300 + 8 * calc.sin(t * 6 * calc.pi), 1430 + 130 * t),)
  }
  draw.line(..wl, stroke: 2.6pt)
  // 右端波浪线
  let wr = ()
  for i in range(0, 21) {
    let t = i / 20.0
    wr = wr + (P(980 + 8 * calc.sin(t * 6 * calc.pi), 1710 + 130 * t),)
  }
  draw.line(..wr, stroke: 2.6pt)
  // 虚线平板（两块）
  draw.line(P(160, 1720), P(870, 2010), P(1010, 1910), P(300, 1620), P(160, 1720), stroke: 1.8pt, dash: (14pt, 9pt))
  draw.line(P(300, 1620), P(300, 1760), P(1010, 2050), P(1010, 1910), stroke: 1.8pt, dash: (14pt, 9pt))
  draw.line(P(160, 1400), P(870, 1690), P(1010, 1590), P(300, 1300), P(160, 1400), stroke: 1.8pt, dash: (14pt, 9pt))
  draw.line(P(300, 1300), P(300, 1440), P(1010, 1730), P(1010, 1590), stroke: 1.8pt, dash: (14pt, 9pt))
  // 轴向无穷箭头
  arrow((1010, 1820), (1200, 1900), stroke: 2.4pt)
  L(1235, 1915, $infinity$, size: 16pt)
  // 文字 c.)
  L(1160, 1450, [c.) 长矩形杆的温度响应，], size: 12pt, anchor: "start")
  L(1160, 1505, [可视为两个无限大], size: 12pt, anchor: "start")
  L(1160, 1560, [平板解], size: 12pt, anchor: "start")
  L(1160, 1615, [的乘积。], size: 12pt, anchor: "start")
})
