// 图 2.53 接收机面板与模拟/数字混合电路（局部）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 619 / 259, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(259, 619, wcm: 14)
  bg()
  // 顶部收音机面板圆盘
  circ(130, 115, 82, fill: white, lw: 1.2)
  // 三个红色/黄色嗡鸣圆
  for (cx, cy) in ((100, 72), (160, 72), (130, 150)) {
    circ(cx, cy, 20, fill: white, stroke: red, lw: 0.8)
    pl(((cx - 12, cy - 6), (cx + 10, cy - 10), (cx + 12, cy + 4), (cx - 10, cy + 8), (cx - 12, cy - 6)), stroke: yellow, lw: 1.2)
  }
  // 指针/刻度
  ln(130, 100, 130, 122, lw: 1.2)
  ln(112, 120, 124, 132, lw: 1.2)
  ln(148, 120, 136, 132, lw: 1.2)
  // 四角灰色矩形（扬声器/电池）
  for (x, y, a) in ((28, 20, -30deg), (200, 22, 30deg)) {
    pl(((x, y), (x + 34, y), (x + 40, y + 30), (x + 6, y + 30)), close: true, fill: rgb("#c8c8c8"), stroke: ink, lw: 0.8)
  }
  rect(105, 205, 160, 240, fill: rgb("#c8c8c8"), stroke: ink, lw: 0.8)

  // 下方蓝色逻辑电路
  let c = rgb("#2b4fa8")
  // 左列输入半圆
  let inp(y, lab) = {
    circ(12, y, 13, fill: white, stroke: c, lw: 0.8)
    txt(30, y, lab, px: 26, style: "italic")
  }
  inp(290, $t_3$)
  inp(371, $t_2$)
  inp(450, $t_1$)
  inp(520, $f_3$)
  inp(555, $f_2$)
  inp(592, $f_1$)
  // 右列三个方框
  rect(218, 470, 252, 510, fill: white, stroke: c, lw: 0.8)
  rect(162, 525, 196, 565, fill: white, stroke: c, lw: 0.8)
  rect(76, 570, 110, 610, fill: white, stroke: c, lw: 0.8)
  // 蓝色连线
  ln(18, 290, 235, 290, stroke: c, lw: 0.8)
  arr(235, 290, 235, 468, col: c, lw: 0.8, scale: 0.3)
  ln(18, 371, 180, 371, stroke: c, lw: 0.8)
  arr(180, 371, 180, 523, col: c, lw: 0.8, scale: 0.3)
  ln(18, 450, 94, 450, stroke: c, lw: 0.8)
  arr(94, 450, 94, 568, col: c, lw: 0.8, scale: 0.3)
  ln(18, 520, 218, 520, stroke: c, lw: 0.8)
  arr(218, 520, 218, 508, col: c, lw: 0.8, scale: 0.3)
  ln(18, 555, 76, 555, stroke: c, lw: 0.8)
  arr(76, 555, 76, 568, col: c, lw: 0.8, scale: 0.3)
  ln(18, 592, 162, 592, stroke: c, lw: 0.8)
  arr(162, 592, 162, 563, col: c, lw: 0.8, scale: 0.3)
})
