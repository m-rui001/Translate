// 图 3.27 输出层的 Softmax 激活
#set page(width: 12.6cm, height: 9.72cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 877
#let Hpx = 676
#let u = 12.6cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  let ys = ()
  for k in range(0, 10) { ys.push(50 + k * 63) }
  // 连接线
  for y1 in ys {
    for y2 in ys {
      seg(68, y1, 850, y2, color: rgb(160, 160, 160, 150), thick: 0.55pt)
    }
  }
  // 输入 z 与输出 \hat y 节点
  for (k, yy) in ys.enumerate() {
    circ(68, yy, 27, fill: white, stroke-color: ink, thick: 1.8pt)
    lbl(68, yy, [$z_#(k + 1)$], size: 13pt)
    circ(850, yy, 27, fill: white, stroke-color: ink, thick: 1.8pt)
    lbl(850, yy, [$hat(y)_#(k + 1)$], size: 12pt)
  }

  // 红色 softmax 框
  box-rect(145, 25, 650, 625, fill: none, stroke-color: rgb("#d62b2b"), thick: 2.4pt, radius: 14)

  // 公式内容（缩放到红框内）
  lbl(470, 150, [$"softmax":$], size: 20pt)
  lbl(470, 300, [$hat(y)_k = frac(e^(z_k), sum_(l=1)^10 e^(z_l)), quad k = 1, ..., 10$], size: 17pt)
  lbl(470, 430, [$sum_(k=1)^10 hat(y)_k = 1$], size: 19pt)
  lbl(470, 545, [其中 $hat(y)_k in (0, 1)$ 表示属于第 $k$ 类的概率], size: 13pt)
})
