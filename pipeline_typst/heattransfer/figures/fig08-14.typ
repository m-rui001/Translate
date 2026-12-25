// 图 8.14 螺旋回流冷凝器内充分发展的膜状凝结传热
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15.72cm, height: 10.30cm, margin: (left: 0.01cm, top: -0.02cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1879
#let ph = 1103
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.5pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // ============ 左：曲线图 ============
  let x0 = 360.0
  let x1 = 1165.0
  let yt = 40.0
  let yb = 820.0
  let X(r) = x0 + (x1 - x0) * r / 0.7
  let Y(v) = yb - (yb - yt) * (v - 0.700) / 0.070
  draw.rect(P(x0, yt), P(x1, yb), stroke: 3.4pt)
  // x 刻度 0..0.7 每 0.05
  for k in range(0, 15) {
    let v = k * 0.05
    let xx = X(v)
    let h = if calc.rem(k, 2) == 0 { 30.0 } else { 14.0 }
    draw.line(P(xx, yb), P(xx, yb + h), stroke: 2.0pt)
    draw.line(P(xx, yt), P(xx, yt - h), stroke: 2.0pt)
    if calc.rem(k, 2) == 0 {
      L(xx, yb + 46, if k == 0 { [0] } else { str(v) }, size: 16pt)
    }
  }
  L((x0 + x1) / 2, yb + 110, [直径比 d/D], size: 17pt)
  // y 刻度 0.700..0.770 步长 0.005
  for k in range(0, 15) {
    let v = 0.700 + k * 0.005
    let yy = Y(v)
    let h = if calc.rem(k, 2) == 0 { 30.0 } else { 14.0 }
    draw.line(P(x0, yy), P(x0 + h, yy), stroke: 2.0pt)
    draw.line(P(x1, yy), P(x1 - h, yy), stroke: 2.0pt)
    if calc.rem(k, 2) == 0 {
      L(x0 - 52, yy + 4, str(v), size: 15pt)
    }
  }
  // 左轴复合标题（竖排，分两行）
  L(55, (yt + yb) / 2, [$ "Nu" \/ [ ((rho_f - rho_g) rho_f h'_("fg") g (d cos alpha)^3) \/ (mu k Delta T) ]^(1 \/ 4) $], size: 14pt, rot: -90deg)
  // 曲线族：B = 0 ~ 1.0，所有曲线在 d/D=0 处均为 0.729
  let bs = ((1.0, 0.043), (0.8, 0.034), (0.6, 0.027), (0.4, 0.020), (0.2, 0.012), (0.1, 0.006), (0.06, 0.003), (0.04, 0.000), (0.0, -0.008))
  for i in range(0, bs.len()) {
    let p = bs.at(i)
    let pts = ()
    for j in range(0, 71) {
      let r = 0.7 * j / 70.0
      // 近似：y = 0.729 + slope * r^0.85
      let yv = 0.729 + p.at(1) * calc.pow(r / 0.7, 0.85)
      pts.push((X(r), Y(yv)))
    }
    draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: 2.4pt)
    // 右侧标签
    let lbl = if p.at(0) == 0.0 { "0" } else if p.at(0) == 0.06 { "0.06" } else { str(p.at(0)) }
    if p.at(0) != 0.04 {
      L(X(0.68) - 150, Y(0.729 + p.at(1) * calc.pow(0.5, 0.85)) - 26, lbl, size: 14pt, anchor: "end")
    } else {
      L(X(0.68) - 150, Y(0.729 + p.at(1) * calc.pow(0.5, 0.85)) + 12, lbl, size: 14pt, anchor: "end")
    }
  }
  L(880, 88, [B = 1.0], size: 15pt, anchor: "start")
  // 图内公式 B ≡ ...
  L(480, 620, [$B equiv (rho_f - rho_g) \/ rho_f dot ("Ja" tan^2 alpha) \/ "Pr"$], size: 17pt)
  // ============ 右：螺旋盘管 ============
  // 螺旋弹簧（多圈椭圆弧 + 立体感）
  let coils = 4.5
  for k in range(0, 4) {
    let cy = 150 + k * 180
    // 上圈后半弧
    let back = ()
    for j in range(0, 21) {
      let a = calc.pi * j / 20.0
      back.push(P(1480 + 185 * calc.cos(a), cy - 28 * calc.sin(a)))
    }
    draw.line(..back, stroke: 2.0pt, dash: (12pt, 8pt))
    // 前半弧（粗）
    let front = ()
    for j in range(0, 41) {
      let a = calc.pi * j / 40.0
      front.push(P(1480 + 185 * calc.cos(a), cy + 46 * calc.sin(a)))
    }
    draw.line(..front, stroke: 7.0pt + rgb("#222"))
    // 螺旋连接段（斜圆柱）
    draw.line(P(1295, cy + 40), P(1665, cy + 168), stroke: 6.0pt + rgb("#333"))
  }
  // 底部出口圆与 Cold water 箭头
  draw.circle(P(1480, 830), radius: 26 * u, stroke: 3.0pt, fill: white)
  arrow((1420, 845), (1330, 845), stroke: 2.4pt)
  L(1150, 878, [冷水], size: 16pt)
  // 标注：T_w 引线
  L(1670, 620, $T_w$, size: 16pt)
  draw.line(P(1655, 612), P(1560, 580), stroke: 2.2pt)
  L(1695, 440, [($T_"sat"$)], size: 16pt)
  L(1720, 165, [$alpha$], size: 16pt)
  // α 弧线
  draw.line(P(1560, 190), P(1720, 120), stroke: 1.8pt)
  draw.line(P(1560, 190), P(1720, 80), stroke: 1.8pt)
  let aarc = ()
  for j in range(0, 15) {
    let a = -0.1 + 0.7 * j / 14.0
    aarc.push(P(1730 + 68 * calc.cos(a), 115 + 68 * calc.sin(a)))
  }
  draw.line(..aarc, stroke: 2.0pt)
  // 顶部/底部 d、D 尺寸
  draw.line(P(1420, 890), P(1750, 890), stroke: 2.2pt)
  arrow((1420, 875), (1750, 875), stroke: 2.2pt)
  arrow((1750, 875), (1420, 875), stroke: 2.2pt)
  L(1585, 935, [D], size: 16pt)
  // d 尺寸（出口小圆）
  draw.line(P(1454, 790), P(1380, 760), P(1370, 760), stroke: 2.0pt)
  L(1345, 745, [d], size: 15pt)
})
