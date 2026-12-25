// =====================================================================
// 图 5.36 —— 传感器信号处理：(a) 原始信号、(b) 下包络（原始/滤波）、
//             (c) 校正后信号（横轴 0~21.5 s）
// 原图：figures/fig05-36.png（1000×529）
// 说明：高频脉冲与包络线按原图波形特征近似重建（定性/半定量）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1000
#let H = 529
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.50 * 1cm, height: H * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
// 时间 t(s) → 像素（0 在 110，21.5 在 970）
#let X(t) = 110 + t * 40
// 各子图纵轴映射
#let Ya(v) = 166 - v / 0.5 * 136      // (a)/(c)
#let Yb(v) = 330 - v / 0.02 * 74      // (b) 0 在 330
#let Yc(v) = 464 - v / 0.5 * 136      // (c) 0 在 464

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 公共竖轴标签
  txt(38, 260, [传感器信号（mV/V）], size: 12pt, rot: 90deg, style: "italic")
  // 三个子图底轴
  for yline in (166, 330, 464) {
    draw.line(P(110, yline), P(970, yline), stroke: st(0.8pt, rgb("#bbbbbb")))
  }
  draw.line(P(110, 30), P(110, 464), stroke: st(0.8pt, rgb("#bbbbbb")))
  // 底部时间刻度
  for s in range(0, 22, step: 2) {
    let px = X(s)
    draw.line(P(px, 464), P(px, 470), stroke: st(0.7pt, black))
    txt(px, 492, str(s), size: 10.5pt)
  }
  txt(540, 522, [时间（s）], size: 12pt, style: "italic")

  // ============ (a) 原始信号 ============
  txt(110, 42, [0.5], size: 9.5pt, anchor: "east")
  txt(110, 166, [0], size: 9.5pt, anchor: "east")
  txt(180, 96, [(a)], size: 12pt, anchor: "west")
  txt(218, 96, [原始信号], size: 12pt, anchor: "west", style: "italic")
  // 0~10 s 微小波动
  let pa = ()
  for i in range(0, 400) {
    let t = i / 40.0
    if t > 10.0 { break }
    let v = 0.004 * calc.sin(t * 2.2) * (0.3 + 0.7 * t / 10.0)
    pa.push(P(X(t), Ya(v)))
  }
  draw.line(..pa, stroke: st(0.5pt, rgb("#333333")))
  // 10~11 s 渐增脉冲
  let pb = ()
  for i in range(0, 40) {
    let t = 10.0 + i / 40.0
    if t > 11.0 { break }
    let env = 0.005 + 0.05 * ((t - 10.0) / 1.0) * ((t - 10.0) / 1.0)
    let v = if calc.rem(i, 2) == 0 { env } else { -0.004 }
    pb.push(P(X(t), Ya(v)))
  }
  draw.line(..pb, stroke: st(0.5pt, rgb("#333333")))
  // 11~21.5 s 大幅脉冲串（幅值 0.45 缓降至 0.36）
  let pc = ()
  for i in range(0, 520) {
    let t = 11.0 + i / 49.0
    if t > 21.5 { break }
    let env = 0.46 - 0.10 * (t - 11.0) / 10.5
    let v = if calc.rem(i, 2) == 0 { env } else { -0.003 + 0.002 * calc.sin(t * 5) }
    pc.push(P(X(t), Ya(v)))
  }
  draw.line(..pc, stroke: st(0.5pt, rgb("#333333")))

  // ============ (b) 下包络 ============
  txt(110, 252, [0.02], size: 9.5pt, anchor: "east")
  txt(110, 330, [0], size: 9.5pt, anchor: "east")
  txt(110, 412, [-0.02], size: 9.5pt, anchor: "east")
  txt(120, 236, [(b) 下包络], size: 11pt, anchor: "west", style: "italic")
  // 原始下包络（灰菱形点线）与滤波下包络（黑线）：同一振荡波形，包络随 t 增长
  // 自 1 s 开始出现振荡，10 s 后满幅 ±0.016
  let rawpts = ()
  let filtpts = ()
  for i in range(0, 900) {
    let t = i / 40.0
    if t > 21.5 { break }
    let grow = if t < 1.0 { 0.0 } else if t < 9.6 { (t - 1.0) / 8.6 } else { 1.0 }
    let env = 0.0165 * grow
    let w = 2 * calc.pi * t / 1.05
    // 原始下包络：叠加高频抖动并整体略下偏
    let vr = -env * calc.abs(calc.sin(w)) + 0.0008 * calc.sin(t * 40) - 0.001
    let vf = -env * calc.abs(calc.sin(w)) * 0.92
    rawpts.push(P(X(t), Yb(vr)))
    filtpts.push(P(X(t), Yb(vf)))
  }
  draw.line(..rawpts, stroke: st(1.2pt, rgb("#c0c0c0")))
  draw.line(..filtpts, stroke: st(0.8pt, rgb("#222222")))
  // 图例
  draw.line(P(560, 228), P(600, 228), stroke: st(1.2pt, rgb("#c4c4c4")))
  for k in range(5) {
    draw.circle(P(568 + k * 8, 228), radius: 2 * u, fill: rgb("#bdbdbd"), stroke: none)
  }
  txt(610, 228, [原始下包络], size: 10pt, anchor: "west", style: "italic")
  draw.line(P(740, 228), P(780, 228), stroke: st(1pt, rgb("#333333")))
  txt(790, 228, [滤波下包络], size: 10pt, anchor: "west", style: "italic")

  // ============ (c) 校正后信号 ============
  txt(110, 340, [0.5], size: 9.5pt, anchor: "east")
  txt(110, 464, [0], size: 9.5pt, anchor: "east")
  txt(120, 346, [(c) 校正信号], size: 11pt, anchor: "west", style: "italic")
  // 0~10 s 近乎平直
  draw.line(P(X(0), 464), P(X(10), 464), stroke: st(0.5pt, rgb("#333333")))
  // 10~11 s 渐增
  let pcb = ()
  for i in range(0, 40) {
    let t = 10.0 + i / 40.0
    if t > 11.0 { break }
    let env = 0.005 + 0.05 * ((t - 10.0) / 1.0) * ((t - 10.0) / 1.0)
    let v = if calc.rem(i, 2) == 0 { env } else { 0.0 }
    pcb.push(P(X(t), Yc(v)))
  }
  draw.line(..pcb, stroke: st(0.5pt, rgb("#333333")))
  let pcc = ()
  for i in range(0, 520) {
    let t = 11.0 + i / 49.0
    if t > 21.5 { break }
    let env = 0.48 - 0.12 * (t - 11.0) / 10.5
    let v = if calc.rem(i, 2) == 0 { env } else { 0.0 }
    pcc.push(P(X(t), Yc(v)))
  }
  draw.line(..pcc, stroke: st(0.5pt, rgb("#333333")))
})
