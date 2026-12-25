// Posner 任务反应时：Neutral / Valid / Invalid 三条件下 Intact 与 Neglect 曲线
#set page(width: 13cm, height: 10.45cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(612, 492, wcm: 13.0)
#let (P, txt, arr, pl, ln) = (K.P, K.txt, K.arr, K.pl, K.ln)
#let pl2 = pl
#context canvas({
  draw.rect(P(0,0), P(612,492), fill: white, stroke: none)
  let ox = 90.0; let oy = 390.0
  arr((ox, oy + 30), (ox, 40), scale: 0.6)
  arr((ox - 20, oy), (580, oy), scale: 0.6)
  txt(36, 210, [Reaction Time (ms)], size: 12pt, angle: -90deg)
  // y 刻度 350-420
  for v in (350, 370, 390, 410, 420) {
    let y = oy - (v - 330) * 7.0
    ln((ox - 6, y), (ox, y), stroke: st(ink, 0.8pt)); txt(ox - 12, y, [#v], size: 9pt, anchor: "end")
  }
  // x 三个类别
  for (i, c) in ("中性", "有效", "无效").enumerate() {
    let x = ox + 60 + i * 170
    ln((x, oy), (x, oy + 6), stroke: st(ink, 0.8pt)); txt(x, oy + 30, c, size: 10pt)
  }
  let x0 = ox + 60.0; let x1 = ox + 230.0; let x2 = ox + 400.0
  let y(v) = oy - (v - 330) * 7.0
  // Intact 实线：370 -> 348 -> 393
  pl(((x0, y(370)), (x1, y(348)), (x2, y(393))), stroke: st(ink, 1.8pt))
  // Neglect 点线：371 -> 350 -> 413
  pl(((x0, y(371)), (x1, y(350)), (x2, y(413))), stroke: st(ink, 2.0pt, dash: (1.5pt, 3pt)))
  txt(400, 100, [忽视], size: 13pt)
  txt(400, 245, [完整], size: 13pt)
})
