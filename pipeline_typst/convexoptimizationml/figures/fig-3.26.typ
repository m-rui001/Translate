// 图 3.26 两层全连接神经网络（输入 784，隐藏 500，输出 10）
#set page(width: 15cm, height: 9.34cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1063
#let Hpx = 662
#let u = 15cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 输入列节点（示意 784 个像素输入）
  let in-ys = ()
  for k in range(0, 20) { in-ys.push(25 + k * 29.5) }
  let hd-ys = in-ys
  let out-ys = ()
  for k in range(0, 10) { out-ys.push(30 + k * 63) }

  // 全连接权重线（先画淡灰细线）
  for y1 in in-ys {
    for y2 in hd-ys {
      seg(255, y1, 520, y2, color: rgb(120, 120, 120, 125), thick: 0.25pt)
    }
  }
  for y1 in hd-ys {
    for y2 in out-ys {
      seg(520, y1, 780, y2, color: rgb(120, 120, 120, 125), thick: 0.25pt)
    }
  }

  // 输入节点
  for (i, yy) in in-ys.enumerate() {
    circ(255, yy, 10, fill: white, stroke-color: gray, thick: 1.0pt)
  }
  // 输入标签
  lbl(170, in-ys.at(0), [像素 1], size: 12pt, anchor: "east")
  lbl(170, in-ys.at(1), [像素 2], size: 12pt, anchor: "east")
  lbl(170, in-ys.at(2), [像素 3], size: 12pt, anchor: "east")
  lbl(170, in-ys.at(3), [像素 4], size: 12pt, anchor: "east")
  lbl(170, in-ys.at(4), [像素 5], size: 12pt, anchor: "east")
  lbl(170, in-ys.at(5), [像素 6], size: 12pt, anchor: "east")
  lbl(170, in-ys.at(6), [像素 7], size: 12pt, anchor: "east")
  lbl(170, in-ys.at(7), [像素 8], size: 12pt, anchor: "east")
  lbl(170, (in-ys.at(8) + in-ys.at(9)) / 2, [$dots.v$], size: 14pt, anchor: "east")
  lbl(170, in-ys.at(19), [像素 784], size: 12pt, anchor: "east")

  // 隐藏节点
  for yy in hd-ys { circ(520, yy, 10, fill: white, stroke-color: gray, thick: 1.0pt) }
  // 输出节点
  for yy in out-ys { circ(780, yy, 10, fill: white, stroke-color: gray, thick: 1.0pt) }

  // ReLU 与 softmax 竖条
  draw.rect(P(548, 12), P(562, 606), fill: rgb("#2f4fe0"), stroke: none)
  draw.rect(P(815, 12), P(829, 606), fill: rgb("#d62b2b"), stroke: none)
  lbl(455, 640, [ReLU 激活], size: 13pt, fill: rgb("#2f4fe0"))
  lbl(900, 640, [softmax 激活], size: 13pt, fill: rgb("#d62b2b"))
})
