// =====================================================================
// 图 ch01_fig06 —— 三层神经网络结构与权重符号
// 原图 806×472：3 输入 → 2 隐藏 → 1 输出，标出权重 w_1^(ij)、w_2^(ij)
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 806
#let H = 472
#let wcm = 13.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let inp = ((186, 42), (186, 194), (186, 348))
#let hid = ((412, 104), (412, 252))
#let out = (630, 178)
#let r = 25

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 全连接线：输入→隐藏
  for i in range(3) {
    for j in range(2) { ln((inp.at(i), hid.at(j)), stroke: 0.8pt) }
  }
  // 隐藏→输出
  for j in range(2) { ln((hid.at(j), out), stroke: 0.8pt) }

  // 输入节点与标签
  let xl = ($x_m^((1))$, $x_m^((2))$, $x_m^((3))$)
  for i in range(3) {
    circ(inp.at(i).at(0), inp.at(i).at(1), r, fill: rgb("#a8d8ea"), stroke: none)
    arr((96, inp.at(i).at(1)), (inp.at(i).at(0) - r - 8, inp.at(i).at(1)), stroke: 0.9pt, scale: 0.6)
    txt(28, inp.at(i).at(1), xl.at(i), size: 13pt, anchor: "west")
  }
  // 隐藏节点
  for j in range(2) { circ(hid.at(j).at(0), hid.at(j).at(1), r, fill: rgb("#d9d9d9"), stroke: none) }
  // 输出节点与 y
  circ(out.at(0), 178, r, fill: rgb("#ffe699"), stroke: none)
  arr((out.at(0) + r + 8, 178), (740, 178), stroke: 0.9pt, scale: 0.6)
  txt(764, 178, [$y$], size: 14pt, style: "italic")

  // 权重标注（输入→隐藏，上标为源节点、下标为目标节点权重组 1）
  txt(266, 58, [$w_1^(11)$], size: 10pt)
  txt(300, 120, [$w_1^(12)$], size: 10pt)
  txt(244, 132, [$w_1^(21)$], size: 10pt)
  txt(262, 198, [$w_1^(22)$], size: 10pt)
  txt(244, 312, [$w_1^(31)$], size: 10pt)
  txt(298, 312, [$w_1^(32)$], size: 10pt)
  // 权重标注（隐藏→输出，权重组 2）
  txt(530, 100, [$w_2^(11)$], size: 10pt)
  txt(548, 208, [$w_2^(21)$], size: 10pt)

  // 底部：每层向下箭头与名称
  for c in ((186, "输入层"), (412, "隐藏层"), (630, "输出层")) {
    arr((c.at(0), 386), (c.at(0), 428), stroke: 0.9pt, scale: 0.6)
    txt(c.at(0), 450, c.at(1), size: 12pt, weight: "bold")
  }
})
