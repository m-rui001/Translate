// 图 2.33 —— 固定变异存在于群体 MRCA 中：固定变异（蓝）与 SNP（绿）
// 原图 1418×599，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1418
#let H = 599
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let rd = rgb("#e04a3a")
  let bl = rgb("#3050d8")
  let gr = rgb("#2fa548")
  let o = rgb("#333333")
  // 主干
  ln((20, 210), (400, 210), stroke: st(rd, 3pt))
  circle(160, 210, 9, fill: bl)
  circle(390, 210, 9, fill: bl)
  // 分叉
  ln((400, 210), (400, 60), stroke: st(rd, 3pt)); ln((400, 60), (560, 60), stroke: st(rd, 3pt))
  ln((400, 210), (400, 360), stroke: st(rd, 3pt)); ln((400, 360), (500, 360), stroke: st(rd, 3pt))
  // 上支
  ln((560, 60), (560, 20), stroke: st(rd, 3pt)); ln((560, 20), (720, 20), stroke: st(rd, 3pt)); ln((720, 20), (720, 80), stroke: st(rd, 3pt)); ln((720, 80), (770, 80), stroke: st(rd, 3pt))
  ln((560, 60), (560, 100), stroke: st(rd, 3pt)); ln((560, 100), (700, 100), stroke: st(rd, 3pt)); ln((700, 100), (700, 60), stroke: st(rd, 3pt)); ln((700, 60), (770, 60), stroke: st(rd, 3pt))
  circle(650, 15, 8, fill: gr)
  ln((720, 20), (720, 140), stroke: st(rd, 3pt)); ln((720, 140), (770, 140), stroke: st(rd, 3pt))
  // 中支
  ln((500, 360), (500, 130), stroke: st(rd, 3pt)); ln((500, 130), (560, 130), stroke: st(rd, 3pt))
  ln((560, 130), (560, 260), stroke: st(rd, 3pt)); ln((560, 260), (640, 260), stroke: st(rd, 3pt))
  ln((640, 260), (640, 190), stroke: st(rd, 3pt)); ln((640, 190), (770, 190), stroke: st(rd, 3pt))
  ln((640, 260), (640, 320), stroke: st(rd, 3pt)); ln((640, 320), (770, 320), stroke: st(rd, 3pt))
  circle(560, 250, 8, fill: gr); circle(680, 350, 8, fill: gr)
  ln((640, 320), (640, 400), stroke: st(rd, 3pt)); ln((640, 400), (690, 400), stroke: st(rd, 3pt)); ln((690, 400), (690, 380), stroke: st(rd, 3pt)); ln((690, 380), (770, 380), stroke: st(rd, 3pt))
  // 下支
  ln((500, 360), (500, 440), stroke: st(rd, 3pt)); ln((500, 440), (580, 440), stroke: st(rd, 3pt))
  ln((580, 440), (580, 470), stroke: st(rd, 3pt)); ln((580, 470), (770, 470), stroke: st(rd, 3pt))
  // 右侧叶
  for y in (80, 60, 140, 190, 320, 380, 470) {
    circle(770, y, 6, stroke: st(rd, 2.2pt))
    ln((776, y), (810, y), stroke: st(rd, 2.2pt))
  }
  // 标注
  txt(120, 110, "固定", size: 10pt, fill: bl)
  txt(160, 160, "等位基因", size: 9pt, fill: bl)
  arr((160, 130), (160, 195), col: bl, t: 2pt, scale: 0.5)
  txt(330, 110, "MRCA", size: 10pt)
  arr((330, 135), (390, 195), col: o, t: 2pt, scale: 0.5)
  txt(500, 5, "SNP 位点", size: 10pt, fill: gr)
  arr((490, 25), (475, 45), col: gr, t: 2pt, scale: 0.5)
  txt(860, 5, "现在", size: 10pt)
  txt(870, 40, "天", size: 10pt)
  arr((880, 55), (880, 90), col: o, t: 1.8pt, scale: 0.5)
  // 提示线
  ln((620, 300), (750, 100), stroke: st(o, 1.2pt))
})
