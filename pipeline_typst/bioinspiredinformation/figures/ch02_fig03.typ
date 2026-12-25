// =====================================================================
//  图 ch02_fig03 —— 六维雷达图：Mem-computing、Deep Neural Network、
//  Spiking Neural Network、Oscillatory Computing 在六项指标上的对比
//  原图：figures/ch02_fig03.png（685×483），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 483, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 483 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

// 雷达图中心与半径
#let cx = 282
#let cy = 152
#let R = 118
// 六个轴的角度（CeTZ y 向上）：90, 30, -30, -90, -150(210), 150
#let angs = (90deg, 30deg, -30deg, -90deg, 210deg, 150deg)
#let pnt(i, frac) = {
  let a = angs.at(i)
  (cx + R * frac * calc.cos(a), cy - R * frac * calc.sin(a))
}

#let green = rgb("#3f8f4f")
#let orange = rgb("#e07a2f")
#let blue = rgb("#2f6fc0")
#let black = rgb("#222222")

#context canvas({
  draw.rect(P(0, 0), P(W, 483), fill: white, stroke: none)

  // ---------------- 网格（六边形 + 辐射轴） ----------------
  for f in (0.25, 0.5, 0.75, 1.0) {
    let pts = ()
    for i in range(6) { pts.push(pnt(i, f)) }
    pl(pts, close: true, stroke: st(rgb("#c8c8c8"), 0.6pt))
  }
  for i in range(6) {
    let e = pnt(i, 1.0)
    ln((cx, cy), e, stroke: st(rgb("#b8b8b8"), 0.6pt))
    // 轴端箭头
    let a = angs.at(i)
    let tip = (cx + (R + 14) * calc.cos(a), cy - (R + 14) * calc.sin(a))
    arr(e, tip, col: rgb("#8a8a8a"), t: 0.7pt, scale: 0.35)
  }
  // 轴标签
  txt(282, 14, [翻转时间], size: 10.5pt)
  txt(440, 88, [保持性], size: 10.5pt)
  txt(495, 268, [状态数], size: 10.5pt)
  txt(282, 340, [时间依赖性], size: 10.5pt)
  txt(74, 270, [器件变异性], size: 10.5pt)
  txt(106, 88, [I–V 线性度], size: 10.5pt)

  // ---------------- 各系列数据（按轴顺序的归一化值） ----------------
  let draw-poly(vals, col, fillc) = {
    let pts = ()
    for (i, v) in vals.enumerate() { pts.push(pnt(i, v)) }
    pl(pts, close: true, stroke: st(col, 1.6pt), fill: fillc)
    for p in pts { circle(p.at(0), p.at(1), 4.2, fill: col, stroke: none) }
  }
  let mem = (0.98, 0.98, 0.98, 0.12, 0.95, 0.90)
  let dnn = (0.82, 0.98, 0.94, 0.03, 0.42, 0.96)
  let snn = (0.35, 0.55, 0.76, 0.97, 0.15, 0.30)
  let osc = (0.25, 0.74, 0.55, 0.96, 0.05, 0.08)
  draw-poly(mem, green, rgb(63, 143, 79, 1))
  draw-poly(dnn, orange, rgb(224, 122, 47, 1))
  draw-poly(snn, blue, rgb(47, 111, 192, 1))
  // 振荡计算为空心黑框（内部白色透明，仅描边）
  let pts-osc = ()
  for (i, v) in osc.enumerate() { pts-osc.push(pnt(i, v)) }
  pl(pts-osc, close: true, stroke: st(black, 1.6pt), fill: none)
  for p in pts-osc { circle(p.at(0), p.at(1), 4.2, fill: black, stroke: none) }

  // ---------------- 灰色高亮椭圆 ----------------
  // 右上：保留/状态数优势区
  ellipse(368, 132, 36, 13, fill: rgb(150, 160, 170, 150), stroke: st(rgb("#333333"), 0.6pt))
  // 右下：状态数/时间依赖区
  ellipse(350, 216, 44, 12, fill: rgb(120, 150, 120, 150), stroke: st(rgb("#333333"), 0.6pt))

  // 重新以倾斜方式绘制两个高亮椭圆（覆盖在原数据线上作示意）
  draw.line(P(340, 152), P(396, 110), stroke: st(rgb("#555555"), 11pt))
  draw.line(P(340, 152), P(396, 110), stroke: st(rgb("#aab4be"), 9pt))
  draw.line(P(314, 206), P(388, 228), stroke: st(rgb("#555555"), 12pt))
  draw.line(P(314, 206), P(388, 228), stroke: st(rgb("#a8c2a8"), 10pt))

  // ---------------- 图例 ----------------
  rect(440, 336, 676, 470, stroke: st(rgb("#666666"), 1.0pt), radius: 8pt)
  let legend(y, col, label, filled: true) = {
    draw.line(P(460, y), P(496, y), stroke: st(col, if filled { 1.6pt } else { 1.6pt }))
    circle(478, y, 5.5, fill: col, stroke: none)
    txt(510, y, label, size: 10pt, anchor: "west")
  }
  legend(360, green, [存算一体])
  legend(394, orange, [深度神经网络])
  legend(428, blue, [脉冲神经网络])
  legend(462, black, [振荡计算])
})
