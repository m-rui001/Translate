// =====================================================================
// 图 ch01_fig12 —— 循环神经网络（RNN）按时间展开结构
// 原图 924×282：x_(t-1), x_t, x_(t+1) 输入，隐藏状态 h 横向传递，输出 y
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 924
#let H = 282
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 三个时间步的中心 x 坐标
#let xs = (180, 462, 744)
#let blue = rgb("#4a86e8")
#let green = rgb("#6aa84f")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 隐藏状态横向传递（蓝色箭头）
  for i in range(2) {
    arr((xs.at(i) + 38, 128), (xs.at(i + 1) - 38, 128), stroke: 1.8pt, fill: blue, scale: 0.8)
  }
  // 每个时间步：输入 x、隐藏单元 h（绿圆）、输出 y（蓝圆）
  let sub = ($t-1$, $t$, $t+1$)
  for i in range(3) {
    let x = xs.at(i)
    // 隐藏单元
    circ(x, 128, 34, fill: rgb("#b6d7a8"), stroke: 0.8pt)
    txt(x, 128, [$h_#(sub.at(i))$], size: 11pt)
    // 输入节点与箭头
    circ(x, 228, 24, fill: rgb("#fff2cc"), stroke: 0.8pt)
    txt(x, 228, [$x_#(sub.at(i))$], size: 10pt)
    arr((x, 204), (x, 162), stroke: 1pt, scale: 0.55)
    // 输出箭头与 y
    arr((x, 94), (x, 60), stroke: 1pt, scale: 0.55)
    txt(x, 42, [$y_#(sub.at(i))$], size: 10pt)
  }
})
