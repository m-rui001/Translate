// =====================================================================
// 图 ch01_fig14 —— LSTM（长短期记忆网络）单元结构
// 原图 806×587：顶部细胞状态 C_(t-1)→C_t 传送带，遗忘门/输入门/输出门
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 806
#let H = 587
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

// 门与激活函数配色
#let gate = rgb("#f4cccc")
#let act = rgb("#fff2cc")
#let mul = rgb("#fce5cd")
#let add = rgb("#d9ead3")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部细胞状态传送带
  ln(((60, 78), (740, 78)), stroke: 1.4pt)
  arr((60, 78), (60, 78.1), stroke: 1.2pt, scale: 0.6)
  txt(36, 48, [$C_(t-1)$], size: 12pt)
  txt(748, 48, [$C_t$], size: 12pt)
  arr((696, 78), (740, 78), stroke: 1.2pt, scale: 0.6)

  // 遗忘门（左侧）：h_(t-1) 与 x_t 汇入 σ，再乘到细胞状态
  circ(120, 78, 18, fill: mul, stroke: 0.8pt)
  txt(120, 78, [$times$], size: 13pt)
  rect(94, 138, 146, 182, fill: act, stroke: 0.8pt, radius: 3pt)
  txt(120, 160, [$sigma$], size: 14pt)
  txt(184, 108, [$f_t$], size: 10pt)
  arr((120, 182), (120, 100), stroke: 1pt, scale: 0.55)

  // 输入门：σ 与 tanh 两个分支，逐点乘后加到细胞状态
  circ(332, 78, 18, fill: mul, stroke: 0.8pt)
  txt(332, 78, [$times$], size: 13pt)
  circ(332, 162, 18, fill: add, stroke: 0.8pt)
  txt(332, 162, [$+$], size: 15pt)
  rect(300, 220, 352, 264, fill: act, stroke: 0.8pt, radius: 3pt)
  txt(326, 242, [$sigma$], size: 14pt)
  rect(390, 220, 442, 264, fill: act, stroke: 0.8pt, radius: 3pt)
  txt(416, 242, [$tanh$], size: 11pt)
  arr((326, 220), (326, 96), stroke: 1pt, scale: 0.55)
  arr((416, 220), (350, 162), stroke: 1pt, scale: 0.55)
  arr((332, 144), (332, 100), stroke: 1pt, scale: 0.55)
  txt(382, 142, [$i_t$], size: 10pt)
  txt(464, 190, [$tilde(C)_t$], size: 10pt)
  // 输入门乘到细胞状态的支路
  ln(((332, 96), (332, 96)), stroke: 1pt)
  arr((332, 60), (332, 78), stroke: 1pt, scale: 0.55)
  ln(((332, 78), (332, 78)), stroke: 1pt)

  // 输出门：σ 与 tanh(C_t) 相乘得到 h_t
  circ(596, 78, 18, fill: mul, stroke: 0.8pt)
  txt(596, 78, [$times$], size: 13pt)
  circ(560, 300, 18, fill: mul, stroke: 0.8pt)
  txt(560, 300, [$times$], size: 13pt)
  rect(588, 420, 640, 464, fill: act, stroke: 0.8pt, radius: 3pt)
  txt(614, 442, [$sigma$], size: 14pt)
  rect(500, 420, 552, 464, fill: act, stroke: 0.8pt, radius: 3pt)
  txt(526, 442, [$tanh$], size: 11pt)
  arr((614, 420), (566, 318), stroke: 1pt, scale: 0.55)
  arr((526, 420), (526, 354), stroke: 1pt, scale: 0.55)
  arr((560, 282), (560, 256), stroke: 1pt, scale: 0.55)
  ln(((552, 344), (542, 344)), stroke: 1pt)
  txt(534, 372, [$tanh$], size: 9pt)
  txt(668, 330, [$o_t$], size: 10pt)
  ln(((614, 464), (614, 520), (560, 520), (560, 318)), stroke: 1pt)

  // 底部输入 x_t 与 h_(t-1) 分叉到各门
  txt(72, 562, [$x_t$], size: 12pt)
  ln(((96, 540), (96, 490)), stroke: 1pt)
  txt(176, 562, [$h_(t-1)$], size: 12pt)
  ln(((200, 540), (200, 490)), stroke: 1pt)
  // 简化：底部输入总线向三组门馈线
  ln(((96, 500), (640, 500), (640, 464)), stroke: 0.9pt)
  ln(((200, 500), (120, 500), (120, 182)), stroke: 0.9pt)
  ln(((326, 500), (326, 264)), stroke: 0.9pt)
  ln(((416, 500), (416, 264)), stroke: 0.9pt)
  ln(((526, 500), (526, 464)), stroke: 0.9pt)

  // 输出 h_t（右下）
  ln(((560, 318), (700, 318), (700, 360)), stroke: 1.2pt)
  txt(716, 360, [$h_t$], size: 12pt)
})
