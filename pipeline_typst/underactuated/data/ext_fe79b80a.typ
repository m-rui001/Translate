// =====================================================================
// 图 ext_fe79b80a —— 外部装置照片（矢量示意近似）
// 原图：data/ext_fe79b80a.jpg（500×500）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 500
#let H = 500
#let k = kit(W, H, wcm: 8.0)
#let (P, circle, rect, pl, ln, txt) = (k.P, k.circle, k.rect, k.pl, k.ln, k.txt)

#set page(width: 8.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans",), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#efefef"), stroke: none)
  // 圆形转盘装置
  circle(250, 240, 185, fill: rgb("#dedede"), stroke: st(rgb("#555555"), 6pt))
  circle(250, 240, 145, fill: rgb("#f8f8f8"), stroke: st(rgb("#888888"), 3pt))
  circle(250, 240, 35, fill: rgb("#444444"), stroke: none)
  // 辐条与把手
  for i in range(6) {
    let a = i * 60deg
    let x = 250 + 120 * calc.cos(a)
    let y = 240 + 120 * calc.sin(a)
    ln((250, 240), (x, y), stroke: st(rgb("#777777"), 8pt))
    circle(x, y, 18, fill: rgb("#b03030"), stroke: none)
  }
  // 底座
  rect(120, 425, 380, 465, fill: rgb("#555555"), stroke: none, radius: 6pt)
})
