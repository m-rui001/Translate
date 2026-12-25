// =====================================================================
// 图 8.5 —— 具有两种材料组分的组合成分异质 FGM
// 原图：figures/fig8.5.jpg（679×232）
// 结构：横向灰度渐变条（左黑 材料 A → 右白 材料 B）；左侧圆圈
//       阵列、右侧白色/黑色圆点渐变；两侧箭头标注；底部括号标出
//       “材料密度变化”。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 679
#let H = 232
#let kit = kit(W, H, wcm: 13.0)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 渐变条
  let x0 = 122
  let x1 = 588
  let y0 = 20
  let y1 = 182
  for k in range(0, 160) {
    let t = k / 159.0
    let g = luma(t * 100%)
    draw.rect(P(x0 + t * (x1 - x0), y0), P(x0 + (t + 0.007) * (x1 - x0), y1), fill: g, stroke: none)
  }
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt + luma(110))

  // 左右箭头与标注
  pl(((82, 88), (82, 114), (104, 114), (104, 132), (124, 101), (104, 70), (104, 88)), close: true, fill: luma(20), stroke: none)
  txt(4, 90, [材料], size: 12pt, fill: black, anchor: "west")
  txt(4, 116, [A], size: 12pt, fill: black, anchor: "west")
  pl(((590, 88), (590, 114), (570, 114), (570, 132), (550, 101), (570, 70), (570, 88)), close: true, fill: luma(20), stroke: none)
  txt(674, 88, [材料], size: 12pt, fill: black, anchor: "east")
  txt(674, 114, [B], size: 12pt, fill: black, anchor: "east")

  // 左侧：10 圈空/深色圆点阵列
  let rng(i) = calc.rem(i * 0.6180339887, 1)
  for row in range(6) {
    for c in range(11) {
      let x = 138 + c * 19
      let y = 32 + row * 24
      let t = (x - x0) / (x1 - x0)
      let idx = row * 11 + c
      if t < 0.35 {
        circle(x, y, 7.5, fill: none, stroke: 1.2pt + luma(90))
      } else if t < 0.75 and rng(idx * 3 + 2) < (t - 0.2) * 1.3 {
        // 白色颗粒
        circle(x, y, 7.5, fill: white, stroke: none)
      } else if t >= 0.75 and rng(idx * 5 + 1) < 0.35 {
        circle(x, y, 7.5, fill: luma(30), stroke: none)
      }
    }
  }
  // 右侧稀疏黑点（材料 B 区）
  for k in range(5) {
    circle(530 + k * 14, 88 + (k - 2) * 10, 7.5, fill: luma(25), stroke: none)
  }
  circle(566, 160, 7.5, fill: luma(25), stroke: none)
  circle(560, 46, 7.5, fill: luma(25), stroke: none)

  // 底部括号与说明
  ln((300, 200), (300, 212), stroke: st(luma(60), 0.9pt))
  ln((300, 212), (452, 212), stroke: st(luma(60), 0.9pt))
  ln((452, 200), (452, 212), stroke: st(luma(60), 0.9pt))
  txt(376, 222, [材料密度变化], size: 9pt, fill: black)
})
