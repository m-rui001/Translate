// =====================================================================
// 图 ext_8e224272 —— 四足机器人照片（矢量示意近似）
// 原图：data/ext_8e224272.jpg（1400×1400）
// 说明：照片类子图，用扁平色块与轮廓近似机器人的姿态与配色。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 1400
#let H = 1400
#let k = kit(W, H, wcm: 11.0)
#let (P, circle, rect, pl, ln, ellipse, txt) = (k.P, k.circle, k.rect, k.pl, k.ln, k.ellipse, k.txt)

#set page(width: 11.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans",), size: 10pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f4f4f2"), stroke: none)
  // 地面阴影
  circle(700, 1120, 50, fill: rgb("#d8d8d4"), stroke: none)
  // 机身（黄色/黑色）
  pl(((320, 560), (470, 480), (880, 470), (1080, 540), (1120, 680), (980, 760), (430, 770), (300, 690)),
    fill: rgb("#e8b81f"), stroke: st(rgb("#2a2a2a"), 8pt), close: true)
  pl(((360, 585), (520, 520), (860, 512), (1040, 565), (1050, 660), (900, 705), (470, 710), (350, 665)),
    fill: rgb("#2c2c2c"), stroke: none, close: true)
  rect(700, 520, 860, 600, fill: rgb("#d0d0d0"), stroke: st(rgb("#222222"), 5pt), radius: 10pt)
  // 四条腿（两段式）
  let leg(x0, y0, x1, y1, x2, y2) = {
    ln((x0, y0), (x1, y1), stroke: st(rgb("#222222"), 34pt))
    ln((x1, y1), (x2, y2), stroke: st(rgb("#3a3a3a"), 24pt))
    circle(x1, y1, 26, fill: rgb("#e8b81f"), stroke: st(rgb("#222222"), 8pt))
  }
  leg(430, 720, 340, 900, 300, 1090)
  leg(560, 740, 600, 930, 560, 1100)
  leg(880, 735, 950, 900, 1010, 1080)
  leg(1000, 690, 1110, 860, 1150, 1060)
})
