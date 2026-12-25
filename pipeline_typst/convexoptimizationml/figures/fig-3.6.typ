// 图 3.6 感知机的架构
#set page(width: 13.4cm, height: 8.2cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 918
#let Hpx = 562
#let u = 13.4cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 神经元梯形
  poly(((95, 10), (615, 135), (615, 410), (95, 558)), fill: white, stroke-color: ink, thick: 2.6pt)
  lbl(18, 42, [神经元], size: 14pt, anchor: "west")

  // 输入向量
  lbl(22, 280, [$x$], size: 19pt)
  arr(42, 280, 88, 280, color: ink, thick: 1.1pt, scale: 0.22)

  // 输入节点（圆形）
  let ys = (70, 160, 280, 360, 440, 495)
  let names = ([$x_1$], [$x_2$], none, none, none, [$x_n$])
  for (i, yy) in ys.enumerate() {
    circ(165, yy, 25, fill: white, stroke-color: ink, thick: 1.6pt)
    if names.at(i) != none {
      lbl(165, yy, names.at(i), size: 14pt)
    }
  }
  // 输入到求和节点的连线
  for yy in ys {
    seg(190, yy, 400, 278, color: ink, thick: 1.0pt)
  }
  // 权重标注
  lbl(270, 118, [$w_1$], size: 14pt)
  lbl(285, 220, [$w_2$], size: 14pt)
  lbl(300, 420, [$w_n$], size: 14pt)

  // 激活大圆
  draw.circle(P(468, 270), radius: 112, fill: white, stroke: (paint: ink, thickness: 1.8pt))
  lbl(480, 190, [$w^T x$], size: 21pt)
  // 求和框与激活框
  box-rect(405, 243, 52, 72, fill: white, stroke-color: ink, thick: 1.4pt)
  lbl(431, 279, [$+$], size: 19pt)
  arr(457, 279, 480, 279, color: ink, thick: 1.0pt, scale: 0.25)
  box-rect(482, 234, 104, 106, fill: white, stroke-color: ink, thick: 1.4pt)
  // 阶跃符号
  seg(505, 315, 545, 315, color: ink, thick: 1.6pt)
  seg(545, 315, 545, 255, color: ink, thick: 1.6pt)
  seg(545, 255, 568, 255, color: ink, thick: 1.6pt)
  lbl(552, 185, [激活], size: 13pt, anchor: "west")

  // 输出
  arr(535, 280, 662, 280, color: ink, thick: 1.2pt, scale: 0.3)
  lbl(680, 280, [$f_w(x)$], size: 20pt, anchor: "west")

  // 分段形式
  lbl(680, 345, [$=$], size: 18pt, anchor: "west")
  draw.line(P(725, 315), P(721, 455), stroke: (paint: ink, thickness: 1.5pt))
  lbl(752, 350, [$1$], size: 18pt)
  lbl(772, 350, [若 $w^T x > "th"$], size: 10pt, anchor: "west")
  lbl(752, 410, [$0$], size: 18pt)
  lbl(786, 410, [其他情况], size: 13pt, anchor: "west")
})
