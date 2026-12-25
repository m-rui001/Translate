// =============================================================
// 图 ch08_fig4 —— 凝胶电极、橡胶垫与连接器尺寸及人体模型上的放置位置
// 原图：ch08_fig4.jpg（1200×523）
// 说明：示意结构按原图量取；人体模型为手工编码的矢量近似。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1200
#let H = 523
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 4.6pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 凝胶与橡胶垫尺寸 ============
  txt(180, 18, "(a)", size: 7.5pt, weight: "bold")
  // 蓝色凝胶块
  rect(68, 55, 292, 245, fill: rgb("#b6cde6"), stroke: st(rgb("#7a97b5"), 1pt))
  arr((68, 38), (292, 38), scale: 0.8, both: true); txt(180, 26, "5 cm", size: 5.8pt)
  arr((48, 55), (48, 245), scale: 0.8, both: true); txt(30, 150, "5 cm", size: 5.8pt, angle: -90deg)
  txt(180, 270, "凝胶", size: 6.1pt)
  // 灰色橡胶垫
  rect(65, 310, 297, 455, fill: rgb("#c9c9c9"), stroke: st(ink, 1pt))
  arr((65, 293), (297, 293), scale: 0.8, both: true); txt(180, 281, "4.9 cm", size: 5.8pt)
  arr((45, 310), (45, 455), scale: 0.8, both: true); txt(27, 382, "4.9 cm", size: 5.8pt, angle: -90deg)
  txt(180, 478, "橡胶垫", size: 6.1pt)
  arr((175, 395), (225, 395), scale: 0.8, both: true); txt(200, 383, "0.9 cm", size: 4.6pt)
  arr((168, 380), (168, 430), scale: 0.8, both: true); txt(150, 408, "1.2 cm", size: 4.6pt)
  txt(265, 425, "0.5 cm", size: 4.2pt)
  // 电极薄层小条
  pl(((20,495),(360,495),(360,512),(20,512)), fill: rgb("#b6cde6"), stroke: st(ink, 0.8pt), close: true)
  arr((20, 485), (20, 520), scale: 0.7, both: true); txt(75, 508, "1 mm", size: 4.2pt)
  txt(5, 500, "2.5 mm", size: 5.4pt)

  // ============ (b) 人体模型上的放置位置 ============
  txt(600, 18, "(b)", size: 7.5pt, weight: "bold")
  let skin = rgb("#e6b27a"); let skin2 = rgb("#d99b63")
  let red = rgb("#d62728"); let blk = rgb("#222222")
  // 两行躯干（背侧），三列
  for row in range(2) {
    let y0 = 45 + row * 245
    for col in range(3) {
      let cx = 600 + col * 190
      // 躯干剪影
      pl(((cx - 58,y0+15),(cx - 22,y0+5),(cx - 12,y0+60),(cx - 20,y0+120),(cx - 10,y0+205),(cx+35,y0+205),(cx+25,y0+120),(cx+30,y0+55),(cx+55,y0+15),(cx+38,y0+5),(cx+15,y0+20),(cx - 18,y0+20),(cx - 38,y0+4)), fill: skin, stroke: st(rgb("#b47a45"), 0.8pt), close: true)
      // 肩胛高光
      ell(k, cx - 12, y0+85, 16, 28, fill: rgb("#f0c08e"), stroke: none)
      ell(k, cx+18, y0+100, 14, 24, fill: skin2, stroke: none)
    }
  }
  // 用于放置标签的电极片（顶端一行与底端一行）
  let pads = (
    (1, 0, -42, 40, "rD", false), (1, 0, -40, 105, "T10", true),
    (0, 0, 25, 40, "T10", true),
    (0, 1, 15, 45, "rD", false), (0, 1, 15, 110, "L2", true),
    (1, 1, -35, 45, "C7", true), (2, 1, -35, 45, "C4", true))
  for (col, row, dx, dy, lab, isred) in pads {
    let cx = 600 + col * 190
    let yy = 45 + row * 245 + dy
    rect(cx - 8, yy, cx + 8, yy + 26, fill: if isred { red } else { blk }, stroke: none)
    txt(cx - 14, yy + 12, lab, size: 5.2pt, anchor: "east")
  }
  // 右侧小图：头颈部示意图
  for (yy, lab1, lab2) in ((60, "C7", "rD"), (170, "C7", "/CMA"), (280, "C4", "/CMA"), (390, "C3", "T3")) {
    ell(k, 1040, yy+40, 42, 52, fill: skin, stroke: st(rgb("#b47a45"), 0.7pt))
    pl(((1005, yy+75),(1015, yy+130),(1068, yy+130),(1080, yy+75)), fill: skin, stroke: st(rgb("#b47a45"), 0.7pt), close: true)
    rect(1010, yy+68, 1023, yy+93, fill: ink, stroke: none); txt(1028, yy+80, lab1, size: 5.0pt)
    if lab2 == "rD" { rect(1068, yy+76, 1081, yy+101, fill: ink, stroke: none); txt(1085, yy+88, "rD", size: 5.0pt) }
    else { txt(1062, yy+88, lab2, size: 4.6pt) }
  }
})
