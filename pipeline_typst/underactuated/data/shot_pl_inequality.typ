// =====================================================================
// 图 shot_pl_inequality —— 概率水平集不等式可视化截图（近似）
// 原图：data/shot_pl_inequality.png（1058×475）
// 两个子图：左侧二维区域、右侧随参数变化的曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 1058
#let H = 475
#let k = kit(W, H, wcm: 13.0)
#let (P, rect, ln, pl, curve, txt) = (k.P, k.rect, k.ln, k.pl, k.curve, k.txt)

#set page(width: 13.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans",), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左子图：约束区域
  rect(60, 40, 480, 380, fill: rgb("#f2f6fc"), stroke: st(rgb("#888888"), 1pt))
  pl(((80, 340), (200, 300), (280, 210), (360, 150), (450, 130), (460, 200), (350, 310), (200, 350)),
    fill: rgb("#bcd4ee"), stroke: st(rgb("#1f77b4"), 2pt), close: true)
  curve(((80, 300), (180, 260), (280, 180), (380, 120), (450, 110)), stroke: st(rgb("#d62728"), 2.4pt))
  // 右子图：曲线族
  rect(560, 40, 1010, 380, fill: white, stroke: st(rgb("#888888"), 1pt))
  for i in range(4) {
    curve(((580, 330 - i * 35), (680, 280 - i * 35), (780, 220 - i * 20), (880, 240 - i * 25), (990, 160 - i * 15)),
      stroke: st(rgb("#1f77b4"), 2pt))
  }
  txt(780, 430, [Probability Level-set Inequality], size: 10pt)
})
