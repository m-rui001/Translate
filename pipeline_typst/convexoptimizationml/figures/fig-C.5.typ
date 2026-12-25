// 图 C.5 两层全连接神经网络：输入 784、隐藏 500、输出 10
#set page(width: 12cm, height: 9.74cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 659
#let Hpx = 535
#let u = 12cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 节点坐标
  let in-ys = ()
  for k in range(0, 20) { in-ys.push(12 + k * 23.3) }
  in-ys.push(505)
  let hd-ys = ()
  for k in range(0, 20) { hd-ys.push(24 + k * 25.5) }
  let out-ys = ()
  for k in range(0, 10) { out-ys.push(34 + k * 52.2) }

  // 全连接权重线
  for y1 in in-ys {
    for y2 in hd-ys {
      seg(165, y1, 373, y2, color: rgb(120, 120, 120, 110), thick: 0.35pt)
    }
  }
  for y1 in hd-ys {
    for y2 in out-ys {
      seg(407, y1, 624, y2, color: rgb(120, 120, 120, 110), thick: 0.35pt)
    }
  }

  // 输入节点与标签
  for (k, yy) in in-ys.enumerate() {
    if k < 20 {
      lbl(130, yy + 4, [像素 #(k + 1)], size: 11pt, anchor: "east")
      arr(132, yy, 151, yy, color: ink, thick: 0.8pt, scale: 0.2)
      circ(158, yy, 5.5, fill: white, stroke-color: ink, thick: 1.1pt)
    }
  }
  lbl(145, 480, [$dots.v$], size: 15pt)
  lbl(130, 509, [像素 784], size: 11pt, anchor: "east")
  arr(132, 505, 151, 505, color: ink, thick: 0.8pt, scale: 0.2)
  circ(158, 505, 5.5, fill: white, stroke-color: ink, thick: 1.1pt)

  // 隐藏层与输出层节点
  for yy in hd-ys { circ(390, yy, 17, fill: white, stroke-color: ink, thick: 1.5pt) }
  for yy in out-ys { circ(641, yy, 17, fill: white, stroke-color: ink, thick: 1.5pt) }
})
