// 吸引子盆地（含轨迹颜色：early minus 红/黄，late plus 青/绿）
#set page(width: 12cm, height: 9.18cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 336
#let H = 257
#let K = kit(W, H, wcm: 12.0)
#let (P, curve, arr, txt) = (K.P, K.curve, K.arr, K.txt)
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  // 坐标轴
  arr((58, 138), (58, 26), scale: 0.5)
  arr((58, 180), (216, 224), scale: 0.5)
  arr((58, 180), (104, 220), scale: 0.5)
  txt(50, 86, [能量], angle: -90deg, size: 9pt)
  txt(132, 218, [状态 x], size: 9pt)
  txt(104, 150, [状态 y], size: 9pt, angle: -36deg)
  // 盆地椭圆轮廓（紫色）
  for i in range(3) {
    let rx = 140 - i * 24
    let ry = 42 - i * 7
    draw.circle(P(154, 118 + i * 8), radius: rx * K.u, fill: none, stroke: st(rgb("#7d3c98"), 1.1pt))
  }
  // 漏斗
  curve(((122, 108), (136, 148), (158, 176), (178, 148), (190, 108)), stroke: st(rgb("#7d3c98"), 1.2pt), fill: rgb("#d22acd44"), close: true)
  draw.circle(P(158, 160), radius: 3.5 * K.u, fill: rgb("#6d1b7b"), stroke: none)
  // 彩色轨迹：红色 early minus + 黄色箭头
  curve(((110, 108), (130, 100), (150, 106), (162, 120), (148, 140), (138, 150)), stroke: st(rgb("#e53935"), 1.6pt))
  curve(((138, 150), (142, 158), (152, 162), (158, 160)), stroke: st(rgb("#43a047"), 1.6pt))
  // 青色 late plus 从右侧入
  curve(((204, 162), (186, 166), (170, 168), (160, 164)), stroke: st(rgb("#00acc1"), 1.6pt))
  // 标注
  txt(150, 24, [吸引子盆地], size: 10pt)
  arr((108, 32), (104, 78), t: 0.7pt, scale: 0.45)
  arr((184, 32), (190, 78), t: 0.7pt, scale: 0.45)
  txt(156, 68, [轨迹], size: 10pt, angle: -10deg)
  txt(196, 102, [早期减], size: 10pt, anchor: "start")
  arr((190, 120), (168, 116), t: 0.7pt, scale: 0.45)
  txt(196, 154, [晚期加], size: 10pt, anchor: "start")
  arr((190, 166), (176, 166), t: 0.7pt, scale: 0.45)
})
