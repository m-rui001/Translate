// 图 2.52 —— 带基因转换的重组简化模型：A. 双链断裂 B. 切除与链侵入 C. 交叉伴转换 D. 仅基因转换
// 原图 3577×1187，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3577
#let H = 1187
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let bl = rgb("#2b4fd8")
  let rd = rgb("#e0503a")
  let o = rgb("#222222")
  let h = 11pt
  txt(20, 60, "A. 双链断裂", size: h, anchor: "west")
  txt(2200, 60, "C. 交叉伴基因转换", size: h, anchor: "west")
  txt(20, 700, "B. 切除与链侵入", size: h, anchor: "west")
  txt(2200, 700, "D. 仅基因转换", size: h, anchor: "west")
  // A 四行
  let row(y, col, x0, x1) = ln((x0, y), (x1, y), stroke: st(col, 9pt))
  row(180, bl, 40, 800); row(250, bl, 40, 800)
  row(330, rd, 40, 800); row(400, rd, 40, 800)
  // 断裂缺口
  rect(560, 160, 640, 420, fill: white, stroke: none)
  // 箭头
  arr((900, 460), (900, 660), col: o, t: 5pt, scale: 1.0)
  // B
  row(780, bl, 40, 560); row(858, bl, 800, 1200)
  row(880, bl, 40, 330); row(890, bl, 1050, 1400)
  row(960, rd, 40, 1400); row(1040, rd, 40, 1400)
  // 链侵入（红蓝色叠）
  row(930, bl, 330, 800)
  ln((330, 935), (760, 935), stroke: st(bl, 9pt))
  // 斜箭头到右
  arr((1300, 800), (1600, 380), col: o, t: 5pt, scale: 1.0)
  arr((1300, 800), (1600, 1080), col: o, t: 5pt, scale: 1.0)
  // C 四行
  row(240, rd, 2200, 3080); row(320, rd, 2200, 3080)
  row(400, bl, 2200, 3080); row(470, bl, 2200, 3080)
  // 左侧转换片段（红色变成蓝色）
  rect(2700, 370, 2940, 440, fill: white, stroke: none)
  row(405, rd, 2700, 2940)
  // D
  row(840, bl, 2200, 3200); row(915, bl, 2200, 3200)
  row(990, bl, 2200, 2440); row(990, rd, 2440, 2640); row(990, bl, 2640, 3200)
  row(1070, bl, 2200, 2440); row(1070, rd, 2440, 2640); row(1070, bl, 2640, 3200)
})
