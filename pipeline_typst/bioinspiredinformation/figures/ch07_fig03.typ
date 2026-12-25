// =====================================================================
//  图 ch07_fig03 —— 非晶/微晶薄膜 XRD 谱：400°C 90 min 退火（红）与 as-dep（黑）
//  原图：figures/ch07_fig03.png（685×546），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 546, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 546 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let red = rgb("#c8201c")

#let noise(i, a: 1.0) = {
  let s = 0.0
  s += calc.sin(i * 1.7) * 0.5
  s += calc.sin(i * 3.9 + 0.7) * 0.32
  s += calc.sin(i * 8.3 + 1.9) * 0.2
  s += calc.sin(i * 15.1 + 2.6) * 0.12
  s * a
}

#context canvas({
  draw.rect(P(0, 0), P(W, 546), fill: white, stroke: none)

  let ax0 = 32
  let ax1 = 676
  let ay0 = 10
  let ay1 = 456
  rect(ax0, ay0, ax1, ay1, stroke: st(ink, 1.4pt))
  let X(two) = ax0 + (ax1 - ax0) * (two - 20) / 50
  for v in (20, 25, 30, 35, 40, 45, 50, 55, 60, 65, 70) {
    ln((X(v), ay1), (X(v), ay1 + 8), stroke: st(ink, 1.3pt))
    if calc.rem(v, 10) == 0 or v == 25 or v == 35 or v == 45 or v == 55 or v == 65 { txt(X(v), ay1 + 26, str(v), size: 16pt) }
  }
  txt(16, (ay0 + ay1) / 2, [强度（任意单位）], size: 20pt, angle: 90deg)
  txt((ax0 + ax1) / 2, ay1 + 64, [Scattering angle (2$θ$)°], size: 21pt)

  // 红色：宽鼓包（~27–35°）+ 高背景
  let pts-red = ()
  for k in range(601) {
    let two = 20 + k / 600 * 50
    let yv = 0.62 * calc.exp(-calc.pow((two - 26) / 7.5, 2)) + 0.34 * calc.exp(-calc.pow((two - 30.5) / 3.6, 2)) + 0.06 * calc.exp(-calc.pow((two - 52) / 3.5, 2)) + 0.11
    let y = 438 - yv * 350 - noise(k * 0.9, a: 10)
    pts-red.push((X(two), y))
  }
  draw.line(..pts-red.map(p => P(p.at(0), p.at(1))), stroke: st(red, 1.8pt))

  // 黑色：同形但更低，50° 处有小尖峰
  let pts-blk = ()
  for k in range(601) {
    let two = 20 + k / 600 * 50
    let yv = 0.52 * calc.exp(-calc.pow((two - 26) / 7.0, 2)) + 0.30 * calc.exp(-calc.pow((two - 30.5) / 3.4, 2)) + 0.08 * calc.exp(-calc.pow((two - 50.5) / 0.6, 2)) + 0.04
    let y = 440 - yv * 330 - noise(k * 0.9 + 17, a: 10)
    pts-blk.push((X(two), y))
  }
  draw.line(..pts-blk.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.8pt))

  // 图例
  draw.line(P(414, 20), P(474, 20), stroke: st(red, 1.8pt))
  txt(480, 20, [400°C 90 分钟], size: 15pt, anchor: "west")
  draw.line(P(414, 48), P(474, 48), stroke: st(ink, 1.8pt))
  txt(480, 48, [沉积态], size: 15pt, anchor: "west")
})
