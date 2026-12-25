// Stroop 数据（Dunbar & MacLeod 1984）：Name Color 与 Read Word 在三种条件下的反应时
#set page(width: 14cm, height: 10.95cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(1063, 831, wcm: 14.0)
#let (P, txt, arr, pl, ln, rect, circle) = (K.P, K.txt, K.arr, K.pl, K.ln, K.rect, K.circle)
#context canvas({
  draw.rect(P(0,0), P(1063,831), fill: white, stroke: none)
  txt(500, 36, [Stroop 数据（Dunbar & MacLeod, 1984）], size: 13pt)
  let ox = 140.0; let oy = 600.0
  arr((ox, oy + 40), (ox, 70), scale: 0.6)
  arr((ox - 20, oy), (1040, oy), scale: 0.6)
  txt(42, 310, [反应时间（毫秒）], size: 12pt, angle: -90deg)
  // y 刻度 500..900
  for v in (500, 600, 700, 800, 900) {
    let y = oy - (v - 480) * 1.28
    ln((ox - 6, y), (ox, y), stroke: st(ink, 0.8pt)); txt(ox - 12, y, [#v], size: 8pt, anchor: "end")
  }
  // x 类别
  let xs = (260.0, 560.0, 860.0)
  for (i, c) in ("对照", "冲突", "一致").enumerate() {
    ln((xs.at(i), oy), (xs.at(i), oy + 6), stroke: st(ink, 0.8pt)); txt(xs.at(i), oy + 26, c, size: 11pt)
  }
  let y(v) = oy - (v - 480) * 1.28
  // Name Color（空心方块）
  let nc = ((xs.at(0), 650), (xs.at(1), 845), (xs.at(2), 570))
  pl(nc.map(p => (p.at(0), y(p.at(1)))), stroke: st(ink, 1.6pt))
  for p in nc { rect(p.at(0) - 7, y(p.at(1)) - 7, p.at(0) + 7, y(p.at(1)) + 7, fill: white, stroke: st(ink, 1.6pt)) }
  // Read Word（实心圆）
  let rw = ((xs.at(0), 505), (xs.at(1), 520), (xs.at(2), 502))
  pl(rw.map(p => (p.at(0), y(p.at(1)))), stroke: st(ink, 1.6pt))
  for p in rw { circle(p.at(0), y(p.at(1)), 7, fill: ink, stroke: st(ink, 1.2pt)) }
  txt(155, 150, [命名颜色], size: 11pt)
  arr((240, 170), (300, 330), t: 0.7pt, scale: 0.35)
  txt(190, 330, [读词], size: 11pt)
  arr((260, 350), (300, 420), t: 0.7pt, scale: 0.35)
  // 底部彩色词
  txt(250, 690, [花园 /], size: 12pt)
  txt(480, 680, [绿], size: 13pt, fill: rgb("#e02020"))
  txt(760, 670, [紫], size: 13pt, fill: rgb("#8e24aa"))
  rect(355, 676, 400, 704, fill: rgb("#3030e0"), stroke: none)
})
