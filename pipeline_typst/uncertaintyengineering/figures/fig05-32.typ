// =====================================================================
// 图 5.32 —— 开环/预紧前馈/反馈控制分段、可调性/可预测性与力—时间曲线
// 原图：figures/fig05-32.png（657×712）
// 说明：上部双箭头标出三段控制策略；灰色楔形表示可调性与可预测性；
//       中部力曲线（0~20 kN）按原图轮廓重建；底部为控制器输出（进给速度 v）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 657
#let H = 712
#let wcm = 12.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
// 坐标：t(s) → x；F(kN) → y（绘图区 y 0 在 520，20 在 288）
#let X(t) = 90 + t / 3.5 * 548
#let Y(f) = 520 - f / 20 * 232
#let interp(x, table) = {
  if x <= table.at(0).at(0) { return table.at(0).at(1) }
  for i in range(table.len() - 1) {
    let a = table.at(i)
    let b = table.at(i + 1)
    if x <= b.at(0) {
      let k = (x - a.at(0)) / (b.at(0) - a.at(0))
      return a.at(1) + k * (b.at(1) - a.at(1))
    }
  }
  return table.at(table.len() - 1).at(1)
}
// 竖直贯穿分隔线（t2≈2.0 s，t3≈2.5 s）
#let vline(x, y0, y1, t: 0.5pt) = draw.line(P(x, y0), P(x, y1), stroke: st(t, rgb("#bbbbbb")))
// 水平双向箭头
#let hbarrow(x0, x1, y) = draw.line(
  P(x0, y), P(x1, y), stroke: st(1pt, black),
  mark: (start: "stealth", end: "stealth", fill: black, scale: 0.42),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 顶部分段标注 ----------
  hbarrow(96, 390, 62)
  txt(238, 42, [开环控制], size: 11pt, style: "italic")
  draw.line(P(392, 46), P(392, 82), stroke: st(1pt, black))
  draw.line(P(392, 76), P(399, 76), stroke: st(1pt, black))
  hbarrow(400, 470, 64)
  // “预紧力预控制”分两行，避免与双箭头相压
  txt(434, 30, [预紧力], size: 11pt, style: "italic")
  txt(434, 52, [预控制], size: 11pt, style: "italic")
  draw.line(P(472, 46), P(472, 82), stroke: st(1pt, black))
  draw.line(P(466, 76), P(472, 76), stroke: st(1pt, black))
  hbarrow(478, 640, 62)
  txt(538, 16, [反馈], size: 11pt, style: "italic")
  txt(538, 38, [控制], size: 11pt, style: "italic")
  // 贯穿竖直分隔（t2=2.0s → X=403；t3=2.5s → X=481）
  vline(X(2.0), 76, 250, t: 0.6pt)
  vline(X(2.5), 96, 250, t: 0.6pt)
  vline(X(2.0), 255, 560, t: 0.5pt)
  vline(X(2.5), 255, 560, t: 0.5pt)

  // ---------- 可调性 / 可预测性楔形 ----------
  txt(84, 142, [可调性], size: 11pt, style: "italic")
  // 可调性：从 t≈0.9 处起，升到 t=2.0 峰，之后降到 t=2.5 归零
  draw.line(
    P(X(0.88), 128), P(X(0.88), 166), P(X(2.0), 116), P(X(2.5), 168), P(X(3.5), 170), P(X(0.88), 170), close: true,
    fill: rgb("#b8b8b8"), stroke: none,
  )
  txt(84, 222, [可预测性], size: 11pt, style: "italic")
  draw.line(
    P(X(0.68), 250), P(X(0.68), 252), P(X(2.0), 232), P(X(3.5), 190), P(X(3.5), 232), close: true,
    fill: rgb("#c8c8c8"), stroke: none,
  )

  // ---------- 力—时间曲线 ----------
  draw.line(P(90, 520), P(640, 520), stroke: st(1pt, black))
  draw.line(P(90, 520), P(90, 268), stroke: st(1pt, black))
  for i in range(8) {
    let t = i * 0.5
    let px = X(t)
    draw.line(P(px, 520), P(px, 528), stroke: st(0.7pt, black))
    txt(px, 542, if calc.fract(t) == 0 { str(int(t)) } else { str(t) }, size: 9pt)
  }
  for i in (0, 10, 20) {
    let py = Y(i)
    draw.line(P(90, py), P(82, py), stroke: st(0.7pt, black))
    txt(68, py, str(i), size: 9pt)
  }
  txt(366, 574, [时间（s）], size: 11pt, style: "italic")
  draw.content(P(36, 394), text(size: 11pt, style: "italic", rotate(-90deg, reflow: true)[力（kN）]), anchor: "center", padding: 0pt)

  // 曲线包络（同图 5.31 的数据）
  let mean-tab = ((0.0, 2.35), (0.7, 2.4), (0.9, 4.0), (1.05, 6.5), (1.2, 9.0),
    (1.3, 9.7), (1.45, 9.4), (1.7, 8.2), (2.1, 7.6), (2.3, 7.4),
    (2.6, 8.0), (2.8, 7.5), (3.0, 6.6), (3.2, 5.5), (3.5, 4.5))
  let amp-tab = ((0.0, 0.6), (0.7, 0.6), (0.9, 1.5), (1.0, 3.8), (1.1, 6.0),
    (1.2, 8.0), (1.3, 10.6), (1.45, 8.8), (1.7, 5.5), (2.1, 4.6),
    (2.3, 3.0), (2.6, 1.9), (2.8, 2.0), (3.0, 2.2), (3.2, 2.2), (3.5, 1.8))
  let pts = ()
  for i in range(0, 140) {
    let t = i / 38.0
    if t > 3.5 { break }
    let m = interp(t, mean-tab)
    let a = interp(t, amp-tab)
    let y = if calc.rem(i, 2) == 0 { m + a } else { m - a * 0.75 }
    pts.push(P(X(t), Y(y)))
  }
  draw.line(..pts, stroke: st(0.55pt, rgb("#333333")))
  // 均值点线
  let mpts = ()
  for i in range(0, 70) {
    let t = i / 20.0
    if t > 3.5 { break }
    mpts.push(P(X(t), Y(interp(t, mean-tab))))
  }
  draw.line(..mpts, stroke: (paint: rgb("#333333"), thickness: 0.55pt, dash: (2pt, 2pt)))

  // ---------- 控制器输出（进给速度） ----------
  draw.content(P(10, 598), text(size: 11pt, style: "italic", lang: "zh", region: "cn")[→ 控制器输出（进给速度 $v$）], anchor: "west", padding: 0pt)
  // 分段灰色条：v1 (0~2.0s), v2 (2.0~2.5s), v3 (2.5~3.5s)，v2 段略高；与竖直分隔线对齐
  draw.rect(P(90, 620), P(X(2.0), 670), fill: rgb("#8f8f8f"), stroke: none)
  draw.rect(P(X(2.0), 610), P(X(2.5), 670), fill: rgb("#8f8f8f"), stroke: none)
  draw.rect(P(X(2.5), 620), P(640, 670), fill: rgb("#8f8f8f"), stroke: none)
  // t1 虚线（约 1.3 s）
  draw.line(P(X(1.32), 620), P(X(1.32), 670), stroke: st(0.7pt, rgb("#bbbbbb")))
  txt((90 + X(2.0)) / 2, 648, [$v_1$], size: 11pt, fill: white)
  txt((X(2.0) + X(2.5)) / 2, 644, [$v_2$], size: 11pt, fill: white)
  txt((X(2.5) + 640) / 2, 648, [$v_3$], size: 11pt, fill: white)
  txt(X(1.32), 690, [$t_1$], size: 10pt, fill: rgb("#777777"))
  txt(X(2.0), 690, [$t_2$], size: 10pt)
  txt(X(2.5), 690, [$t_3$], size: 10pt)
  vline(X(2.0), 610, 676, t: 0.8pt)
  vline(X(2.5), 610, 676, t: 0.8pt)
})
