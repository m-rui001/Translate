// 图 2.68 —— 同一群体合并(平均 2N 代)与不同群体合并(平均 2N+T 代)的溯祖示意
// 原图 2954×1614，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 2954
#let H = 1614
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let blue = rgb("#2020e0")
  let red = rgb("#e03030")
  let w = 6pt
  txt(130, 70, "同一群体", size: 12.7pt, anchor: "west")
  txt(230, 140, "均值 = 2N 个世代", size: 12.7pt, anchor: "west")
  txt(1450, 70, "不同群体", size: 12.7pt, anchor: "west")
  txt(1520, 140, "均值 = 2N+T", size: 12.7pt, anchor: "west")
  txt(30, 220, "A.", size: 12.7pt)
  txt(1000, 220, "B.", size: 12.7pt)
  txt(1900, 220, "C.", size: 12.7pt)
  // 群体容器(漏斗)
  let pop(x0, x1, ytop, ybot) = {
    ln((x0, ytop), (x0, ybot - 260), stroke: st(o, w))
    ln((x0, ybot - 260), (x0 - 160, ybot), stroke: st(o, w))
    ln((x1, ytop), (x1, ybot - 260), stroke: st(o, w))
    ln((x1, ybot - 260), (x1 + 160, ybot), stroke: st(o, w))
  }
  pop(250, 700, 270, 1440)
  pop(1200, 1450, 270, 1440)
  pop(2000, 2300, 270, 1440)
  // A：同一群体内两条谱系
  curve(((970, 300), (900, 420), (860, 620), (880, 900), (820, 1150), (790, 1300)), stroke: st(blue, 7pt))
  circle(790, 1330, 18, fill: blue, stroke: none)
  // 另一条
  curve(((880, 1100), (860, 1180), (800, 1280)), stroke: st(blue, 7pt))
  // 合并后向上
  curve(((950, 300), (900, 500), (920, 700), (880, 880), (900, 1100), (880, 1200)), stroke: st(o, 6pt))
  circle(760, 1330, 18, fill: blue, stroke: none)
  txt(560, 1480, "PROB = 1−e", size: 9.8pt); txt(800, 1430, "−T/2N", size: 7.8pt)
  txt(720, 620, "或", size: 12.7pt)
  // B：同群体但未合并
  curve(((1320, 300), (1280, 500), (1340, 700), (1300, 1000), (1320, 1150), (1260, 1330)), stroke: st(blue, 7pt))
  curve(((1340, 400), (1330, 700), (1380, 900), (1350, 1200), (1360, 1330)), stroke: st(blue, 7pt))
  circle(1260, 1350, 18, fill: blue, stroke: none); circle(1360, 1350, 18, fill: blue, stroke: none)
  txt(1200, 1480, "PROB = e", size: 9.8pt); txt(1440, 1430, "−T/2N", size: 7.8pt)
  // C：不同群体
  curve(((2100, 400), (2140, 500), (2120, 600), (2160, 700), (2150, 780), (2200, 900), (2300, 1080), (2400, 1250), (2350, 1330)), stroke: st(blue, 7pt))
  curve(((2150, 780), (2200, 700), (2220, 800), (2180, 900), (2300, 1100), (2380, 1300), (2350, 1330)), stroke: st(red, 7pt))
  circle(2350, 1360, 18, fill: blue, stroke: none); circle(2670, 1360, 18, fill: red, stroke: none)
  curve(((2220, 400), (2180, 550), (2250, 700), (2230, 800), (2200, 900)), stroke: st(o, 6pt))
  txt(1770, 1100, "T", size: 12.7pt)
})
