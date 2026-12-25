// 单侧忽略症线段二等分测试：测试纸与患者二等分标记
#set page(width: 14cm, height: 7.32cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(709, 371, wcm: 14.0)
#let (P, txt, rect, ln) = (K.P, K.txt, K.rect, K.ln)
#context canvas({
  draw.rect(P(0,0), P(709,371), fill: white, stroke: none)
  // 粉色底板
  rect(10, 10, 699, 361, fill: rgb("#f2dcdc"), stroke: none)
  // 左：测试纸（横向线段）
  rect(30, 28, 330, 290, fill: rgb("#faf5d8"), stroke: st(rgb("#c8b060"), 0.8pt))
  let ys1 = (52, 78, 104, 130, 156, 182, 208, 234, 260, 282)
  for (i, y) in ys1.enumerate() {
    let x0 = 48 + calc.rem(i * 17, 30)
    let x1 = x0 + 70 + calc.rem(i * 23, 40)
    ln((x0, y), (x1, y), stroke: st(rgb("#222222"), 1.6pt))
  }
  // 右：患者二等分（短横、竖线、十字）
  rect(380, 28, 680, 290, fill: rgb("#faf5d8"), stroke: st(rgb("#c8b060"), 0.8pt))
  for i in range(10) {
    let y = 50 + i * 24
    let x = 430 + calc.rem(i * 41, 190)
    ln((x, y), (x + 42, y), stroke: st(rgb("#222222"), 1.4pt))
  }
  for (x, y) in ((500, 52), (560, 70), (620, 96), (540, 124), (600, 152), (650, 180), (520, 206), (580, 236), (640, 260), (490, 270)) {
    ln((x, y), (x + 22, y), stroke: st(rgb("#222222"), 1.3pt))
    ln((x + 10, y - 9), (x + 10, y + 9), stroke: st(rgb("#222222"), 1.3pt))
  }
  txt(180, 320, [测试纸], size: 10pt)
  txt(180, 338, [（纸上有水平线）], size: 10pt)
  txt(530, 320, [患者二等分], size: 10pt)
  txt(530, 338, [（竖线）], size: 10pt)
})
