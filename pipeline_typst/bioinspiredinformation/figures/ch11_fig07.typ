// =====================================================================
//  图 ch11_fig07 —— Au 纳米颗粒修饰 ZnO 纳米结构的氧空位耗尽层传感机理
//  (a) 空气中：表面吸附 O2- 形成较宽耗尽层；(b) H2 气氛中：
//  H2 与 O2- 反应生成 H2O，电子释放回导带，耗尽层收窄、导电通道变宽
//  原图：figures/ch11_fig07.png（685×547），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray

#let kit = kit(685, 547, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)
#set page(width: 14.0cm, height: 547 * u * 1cm, margin: 0pt)
#let poly(pts, fill: none, stroke: none) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let deplete = rgb("#2f7fc0")
#let chan = rgb("#bfe3f2")
#let depedge = rgb("#1c5c94")
#let gold = rgb("#f5cf2e")
#let redc = rgb("#d02020")

// 正六边形（平顶），半径为 r，填充指定颜色
#let hexagon(cx, cy, r, fill: none, stroke: none, ratio: 1.0) = {
  // ratio 控制外层/内层大小
  let w = r * ratio
  let h = w * 0.866
  let pts = ((cx - w, cy), (cx - w / 2, cy - h), (cx + w / 2, cy - h), (cx + w, cy), (cx + w / 2, cy + h), (cx - w / 2, cy + h))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
}

// 带表面吸附基团的 ZnO 六边形单元；inner 为内部导电通道缩放比例
#let zno-unit(cx, cy, r, inner: 0.6) = {
  hexagon(cx, cy, r, fill: deplete, stroke: st(depedge, 1.4pt))
  hexagon(cx, cy, r, fill: chan, stroke: st(depedge, 1.0pt), ratio: inner)
  // 六个表面吸附 O2-
  for a in range(6) {
    let ang = a * 60deg + 30deg
    let px = cx + r * 1.12 * calc.cos(ang)
    let py = cy + r * 0.95 * calc.sin(ang)
    txt(px, py - 2, [O₂], size: 8pt, fill: ink)
    txt(px + 7, py - 7, [−], size: 6pt, fill: ink)
  }
}

// 中间 ZnO 能带示意（Ec/Ef/Ev）
#let band-diagram(x0, y0, w, h) = {
  // ZnO 区域
  rect(x0 + 38, y0, x0 + w, y0 + h, fill: none, stroke: st(gray, 0.5pt))
  txt(x0 + w * 0.55, y0 + 14, [ZnO], size: 9pt)
  // Au NP
  rect(x0, y0 + h * 0.55, x0 + 38, y0 + h * 0.9, fill: gold, stroke: st(rgb("#8a6d00"), 0.6pt))
  txt(x0 + 19, y0 + h * 0.73, [Au NP], size: 7.5pt)
  // 能带曲线：界面处向下弯
  let ec(y) = y
  let b1 = ((x0 + 38, y0 + 30), (x0 + 52, y0 + 36), (x0 + 66, y0 + 58), (x0 + 90, y0 + 72), (x0 + w - 4, y0 + 76))
  let b2 = ((x0 + 38, y0 + h * 0.42), (x0 + 52, y0 + h * 0.5), (x0 + 66, y0 + h * 0.68), (x0 + 90, y0 + h * 0.75), (x0 + w - 4, y0 + h * 0.78))
  let b3 = ((x0 + 38, y0 + h * 0.62), (x0 + 52, y0 + h * 0.74), (x0 + 66, y0 + h * 0.86), (x0 + 90, y0 + h * 0.9), (x0 + w - 4, y0 + h * 0.93))
  draw.line(..b1.map(p => P(p.at(0), p.at(1))), stroke: st(gray, 1.0pt), smooth: true)
  draw.line(..b2.map(p => P(p.at(0), p.at(1))), stroke: st(gray, 1.0pt), smooth: true)
  draw.line(..b3.map(p => P(p.at(0), p.at(1))), stroke: st(gray, 1.0pt), smooth: true)
  // 费米能级虚线与电子
  draw.line(P(x0 + 38, y0 + h * 0.62), P(x0 + w - 4, y0 + h * 0.62), stroke: st(gray, 0.7pt, dash: (2pt, 2pt)))
  txt(x0 + w - 2, y0 + 74, [E_C], size: 7.5pt, anchor: "west")
  txt(x0 + w - 2, y0 + h * 0.6, [E_f], size: 7.5pt, anchor: "west")
  txt(x0 + w - 2, y0 + h * 0.92, [E_V], size: 7.5pt, anchor: "west")
  // 电子小圆点
  for i in range(4) {
    circle(x0 + 46 + i * 8, y0 + h * 0.59, 1.5, fill: ink)
  }
  // L_air 标注
  draw.line(P(x0 + 38, y0 + h + 14), P(x0 + 90, y0 + h + 14), stroke: st(ink, 0.6pt))
  txt(x0 + 64, y0 + h + 24, [L_air], size: 8pt)
}

