// 图 2.34 —— 突变按谱系首次成为群体 MRCA 的时间在不同时间固定
// 原图 3123×1546，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3123
#let H = 1546
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let rd = rgb("#e04a3a")
  let bl = rgb("#3050d8")
  let gr = rgb("#2fa548")
  let gy = rgb("#555555")
  let orn = rgb("#e8a21e")
  // 画树辅助：叶在右侧 x=2550
  let ly = (70, 130, 190, 250, 330, 400, 470, 540, 620, 700)
  // 背景主干
  ln((20, 380), (1180, 380), stroke: st(rd, 4pt))
  circle(150, 382, 14, fill: bl)
  circle(680, 380, 14, fill: bl)
  circle(1320, 380, 14, fill: bl)
  // 上部分支（灰色 + 橙）
  ln((720, 380), (720, 200), stroke: st(gy, 3.2pt))
  ln((720, 200), (1130, 200), stroke: st(gy, 3.2pt))
  circle(800, 200, 11, fill: orn)
  ln((1130, 200), (1130, 80), stroke: st(gy, 3.2pt)); ln((1130, 80), (2500, 80), stroke: st(gy, 3.2pt))
  ln((1130, 200), (1130, 300), stroke: st(gy, 3.2pt))
  ln((1130, 300), (1960, 300), stroke: st(rd, 3.2pt))
  circle(1150, 300, 11, fill: orn)
  // 右侧主干（红）
  ln((1320, 380), (1320, 300), stroke: st(rd, 3.2pt))
  circle(1430, 300, 11, fill: orn)
  ln((1320, 380), (1320, 520), stroke: st(rd, 3.2pt)); ln((1320, 520), (2400, 520), stroke: st(rd, 3.2pt))
  circle(1330, 520, 11, fill: orn)
  // 右侧细分
  ln((1960, 300), (1960, 180), stroke: st(rd, 3.2pt)); ln((1960, 180), (2300, 180), stroke: st(rd, 3.2pt))
  ln((1960, 180), (1960, 250), stroke: st(rd, 3.2pt))
  ln((1960, 300), (1960, 380), stroke: st(rd, 3.2pt)); ln((1960, 380), (2300, 380), stroke: st(rd, 3.2pt))
  ln((2300, 180), (2300, 120), stroke: st(rd, 3.2pt)); ln((2300, 120), (2500, 120), stroke: st(rd, 3.2pt))
  ln((2300, 180), (2300, 230), stroke: st(rd, 3.2pt)); ln((2300, 230), (2500, 230), stroke: st(rd, 3.2pt))
  circle(2130, 385, 11, fill: gr)
  ln((2300, 380), (2300, 320), stroke: st(rd, 3.2pt)); ln((2300, 320), (2500, 320), stroke: st(rd, 3.2pt))
  ln((2300, 380), (2300, 440), stroke: st(rd, 3.2pt)); ln((2300, 440), (2500, 440), stroke: st(rd, 3.2pt))
  // 分支中部（灰）
  ln((2300, 150), (2300, 260), stroke: st(rd, 3.2pt))
  ln((2380, 260), (2380, 380), stroke: st(rd, 3.2pt))
  ln((2400, 520), (2400, 620), stroke: st(rd, 3.2pt)); ln((2400, 620), (2500, 620), stroke: st(rd, 3.2pt))
  ln((2400, 520), (2400, 560), stroke: st(rd, 3.2pt)); ln((2400, 560), (2500, 560), stroke: st(rd, 3.2pt))
  circle(2410, 520, 11, fill: orn)
  ln((2500, 520), (2500, 700), stroke: st(rd, 3.2pt))
  // 右侧叶
  for (i, y) in ly.enumerate() {
    circle(2550, y, 9, stroke: st(rd, 3pt))
  }
  // 左侧多处灰色小树（简化为线）
  for (x, y) in ((2300, 330), (2300, 470), (2380, 400), (2450, 180), (2450, 250), (2450, 600), (2280, 690)) {
    circle(x, y, 9, stroke: st(gy, 2.4pt))
  }
  // 文字标注
  txt(350, 500, "该突变在此固定", size: 15pt, fill: bl)
  ln((330, 520), (760, 520), stroke: st(bl, 2.4pt))
  curve(((350, 490), (300, 420), (300, 340), (330, 300), (300, 260), (300, 220), (330, 200)), stroke: st(bl, 3pt), mark: (end: "stealth", scale: 0.7, fill: bl))
  txt(1020, 720, "该突变在此固定", size: 15pt, fill: bl)
  ln((1010, 740), (1580, 740), stroke: st(bl, 2.4pt))
  curve(((1030, 700), (1000, 620), (1050, 540), (1200, 480), (1280, 430)), stroke: st(bl, 3pt), mark: (end: "stealth", scale: 0.7, fill: bl))
  txt(2650, 40, "现在", size: 15pt)
  txt(2690, 100, "天", size: 15pt)
  arr((2720, 150), (2720, 210), col: ink, t: 3pt, scale: 0.6)
  curve(((2760, 730), (2850, 760), (2900, 700), (2700, 660), (2560, 700)), stroke: st(bl, 3pt), mark: (end: "stealth", scale: 0.7, fill: bl))
})
