// 图 2.71 —— 含迁移的基因树：A. 迁移事件；B. 近期共享变异（绿色/紫色圆点）
// 原图 3389×1580，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3389
#let H = 1580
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
  let green = rgb("#2fa540")
  let purple = rgb("#b040c0")
  let w = 5pt
  txt(20, 30, "A.", size: 12.7pt); txt(1830, 30, "B.", size: 12.7pt)
  let panel(xoff) = {
    ln((xoff + 200, 120), (xoff + 200, 1000), stroke: st(o, w)); ln((xoff + 200, 1000), (xoff + 40, 1360), stroke: st(o, w))
    ln((xoff + 960, 120), (xoff + 960, 1000), stroke: st(o, w)); ln((xoff + 960, 1000), (xoff + 1120, 1360), stroke: st(o, w))
    // 蓝色分支
    for x in (70, 120, 180, 240, 300, 360, 420) {
      curve(((xoff + x, 1390), (xoff + x, 1320), (xoff + x + 12, 1240)), stroke: st(blue, w))
      circle(xoff + x, 1400, 14, fill: blue, stroke: none)
    }
    curve(((xoff + 90, 1250), (xoff + 180, 1180), (xoff + 280, 1120), (xoff + 360, 1050), (xoff + 420, 960), (xoff + 460, 860), (xoff + 470, 780), (xoff + 500, 660), (xoff + 520, 500), (xoff + 550, 260), (xoff + 560, 150)), stroke: st(blue, w))
    // 红色分支
    for x in (690, 740, 800, 860, 910, 970, 1020) {
      curve(((xoff + x, 1390), (xoff + x, 1320), (xoff + x - 12, 1240)), stroke: st(red, w))
      circle(xoff + x, 1400, 14, fill: red, stroke: none)
    }
    curve(((xoff + 660, 1250), (xoff + 720, 1120), (xoff + 780, 950), (xoff + 830, 850), (xoff + 880, 760), (xoff + 900, 640), (xoff + 890, 500), (xoff + 870, 380), (xoff + 820, 300)), stroke: st(red, w))
    // 黑色主干（祖先 + 迁移）
    curve(((xoff + 560, 150), (xoff + 540, 300), (xoff + 580, 420), (xoff + 600, 550), (xoff + 660, 720)), stroke: st(o, w))
    curve(((xoff + 560, 240), (xoff + 620, 360), (xoff + 700, 500), (xoff + 780, 660), (xoff + 800, 800), (xoff + 820, 900)), stroke: st(o, w))
    curve(((xoff + 800, 900), (xoff + 760, 1040), (xoff + 720, 1150), (xoff + 660, 1220), (xoff + 540, 1240), (xoff + 420, 1240), (xoff + 340, 1280), (xoff + 300, 1330)), stroke: st(o, w))
    curve(((xoff + 300, 1240), (xoff + 360, 1260), (xoff + 420, 1270), (xoff + 500, 1280), (xoff + 540, 1320), (xoff + 560, 1360)), stroke: st(o, w))
    curve(((xoff + 820, 760), (xoff + 890, 800), (xoff + 905, 860)), stroke: st(red, w))
  }
  panel(0)
  panel(1790)
  // 迁移标注
  curve(((540, 1300), (590, 1380), (650, 1450)), stroke: st(o, 3pt), mark: (end: "stealth", scale: 1.4, fill: o))
  txt(660, 1480, "迁移", size: 11.8pt, anchor: "west")
  // B 绿色/紫色变异点
  for (x, y) in ((2340, 520), (2380, 560), (2500, 400)) { circle(x, y, 17, fill: green, stroke: none) }
  for (x, y) in ((2280, 640), (2360, 830), (2320, 1040), (2430, 1120), (2350, 1200), (2250, 1150)) { circle(x, y, 17, fill: purple, stroke: none) }
  curve(((2500, 420), (2700, 440), (2930, 470)), stroke: st(o, 3pt), mark: (end: "stealth", scale: 1.4, fill: o))
  txt(2960, 650, "近期\n共享\n变异", size: 11.8pt, anchor: "west")
})
