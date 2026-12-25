// =====================================================================
//  图 ch15_fig04 —— 神经元通过突触电流 I_syn 与轴突输出 I_axon 互连
//  单个输入神经元分叉驱动两个下游神经元（树突接收 I_syn、膜电位 V_mem），
//  保留输入 I_syn → 轴突 I_axon 的传递关系
//  原图：figures/ch15_fig04.png（685×232）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 232, wcm: 14.0)
#let (P, rect, circle, txt, ln, arr, pl, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.pl, kit.u)
#set page(width: 14.0cm, height: 232 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

// 简化神经元盒：cx,cy 为中心；返回无
#let neuron(cx, cy, w: 180, h: 110) = {
  rect(cx - w / 2, cy - h / 2, cx + w / 2, cy + h / 2, fill: white, stroke: st(ink, 1.2pt), radius: 14pt)
  // 胞体
  let body = ()
  for i in range(12) {
    let ang = i * 30deg
    let r = if calc.rem(i, 2) == 0 { 40 } else { 24 }
    body.push((cx + r * calc.cos(ang), cy + r * calc.sin(ang) * 0.85))
  }
  draw.line(..body.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#b8b8b8"), stroke: st(ink, 1.2pt))
  // 顶部电极与 V_mem
  draw.line(P(cx + 20, cy - 26), P(cx + 34, cy - 26), P(cx + 28, cy - h / 2 + 10), close: true, fill: ink, stroke: st(ink, 0.8pt))
  draw.line(P(cx + 28, cy - h / 2 + 10), P(cx + 28, cy - h / 2 - 16), stroke: st(ink, 2.4pt), mark: (end: "stealth", scale: 0.5, fill: ink))
  txt(cx + 34, cy - h / 2 - 30, [V_mem], size: 9pt, style: "italic")
  // 右侧轴突
  draw.line(P(cx + 44, cy), P(cx + w / 2, cy), stroke: st(ink, 1.6pt))
  // 左树突
  draw.line(P(cx - w / 2 + 4, cy), P(cx - 36, cy), stroke: st(ink, 1.2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(685, 232), fill: white, stroke: none)

  // ================= 左侧主神经元 =================
  neuron(160, 116, w: 190, h: 112)
  draw.line(P(10, 116), P(62, 116), stroke: st(ink, 3pt), mark: (end: "stealth", scale: 0.55, fill: ink))
  txt(44, 86, [I_syn], size: 13pt, style: "italic")
  draw.line(P(256, 116), P(360, 116), stroke: st(ink, 3pt), mark: (end: "stealth", scale: 0.55, fill: ink))
  txt(306, 92, [I_axon], size: 12pt, style: "italic")

  // 分叉到右侧两个神经元
  draw.line(P(360, 116), P(400, 116), stroke: st(ink, 2pt))
  draw.line(P(400, 116), P(400, 56), P(430, 56), stroke: st(ink, 2pt), mark: (end: "stealth", scale: 0.5, fill: ink))
  draw.line(P(400, 116), P(400, 176), P(430, 176), stroke: st(ink, 2pt), mark: (end: "stealth", scale: 0.5, fill: ink))
  txt(382, 42, [I_syn], size: 11pt, style: "italic")
  txt(382, 204, [I_syn], size: 11pt, style: "italic")

  // ================= 右上神经元 =================
  neuron(536, 56, w: 190, h: 98)
  draw.line(P(630, 56), P(674, 56), stroke: st(ink, 3pt), mark: (end: "stealth", scale: 0.5, fill: ink))
  txt(648, 34, [I_axon], size: 10pt, style: "italic")

  // ================= 右下神经元 =================
  neuron(536, 176, w: 190, h: 98)
  draw.line(P(630, 176), P(674, 176), stroke: st(ink, 3pt), mark: (end: "stealth", scale: 0.5, fill: ink))
  txt(648, 158, [I_axon], size: 10pt, style: "italic")
})