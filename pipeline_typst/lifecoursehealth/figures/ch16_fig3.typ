// ============================================================
//  图 16.3（原 ch16_fig3.png） 早产→急性肾损伤→肾单位减少→
//  肾小球高滤过→高血压/微量白蛋白尿→肾单位丢失与肾小球硬化→
//  慢性肾脏病的流程，以及高滤过反馈回路。
//  原图 920×887；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 920
#let H = 887
#let wcm = 14
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let navy = rgb("#223f66")
  let teal = rgb("#127f96")
  let lteal = rgb("#7fc4d4")
  let lgreen = rgb("#d4e0b2")
  let dgreen = rgb("#9fb073")
  let dred = rgb("#9b2c23")

  let barrow(x, y1, y2, col, sw: 12, hw: 1.7) = {
    let ym = y1 + (y2 - y1) * 0.55
    pl(((x - sw, y1), (x + sw, y1), (x + sw, ym), (x + sw * hw, ym), (x, y2), (x - sw * hw, ym), (x - sw, ym)),
       fill: col, stroke: none, close: true)
  }

  // ---------- 框与箭头 ----------
  rect(280, 25, 630, 105, fill: navy, stroke: none)
  mtext(455, 50, ([早产], [（出生体重 ＜2.5 kg）]), dy: 30, size: 12.0pt, fill: white)

  // 向下粗箭头（早产→NICU）
  pl(((435, 105), (475, 105), (475, 128), (500, 128), (455, 152), (410, 128), (435, 128)), fill: navy, stroke: none, close: true)

  // NICU 大框
  rect(230, 155, 685, 200, fill: lteal, stroke: none)
  rect(230, 200, 685, 295, fill: teal, stroke: none)
  rect(230, 155, 685, 295, fill: none, stroke: st(dgreen, 1.2pt))
  txt(458, 178, [NICU], size: 10.8pt, fill: white, weight: "bold")
  mtext(458, 216, ([肾毒素], [感染], [血流动力学改变], [急性肾损伤]), dy: 20, size: 9.8pt, fill: white)

  // 向下箭头（NICU→肾单位减少）
  pl(((430, 295), (480, 295), (480, 318), (510, 318), (455, 350), (400, 318), (430, 318)), fill: teal, stroke: none, close: true)

  rect(275, 350, 625, 425, fill: navy, stroke: none)
  txt(450, 388, [肾单位减少], size: 12.0pt, fill: white)

  barrow(450, 425, 465, navy, sw: 10, hw: 1.9)

  rect(165, 465, 775, 535, fill: navy, stroke: none)
  txt(470, 500, [肾小球高滤过], size: 12.0pt, fill: white)

  barrow(285, 535, 590, navy, sw: 16, hw: 1.65)
  barrow(640, 535, 590, navy, sw: 16, hw: 1.65)

  rect(100, 590, 450, 652, fill: lgreen, stroke: st(dgreen, 1.2pt))
  txt(275, 621, [高血压], size: 11.0pt)
  rect(475, 590, 825, 652, fill: lgreen, stroke: st(dgreen, 1.2pt))
  txt(650, 621, [微量白蛋白尿], size: 11.0pt)

  barrow(275, 652, 695, lgreen, sw: 15, hw: 1.65)
  barrow(640, 652, 695, lgreen, sw: 15, hw: 1.65)

  rect(250, 695, 700, 762, fill: navy, stroke: none)
  mtext(475, 716, ([肾单位丢失], [肾小球硬化]), dy: 24, size: 11.2pt, fill: white)

  barrow(470, 762, 800, navy, sw: 13, hw: 1.7)

  rect(175, 800, 770, 870, fill: dred, stroke: none)
  txt(472, 835, [慢性肾脏病], size: 13.0pt, fill: white)

  // ---------- 两侧浅绿反馈弧线 ----------
  let ribbon = rgb("#c8d5a0")
  curve(((165, 730), (55, 705), (25, 580), (55, 510), (155, 487)), stroke: st(ribbon, 9pt))
  pl(((170, 487), (130, 465), (132, 512)), fill: ribbon, stroke: none, close: true)
  curve(((880, 730), (900, 680), (905, 560), (875, 500), (795, 487)), stroke: st(ribbon, 9pt))
  pl(((790, 487), (830, 464), (828, 512)), fill: ribbon, stroke: none, close: true)
}, length: 1cm))
