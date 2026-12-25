// =====================================================================
// 图 shot_cubic_bistable —— 双稳态势能曲线截图（近似）
// 原图：data/shot_cubic_bistable.png（397×375）
// 双井势能 U(x)=a x^4 - b x^2 与滑块/播放控件。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 397
#let H = 375
#let k = kit(W, H, wcm: 8.0)
#let (P, rect, circle, ln, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.pl, k.curve, k.txt)

#set page(width: 8.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans",), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴
  ln((40, 210), (360, 210), stroke: st(ink, 1.2pt))
  ln((200, 30), (200, 310), stroke: st(ink, 1.2pt))
  // 双井曲线
  curve(((50, 60), (100, 250), (150, 290), (200, 170), (250, 290), (300, 250), (350, 60)), stroke: st(rgb("#1f77b4"), 3pt))
  // 两个极小值标记
  circle(150, 290, 5, fill: rgb("#d62728"), stroke: none)
  circle(250, 290, 5, fill: rgb("#d62728"), stroke: none)
  // 底部控件条
  rect(0, 330, W, H, fill: rgb("#eef1f5"), stroke: none)
  rect(30, 348, 340, 353, fill: rgb("#9aa5b8"), stroke: none, radius: 2pt)
  circle(185, 350, 7, fill: rgb("#333333"), stroke: none)
})
