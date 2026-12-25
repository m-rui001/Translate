// 图 7.1 圆管内层流速度剖面的发展（入口段与充分发展段）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 5.79cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1521
#let ph = 583
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.2pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 管壁
  let yt = 152.0
  let yb = 447.0
  let yc = (yt + yb) / 2
  draw.line(P(108, yt), P(1412, yt), stroke: 5.0pt)
  draw.line(P(108, yb), P(1412, yb), stroke: 5.0pt)
  // 中心线
  draw.line(P(100, yc), P(1458, yc), stroke: 1.8pt, dash: (30pt, 12pt), dash-extend: 0pt)
  // 入口来流箭头
  L(48, 205, $u_infinity$, size: 12pt)
  for k in range(0, 5) {
    let y = 200 + k * 38 + 5
    arrow((32, y), (128, y), stroke: 2.2pt)
  }
  // x 轴（上方）
  draw.line(P(95, 58), P(95, 152), stroke: 2.0pt)
  arrow((95, 75), (290, 75), stroke: 2.0pt)
  L(112, 30, [0], size: 12pt)
  L(285, 48, [x], size: 12pt)
  // Boundary layer 标注
  draw.line(P(370, 42), P(460, 42), P(500, 125), P(525, 170), stroke: 2.0pt)
  arrow((500, 125), (310, 225), stroke: 2.0pt)
  L(490, 42, [边界层], size: 12pt, anchor: "start")
  // R = D / 2 标注
  draw.line(P(485, 290), P(485, 152), stroke: 2.2pt)
  arrow((485, 290), (485, 155), stroke: 2.2pt)
  L(520, 215, [R = D / 2], size: 12pt)
  // 入口处的剖面和虚线边界层
  // 各轴向位置的剖面：x = 220（近均匀）、530、830、1150（抛物线）、1412（充分发展，带阴影）
  // 虚边界层线（从入口上下壁延伸）
  draw.line(P(110, yt + 16), P(340, 205), P(700, 245), P(1010, 262), P(1150, 270), stroke: 1.8pt, dash: (10pt, 6pt))
  draw.line(P(110, yb - 16), P(340, 395), P(700, 355), P(1010, 338), P(1150, 330), stroke: 1.8pt, dash: (10pt, 6pt))
  // x=220：几乎平直的剖面（用边界层虚线弧表示：上前沿小弧）
  // x=530 剖面
  let prof(x0, fullness, n: 40) = {
    let pts = ()
    for i in range(0, n + 1) {
      let s = i / n
      let yy = yt + 12 + (yb - yt - 24) * s
      // 速度大小沿半径分布，抛物线瘦长（此处水平宽度小）
      let r = (s - 0.5) * 2
      let w = 60 * calc.pow(1 - r * r, fullness)
      let xx = x0 + w
      pts = pts + (P(xx, yy),)
    }
    pts
  }
  // 在 x=530 处画轮廓与回流线（入口剖面形状向内的钟形）
  // 入口段：折线形（从壁面斜向内，然后接近垂直）
  draw.line(P(208, yt + 8), P(290, 214), P(330, 220), P(340, yc - 14), stroke: 2.6pt)
  draw.line(P(340, yc - 14), P(340, yc + 14), stroke: 2.6pt)
  draw.line(P(208, yb - 8), P(290, 385), P(330, 379), P(340, yc + 14), stroke: 2.6pt)
  // x=530 剖面（稍饱满）
  let p1 = ()
  for i in range(0, 41) {
    let s = i / 40.0
    let yy = yt + 10 + (yb - yt - 20) * s
    let r = (s - 0.5) * 2
    let w = 14 + 70 * calc.pow(1 - r * r, 0.7)
    p1 = p1 + (P(530 + w, yy),)
  }
  draw.line(..p1, stroke: 2.6pt)
  // x=830 剖面（更饱满）
  let p2 = ()
  for i in range(0, 41) {
    let s = i / 40.0
    let yy = yt + 10 + (yb - yt - 20) * s
    let r = (s - 0.5) * 2
    let w = 10 + 90 * calc.pow(1 - r * r, 0.85)
    p2 = p2 + (P(830 + w, yy),)
  }
  draw.line(..p2, stroke: 2.6pt)
  // x=1160 剖面（完全发展抛物线，最大 2u∞ 处）
  let p3 = ()
  for i in range(0, 41) {
    let s = i / 40.0
    let yy = yt + 10 + (yb - yt - 20) * s
    let r = (s - 0.5) * 2
    let w = 8 + 95 * (1 - r * r)
    p3 = p3 + (P(1150 + w, yy),)
  }
  draw.line(..p3, stroke: 2.6pt)
  // 出口处壁面阴影（管口右侧）
  for k in range(0, 14) {
    let yy = yt + 12 + k * 9
    draw.line(P(1388, yy), P(1408, yy + 12), stroke: 1.4pt)
  }
  // 出口速度剖面（h 形，2u∞）
  let p4 = ()
  for i in range(0, 41) {
    let s = i / 40.0
    let yy = yt + 10 + (yb - yt - 20) * s
    let r = (s - 0.5) * 2
    let w = 8 + 100 * (1 - r * r)
    p4 = p4 + (P(1320 + w, yy),)
  }
  draw.line(..p4, stroke: 2.6pt)
  // 各剖面的 u 轴
  for x0 in (220, 530, 830, 1150) {
    draw.line(P(x0, yb + 6), P(x0, yb + 58), stroke: 2.0pt)
    if x0 == 220 {
      arrow((x0, yb + 48), (x0 + 130, yb + 48), stroke: 2.0pt)
      L(x0 + 145, yb + 44, [u], size: 12pt)
    } else {
      arrow((x0, yb + 48), (x0 + 140, yb + 48), stroke: 2.0pt)
      L(x0 + 155, yb + 44, [u], size: 12pt)
    }
    L(x0, yb + 82, [0], size: 11pt)
  }
  // xe 位置竖线
  draw.line(P(1130, 75), P(1130, yb + 40), stroke: 2.0pt)
  L(1135, 48, $x_e$, size: 12pt)
  // r or y 标注
  draw.line(P(1200, yc), P(1200, 210), stroke: 2.2pt)
  arrow((1200, 240), (1200, 200), stroke: 2.2pt)
  L(1235, 215, [r or y], size: 12pt)
  // 出口 2u∞ 标注与箭头
  draw.line(P(1320, yb + 6), P(1320, yb + 100), stroke: 2.0pt)
  arrow((1350, yb + 90), (1550, yb + 90), stroke: 2.2pt)
  L(1365, yb + 115, $2u_infinity$, size: 12pt)
  L(1545, yb + 68, [u], size: 12pt)
  // ζ 轴标签
  L(1468, yc, [ζ], size: 12pt)
})
