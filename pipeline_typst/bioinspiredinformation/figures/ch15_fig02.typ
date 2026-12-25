// =====================================================================
//  图 ch15_fig02 —— 神经形态神经元（neuron-like）器件端口定义
//  输入突触电流 I_syn、膜电位 V_mem、轴突输出，以及器件外部偏置
//  V_c、V_d、V_th、V_bias；树突/胞体/轴突示意
//  原图：figures/ch15_fig02.png（685×716）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 716, wcm: 13.0)
#let (P, rect, circle, txt, ln, arr, pl, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.pl, kit.u)
#set page(width: 13.0cm, height: 716 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(685, 716), fill: white, stroke: none)

  // 圆角矩形器件框
  rect(190, 200, 590, 520, fill: white, stroke: st(ink, 1.6pt), radius: 26pt)

  // 神经元胞体（星形多边形，灰色）
  let cx = 380
  let cy = 350
  let body = ()
  for i in range(16) {
    let ang = i * 22.5deg
    let r = if calc.rem(i, 2) == 0 { 86 } else { 54 }
    body.push((cx + r * calc.cos(ang), cy + r * calc.sin(ang) * 0.82))
  }
  draw.line(..body.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#b8b8b8"), stroke: st(ink, 1.4pt))
  circle(cx + 6, cy - 6, 10, fill: rgb("#7a7a7a"), stroke: none)

  // 树突分支（左侧与下方）
  draw.line(P(300, 300), P(240, 260), P(205, 270), stroke: st(ink, 1.4pt))
  draw.line(P(310, 370), P(250, 410), P(220, 405), stroke: st(ink, 1.4pt))
  draw.line(P(340, 420), P(310, 460), P(280, 470), stroke: st(ink, 1.4pt))
  // 轴突（右侧水平带状至右边缘）
  draw.line(P(440, 350), P(680, 350), stroke: st(ink, 2pt))
  for i in range(6) {
    let x0 = 470 + i * 34
    draw.line(P(x0, 336), P(x0 + 20, 336), P(x0 + 20, 364), P(x0, 364), close: true, fill: rgb("#c8c8c8"), stroke: st(ink, 1.2pt))
  }

  // 顶部 V_mem 电极（黑色楔形）
  draw.line(P(450, 296), P(476, 296), P(464, 108), close: true, fill: ink, stroke: st(ink, 1pt))
  draw.line(P(464, 108), P(464, 62), stroke: st(ink, 3pt), mark: (end: "stealth", scale: 0.6, fill: ink))
  txt(492, 60, [V], size: 22pt, style: "italic")
  txt(508, 72, [忆阻], size: 15pt, style: "italic")

  // 左侧 I_syn 输入
  draw.line(P(10, 350), P(170, 350), stroke: st(ink, 4pt), mark: (end: "stealth", scale: 0.6, fill: ink))
  txt(76, 314, [I], size: 22pt, style: "italic")
  txt(94, 328, [syn], size: 15pt, style: "italic")

  // 下方四个偏置输入
  let labels = ([V_c], [V_d], [V_th], [V_bias])
  for (i, lab) in labels.enumerate() {
    let x = 268 + i * 86
    draw.line(P(x, 700), P(x, 526), stroke: st(ink, 4pt), mark: (end: "stealth", scale: 0.55, fill: ink))
    txt(x, 640, lab, size: 14pt, style: "italic")
  }
})