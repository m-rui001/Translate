// 图 1.10 —— 转录：RNA Pol II 沿 DNA 模板生成 mRNA 拷贝
// 原图 2394×975，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 2394
#let H = 975
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let blue = rgb("#2b3fb5")
  let red = rgb("#d94a2b")
  let m = 8pt
  // 转录方向
  txt(1640, 55, "转录", size: m, anchor: "west", weight: "bold")
  arr((1780, 195), (2170, 195), col: ink, t: 2pt, scale: 0.8)
  // DNA 模板：上下两条蓝线
  txt(240, 170, "DNA", size: 9.5pt, fill: blue, anchor: "west", weight: "bold")
  txt(170, 280, "TEMPLATE", size: 9.5pt, fill: blue, anchor: "west", weight: "bold")
  ln((40, 350), (2380, 350), stroke: st(blue, 2.4pt))
  ln((40, 480), (2380, 480), stroke: st(blue, 2.4pt))
  // 碱基对短竖线
  for i in range(46) {
    let x = 70 + i * 50
    if x > 850 and x < 1460 { continue }
    ln((x, 360), (x, 420), stroke: st(blue, 2.2pt))
  }
  // RNA Pol II 灰色团块
  let body = rgb("#9d9aa3")
  curve(((890, 350), (870, 240), (930, 150), (1100, 95), (1300, 75), (1600, 110), (1850, 190), (2080, 330), (2240, 500), (2080, 600), (1800, 640), (1500, 610), (1250, 550), (1050, 480), (950, 410)), fill: body, stroke: st(rgb("#33333a"), 2pt), close: true)
  txt(1120, 175, "RNA Pol II", size: 9pt, fill: rgb("#22222a"), anchor: "west", weight: "bold")
  // 转录泡（DNA 局部解开）
  let bub = rgb("#dfe4f5")
  curve(((880, 350), (980, 300), (1200, 295), (1400, 340), (1460, 430), (1500, 480), (1420, 500), (1220, 495), (1020, 480), (900, 470), (880, 410)), fill: bub, stroke: st(blue, 2pt), close: true)
  // 新生 RNA 红链：从泡内的短片段延伸到左下
  curve(((1230, 410), (1350, 400), (1480, 420)), stroke: st(red, 2.2pt))
  for i in range(9) {
    ln((1260 + i * 22, 415), (1260 + i * 22, 465), stroke: st(red, 2pt))
  }
  // RNA 尾链向左下延伸
  curve(((1230, 415), (1180, 480), (1050, 560), (850, 650), (600, 735), (380, 780), (150, 770)), stroke: st(red, 2.4pt))
  txt(500, 850, "RNA 拷贝", size: 9.5pt, fill: red, anchor: "west", weight: "bold")
})