// 红色弧形箭头
#let curved-arrow(a, b, col: redc) = {
  let mid = ((a.at(0) + b.at(0)) / 2 - 8, (a.at(1) + b.at(1)) / 2 - 26)
  draw.bezier(P(a.at(0), a.at(1)), P(mid.at(0), mid.at(1)), P(b.at(0), b.at(1)), stroke: st(col, 1.2pt), mark: (end: "stealth", scale: 0.45, fill: col))
}

#context canvas({
  draw.rect(P(0, 0), P(685, 547), fill: white, stroke: none)

  // ================= (a) Air =================
  txt(2, 26, [(a)], size: 14pt, style: "italic")
  txt(320, 18, [空气], size: 18pt, fill: rgb("#c02020"), weight: "bold")
  // 左：纯 ZnO 单元
  zno-unit(110, 150, 82, inner: 0.52)
  txt(110, 86, [d_air], size: 8.5pt)
  // 内部电子
  txt(50, 180, [e⁻], size: 9pt)
  // 尺寸线
  draw.line(P(110, 92), P(110, 206), stroke: st(ink, 0.7pt))
  txt(122, 150, [d_air], size: 8.5pt)
  // 中间能带图
  band-diagram(190, 105, 175, 150)
  // 右侧 Au NP 修饰单元
  zno-unit(505, 140, 84, inner: 0.50)
  // 三个 Au 纳米颗粒（左右上方）
  circle(438, 132, 19, fill: gold, stroke: st(rgb("#8a6d00"), 0.7pt))
  circle(575, 152, 18, fill: gold, stroke: st(rgb("#8a6d00"), 0.7pt))
  circle(505, 226, 17, fill: gold, stroke: st(rgb("#8a6d00"), 0.7pt))
  txt(580, 115, [Au NP], size: 11pt, weight: "bold")
  txt(505, 150, [d_air], size: 8.5pt)
  draw.line(P(505, 88), P(505, 200), stroke: st(ink, 0.7pt))
  txt(548, 200, [L_air], size: 8pt)
  curved-arrow((420, 102), (360, 108))

  // 分隔虚线
  draw.line(P(0, 250), P(685, 250), stroke: st(gray, 1pt, dash: (4pt, 3pt)))

  // ================= (b) H2 gas =================
  txt(2, 278, [(b)], size: 14pt, style: "italic")
  txt(320, 272, [H₂ 气体], size: 18pt, fill: rgb("#c02020"), weight: "bold")
  // 左单元
  zno-unit(110, 410, 82, inner: 0.88)
  txt(110, 368, [d_gas], size: 8.5pt)
  draw.line(P(110, 372), P(110, 468), stroke: st(ink, 0.7pt))
  txt(120, 430, [d_gas], size: 8.5pt)
  txt(112, 492, [L_gas], size: 8pt)
  // 表面 O2- 与反应箭头
  txt(116, 304, [O₂], size: 9pt)
  txt(46, 292, [H₂], size: 10pt, fill: rgb("#c02020"))
  txt(168, 292, [H₂O], size: 10pt, fill: rgb("#c02020"))
  curved-arrow((72, 292), (104, 306))
  curved-arrow((140, 306), (174, 292))
  txt(92, 352, [e⁻], size: 9pt)
  draw.line(P(92, 344), P(92, 358), stroke: st(redc, 0.8pt))
  draw.line(P(86, 352), P(98, 352), stroke: st(redc, 0.8pt))
  // 中间能带图
  band-diagram(190, 360, 175, 140)
  draw.line(P(228, 500), P(280, 500), stroke: st(ink, 0.6pt))
  txt(254, 510, [L_gas], size: 8pt)
  // 右侧 Au NP 单元
  zno-unit(505, 405, 84, inner: 0.86)
  circle(438, 400, 19, fill: gold, stroke: st(rgb("#8a6d00"), 0.7pt))
  circle(575, 418, 18, fill: gold, stroke: st(rgb("#8a6d00"), 0.7pt))
  circle(505, 490, 17, fill: gold, stroke: st(rgb("#8a6d00"), 0.7pt))
  txt(505, 405, [d_gas], size: 8.5pt)
  draw.line(P(505, 360), P(505, 452), stroke: st(ink, 0.7pt))
  txt(540, 470, [L_gas], size: 8pt)
  txt(410, 320, [H₂], size: 10pt, fill: redc)
  txt(560, 320, [H₂O], size: 10pt, fill: redc)
  curved-arrow((438, 320), (492, 338))
  curved-arrow((520, 338), (558, 320))
  txt(462, 380, [e⁻], size: 9pt)

  // 图例
  rect(205, 524, 245, 544, fill: chan, stroke: st(depedge, 0.8pt))
  txt(330, 531, [导电沟道], size: 10pt)
  rect(455, 524, 495, 544, fill: deplete, stroke: st(depedge, 0.8pt))
  txt(580, 531, [耗尽区], size: 10pt)
})