// 图 1.51 —— 第三代单分子实时测序：纳米孔/单分子传感与电流信号读序
// 原图 660×159
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 660
#let H = 159
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(4, 14, "Third generation sequencing", size: 7pt, weight: "bold", anchor: "west")
  txt(4, 28, "(Real-time, single molecule)", size: 7pt, weight: "bold", anchor: "west")
  // 流动池/芯片（左侧梯形）
  pl(((6, 108), (170, 92), (230, 128), (45, 140)), stroke: st(rgb("#777777"), 0.6pt), close: true)
  for i in range(5) {
    ln((20 + i * 3, 112 + i * 5), (176 + i * 6, 98 + i * 5), stroke: st(rgb("#c0c0c0"), 0.4pt))
  }
  // 放大虚线
  ln((165, 100), (270, 40), stroke: st(ink, 0.5pt, dash: "dashed"))
  ln((205, 132), (285, 150), stroke: st(ink, 0.5pt, dash: "dashed"))
  // 膜（灰带）
  rect(270, 60, 390, 105, fill: rgb("#e6e6e6"), stroke: none)
  // 蛋白孔（两个灰色椭圆夹着通道）
  let prot = rgb("#9a9a9a")
  curve(((288, 55), (275, 70), (275, 95), (288, 110), (300, 95), (300, 72)), fill: prot, stroke: st(rgb("#555555"), 0.6pt), close: true)
  curve(((372, 55), (385, 70), (385, 95), (372, 110), (360, 95), (360, 72)), fill: prot, stroke: st(rgb("#555555"), 0.6pt), close: true)
  // DNA 穿过通道
  curve(((330, 18), (322, 35), (332, 55), (330, 90), (333, 125), (328, 150)), stroke: st(ink, 1.6pt))
  for i in range(14) {
    let y = 20 + i * 9
    ln((312, y), (348, y), stroke: st(if calc.rem(i, 3) == 0 { rgb("#2b6cb0") } else if calc.rem(i, 3) == 1 { rgb("#e08a1e") } else { rgb("#2fa548") }, 1.6pt))
  }
  // 周围小点
  for i in range(22) {
    let x = 290 + 70 * ((i * 37) / 22)
    let y = 20 + 130 * calc.rem(i * 13, 100) / 100
    circle(x, y, 1.2, fill: rgb("#444444"))
  }
  // 电流信号
  arr((400, 88), (420, 88), col: ink, t: 0.8pt, scale: 0.4)
  rect(425, 22, 652, 142, stroke: st(rgb("#777777"), 0.6pt))
  // 碱基字母
  let seq = "C T G A T C T A G G C T C G C A C T"
  for (i, ch) in seq.codepoints().enumerate() {
    if ch == " " { continue }
    let x = 442 + (i / 2) * 11.5
    txt(x, 34, ch, size: 6.2pt)
  }
  // 台阶波形
  let levels = (60, 100, 45, 95, 55, 105, 65, 50, 90, 55, 100, 60, 95, 50, 105, 70, 90, 55)
  let prev = levels.at(0)
  let x0 = 436
  for (i, v) in levels.enumerate() {
    let y = 55 + v
    let xx = x0 + i * 12
    if i > 0 { ln((xx, 55 + prev), (xx, y), stroke: st(ink, 0.8pt)) }
    ln((xx, y), (xx + 12, y), stroke: st(if calc.rem(i, 4) == 0 { rgb("#1f9e9e") } else if calc.rem(i, 4) == 1 { rgb("#e08a1e") } else if calc.rem(i, 4) == 2 { rgb("#2b6cb0") } else { rgb("#2fa548") }, 1.6pt))
    prev = v
  }
})
