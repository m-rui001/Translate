// ============================================================
//  图：视觉皮层神经元的线条感受野（FoN_OER_23-8_CNS-Visual-Line-Receptive-Field，1281x~650）
//  上：丘脑三个同心圆感受野（星形细胞）汇聚到视觉皮层细胞；
//  下：丘脑三个感受野竖向排列，汇聚到视觉皮层的一个方向选择性细胞。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 650 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 同心圆感受野（灰黑环）
#let rfund(cx, cy, r: 36) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#3a3a3a"), stroke: 1.6pt + black)
  draw.circle(P(cx, cy), radius: r * 0.62 * u, fill: rgb("#8a8a8a"), stroke: 1.2pt + black)
  draw.circle(P(cx, cy), radius: r * 0.28 * u, fill: rgb("#c8c8c8"), stroke: 1.0pt + black)
}
// 星形细胞
#let star(cx, cy, r: 26) = {
  let pts = ()
  for i in range(10) {
    let rr = if calc.rem(i, 2) == 0 { r } else { r * 0.45 }
    let a = i * 36deg - 90deg
    pts.push(P(cx + calc.cos(a) * rr, cy + calc.sin(a) * rr))
  }
  draw.line(..pts, close: true, fill: white, stroke: 1.6pt + black)
  draw.circle(P(cx, cy), radius: 0.045, fill: black, stroke: none)
}
// 皮层细胞（圆角长方形双线）
#let cortex-cell(cx, cy, w: 150, h: 70) = {
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), radius: 0.35, fill: rgb("#4a4a4a"), stroke: 2pt + black)
  draw.rect(P(cx - w / 2 + 12, cy - h / 2 + 12), P(cx + w / 2 - 12, cy + h / 2 - 12), radius: 0.28, fill: rgb("#9a9a9a"), stroke: 1.4pt + black)
  draw.rect(P(cx - w / 2 + 26, cy - h / 2 + 24), P(cx + w / 2 - 26, cy + h / 2 - 24), radius: 0.22, fill: white, stroke: 1.2pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 650), fill: white, stroke: none)

  // ---------- 上排 ----------
  T(P(250, 45), [丘脑], size: 11pt)
  T(P(530, 45), [视觉皮层], size: 11pt)
  // 丘脑感受野（横向排列三个）
  for i in range(3) { rfund(190 + i * 72, 115) }
  // 三个星形细胞
  for i in range(3) { star(190 + i * 72, 185) }
  // 视觉皮层细胞
  cortex-cell(530, 115, w: 180, h: 76)
  star(500, 200)
  star(580, 200)
  // 汇聚箭头：自星形细胞弯向皮层细胞下方
  draw.bezier(P(190, 210), P(360, 280), P(280, 270), P(440, 250), stroke: 1.8pt + black)
  draw.bezier(P(262, 210), P(400, 250), P(330, 240), P(450, 225), stroke: 1.8pt + black)
  draw.bezier(P(334, 210), P(430, 235), P(380, 225), P(470, 220), stroke: 1.8pt + black)
  ARR(P(440, 250), P(500, 225), stroke: 1.8pt + black, scale: 0.4)
  // 轴突离开
  draw.bezier(P(620, 120), P(640, 175), P(640, 140), P(635, 160), stroke: 1.8pt + black)

  // ---------- 下排 ----------
  // 丘脑感受野（竖向排列三个）
  let ys = (330, 400, 470)
  for y in ys { rfund(150, y, r: 34) }
  for y in ys { star(225, y + 6) }
  // 视觉皮层细胞（竖向）
  cortex-cell(430, 420, w: 72, h: 160)
  star(390, 380)
  star(390, 470)
  // 汇聚箭头
  draw.bezier(P(240, 330), P(350, 360), P(290, 350), P(370, 380), stroke: 1.8pt + black)
  draw.bezier(P(240, 400), P(350, 410), P(290, 405), P(370, 410), stroke: 1.8pt + black)
  draw.bezier(P(240, 470), P(350, 470), P(290, 470), P(360, 470), stroke: 1.8pt + black)
  draw.bezier(P(480, 360), P(520, 300), P(510, 330), P(515, 315), stroke: 1.8pt + black)
  draw.bezier(P(480, 480), P(520, 540), P(510, 510), P(515, 525), stroke: 1.8pt + black)
})
