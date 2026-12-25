// =====================================================================
//  图 ch12_fig10 —— 传感幅值随声压幅值变化的三种工作模式
//  被动模式（黑点，弱响应）；主动线性模式（蓝点，线性增长）；
//  主动非线性模式（橙点，低压强迅速上升并在 ~200 nm 饱和下降）；
//  箭头表示反馈强度增大方向
//  原图：figures/ch12_fig10.png（685×519）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray

#let kit = kit(685, 519, wcm: 13.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)
#set page(width: 13.0cm, height: 519 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let bluec = rgb("#2a5fb0")
#let orangec = rgb("#f0a020")
#let orange2 = rgb("#e08a10")

// 在坐标系中加密采样点（分段线性插值）
#let densify(ctrl, n: 40) = {
  let out = ()
  for i in range(n + 1) {
    let v = i / n * 0.45
    // 找所在段
    let val = ctrl.at(0).at(1)
    for j in range(ctrl.len() - 1) {
      let (xa, ya) = ctrl.at(j)
      let (xb, yb) = ctrl.at(j + 1)
      if v >= xa and v <= xb {
        val = ya + (yb - ya) * (v - xa) / (xb - xa)
      }
    }
    out.push((v, val))
  }
  out
}

#context canvas({
  draw.rect(P(0, 0), P(685, 519), fill: white, stroke: none)

  let x0 = 108
  let x1 = 630
  let y0 = 30
  let y1 = 425
  let X(v) = x0 + v / 0.5 * (x1 - x0)
  let Y(v) = y1 - v / 200 * (y1 - y0)

  // 坐标轴
  draw.line(P(x0, y0), P(x0, y1), stroke: st(ink, 0.9pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.line(P(x0, y1), P(x1, y1), stroke: st(ink, 0.9pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  for i in range(6) {
    let x = X(i * 0.1)
    draw.line(P(x, y1), P(x, y1 - 5), stroke: st(ink, 0.7pt))
    txt(x, y1 + 16, [#(calc.round(i * 0.1, digits: 1))], size: 10pt)
    draw.line(P(x, y0), P(x, y1), stroke: st(rgb("#dddddd"), 0.4pt))
  }
  for i in (50, 100, 150, 200) {
    let y = Y(i)
    draw.line(P(x0, y), P(x0 + 5, y), stroke: st(ink, 0.7pt))
    txt(x0 - 8, y, [#i], size: 10pt, anchor: "east")
    draw.line(P(x0, y), P(x1, y), stroke: st(rgb("#dddddd"), 0.4pt))
  }
  txt(x0 - 22, 250, [传感振幅 [nm]], size: 12pt, angle: 90deg)
  txt(370, y1 + 46, [声压幅值 [Pa]], size: 12pt)

  // 被动模式：黑点 + 拟合直线（0.05,3）->（0.42,24）
  for i in range(10) {
    let v = 0.045 + i * 0.04
    circle(X(v), Y(3 + v * 50), 2.2, fill: ink, stroke: none)
  }
  draw.line(P(X(0.05), Y(4)), P(X(0.42), Y(23)), stroke: st(ink, 1pt))
  txt(330, 345, [被动模式], size: 12pt)
  draw.line(P(315, 340), P(290, 328), stroke: st(ink, 0.6pt))
  // 虚线基线
  draw.line(P(X(0), Y(0)), P(X(0.45), Y(0)), stroke: st(ink, 0.8pt, dash: (4pt, 3pt)))

  // 主动线性模式：蓝点 0->0.45 到 135
  for i in range(10) {
    let v = 0.02 + i * 0.046
    circle(X(v), Y(v * 300), 2.4, fill: bluec, stroke: none)
  }
  draw.line(P(X(0.01), Y(3)), P(X(0.44), Y(132)), stroke: st(bluec, 1pt))
  txt(430, 220, [激活、线性模式], size: 12pt)

  // 主动非线性模式：橙点，快速上升至 200 后饱和降到 ~178
  let ctrl = ((0.005, 12), (0.02, 40), (0.04, 70), (0.06, 95), (0.08, 115), (0.12, 140), (0.16, 160), (0.20, 175), (0.25, 190), (0.28, 198), (0.33, 200), (0.37, 195), (0.42, 182), (0.45, 178))
  for i in range(14) {
    let v = 0.01 + i * 0.032
    let val = 0
    for j in range(ctrl.len() - 1) {
      let (xa, ya) = ctrl.at(j)
      let (xb, yb) = ctrl.at(j + 1)
      if v >= xa and v <= xb { val = ya + (yb - ya) * (v - xa) / (xb - xa) }
    }
    if i >= 12 { val = 180 }
    circle(X(v), Y(val), 2.4, fill: orangec, stroke: none)
  }
  let line-pts = densify(ctrl, n: 24)
  pl(line-pts.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(orange2, 1pt))
  txt(280, 120, [激活、非线性模式], size: 12pt)

  // 反馈强度增大箭头与标注
  arr((270, 282), (330, 200), col: bluec, t: 1.4pt, scale: 0.5)
  txt(392, 264, [反馈增强], size: 11pt, fill: bluec)
  txt(392, 278, [强度], size: 11pt, fill: bluec)
})