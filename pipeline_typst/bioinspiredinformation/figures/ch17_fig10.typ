// =====================================================================
//  图 ch17_fig10 —— 忆阻突触的阻态调制与 LTP/LTD 权重更新
//  (a) 两端忆阻器件（g(w) 与 HRS/LRS 阻态）；
//  (b) LTP/LTD 脉冲序列：pre/post 脉冲对与对应权重变化方向；
//  (c) 归一化权重随 V_reset 的变化（实验数据点 + 拟合曲线，LTD/LTP 分区）
//  原图：figures/ch17_fig10.png（685×290）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 290, wcm: 13.0)
#let (P, rect, circle, txt, ln, arr, pl, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.pl, kit.u)
#set page(width: 13.0cm, height: 290 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let bluec = rgb("#2f6fb0")
#let redc = rgb("#c04040")
#let orangef = rgb("#e07a20")

#context canvas({
  draw.rect(P(0, 0), P(685, 290), fill: white, stroke: none)

  // ================= (a) 两端器件 =================
  txt(4, 14, [(a)], size: 9pt)
  rect(28, 42, 86, 62, fill: rgb("#c8d8e8"), stroke: st(rgb("#4a6a8a"), 1pt))
  rect(28, 76, 86, 128, fill: rgb("#b0c0d8"), stroke: st(rgb("#4a6a8a"), 1pt))
  rect(28, 142, 86, 162, fill: rgb("#c8d8e8"), stroke: st(rgb("#4a6a8a"), 1pt))
  txt(57, 54, [顶], size: 6pt)
  txt(57, 104, [g(w)], size: 8pt, style: "italic")
  txt(57, 154, [下], size: 6pt)
  // 端子
  draw.line(P(57, 32), P(57, 42), stroke: st(ink, 1pt))
  draw.line(P(57, 162), P(57, 176), stroke: st(ink, 1pt))
  txt(22, 28, [+], size: 9pt)
  txt(22, 176, [−], size: 9pt)
  // HRS/LRS 指示
  txt(100, 56, [HRS], size: 6.5pt)
  txt(100, 92, [LRS], size: 6.5pt)

  // ================= (b) LTP / LTD 脉冲 =================
  txt(140, 14, [(b)], size: 9pt)
  // 上：LTD（蓝 pre 脉冲，橙 post 脉冲，前后时序）
  txt(150, 40, [LTD], size: 7.5pt, fill: redc)
  // pre/post 波形
  let x0 = 150
  let y0 = 56
  for (i, xoff, col) in ((0, 0, bluec), (1, 20, orangef)) {
    draw.line(P(x0 + xoff, y0 + 18), P(x0 + xoff + 4, y0 + 18), P(x0 + xoff + 4, y0 + 4), P(x0 + xoff + 10, y0 + 4), P(x0 + xoff + 10, y0 + 18), P(x0 + xoff + 50, y0 + 18), stroke: st(col, 1.2pt))
  }
  txt(200, 70, [前], size: 6pt, fill: bluec)
  txt(204, 52, [后], size: 6pt, fill: orangef)
  // 下：LTP（post 在前，pre 在后）
  txt(150, 110, [LTP], size: 7.5pt, fill: rgb("#2f8a4a"))
  let y1 = 126
  draw.line(P(x0 + 10, y1 + 18), P(x0 + 14, y1 + 18), P(x0 + 14, y1 + 4), P(x0 + 20, y1 + 4), P(x0 + 20, y1 + 18), P(x0 + 60, y1 + 18), stroke: st(orangef, 1.2pt))
  draw.line(P(x0, y1 + 18), P(x0 + 2, y1 + 18), P(x0 + 2, y1 + 6), P(x0 + 6, y1 + 6), P(x0 + 6, y1 + 18), P(x0 + 30, y1 + 18), stroke: st(bluec, 1.2pt))
  txt(204, 118, [后], size: 6pt, fill: orangef)
  txt(196, 144, [前], size: 6pt, fill: bluec)
  // 权重方向箭头
  arr((250, 62), (280, 62), col: redc, t: 1.0pt, scale: 0.4)
  txt(285, 62, [↓ w], size: 6.5pt, fill: redc, anchor: "west")
  arr((250, 128), (280, 128), col: rgb("#2f8a4a"), t: 1.0pt, scale: 0.4)
  txt(285, 128, [↑ w], size: 6.5pt, fill: rgb("#2f8a4a"), anchor: "west")

  // ================= (c) 权重 vs V_reset =================
  txt(340, 14, [(c)], size: 9pt)
  let cx0 = 352
  let cx1 = 620
  let cy0 = 34
  let cy1 = 202
  let X(v) = cx0 + (v + 80) / 100 * (cx1 - cx0)
  let Y(w) = cy1 - w / 300 * (cy1 - cy0) // weight 0..300 %
  draw.line(P(cx0, cy0), P(cx0, cy1), stroke: st(ink, 0.8pt))
  draw.line(P(cx0, cy1), P(cx1, cy1), stroke: st(ink, 0.8pt))
  for v in (-80, -60, -40, -20, 0, 20) {
    let x = X(v)
    draw.line(P(x, cy1), P(x, cy1 + 4), stroke: st(ink, 0.6pt))
    txt(x, cy1 + 12, [#v], size: 6.5pt)
  }
  for w in (0, 100, 200, 300) {
    let y = Y(w)
    draw.line(P(cx0, y), P(cx0 - 4, y), stroke: st(ink, 0.6pt))
    txt(cx0 - 5, y, [#w], size: 6.5pt, anchor: "east")
  }
  txt((cx0 + cx1) / 2, cy1 + 26, [V_reset [mV]], size: 7.5pt)
  txt(cx0 - 26, (cy0 + cy1) / 2, [归一化权重 [%]], size: 7.5pt, angle: 90deg)
  // 基线 100%
  draw.line(P(cx0, Y(100)), P(cx1, Y(100)), stroke: st(rgb("#aaaaaa"), 0.7pt, dash: (3pt, 2pt)))
  // 拟合 S 形曲线：-55 mV 以下 100%，向 0 mV 上升至 ~280%
  let pts = ()
  for i in range(40) {
    let v = -80 + i / 39 * 100
    let w = 100 + 180 / (1 + calc.exp(-(v + 22) / 14))
    pts.push((X(v), Y(w)))
  }
  pl(pts, stroke: st(ink, 1.1pt))
  // 实验数据点（空心圆）
  let data = ((-70, 105), (-60, 102), (-50, 112), (-40, 128), (-30, 158), (-20, 205), (-10, 245), (0, 262), (10, 275))
  for (v, w) in data {
    circle(X(v), Y(w), 3.5, fill: white, stroke: st(ink, 1pt))
  }
  // LTD/LTP 标注
  draw.line(P(X(-40), cy0), P(X(-40), cy1), stroke: st(rgb("#cccccc"), 0.6pt, dash: (2pt, 2pt)))
  txt(X(-42), cy0 + 14, [LTD], size: 7pt, fill: redc)
  txt(X(-20), cy0 + 14, [LTP], size: 7pt, fill: rgb("#2f8a4a"))
  // 图例
  draw.line(P(460, 24), P(486, 24), stroke: st(ink, 1.1pt))
  txt(490, 24, [模型], size: 6.5pt, anchor: "west")
  circle(470, 38, 3.5, fill: white, stroke: st(ink, 1pt))
  txt(490, 38, [实验数据], size: 6.5pt, anchor: "west")
})