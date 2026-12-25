// =====================================================================
//  图 ch07_fig02 —— X 射线衍射谱：400°C 90 min 退火样品（红）与 as-dep 沉积态（黑）
//  原图：figures/ch07_fig02.png（685×548），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 548, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 548 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let red = rgb("#c8201c")

// 确定性噪声
#let noise(i, a: 1.0) = {
  let s = 0.0
  s += calc.sin(i * 1.7) * 0.5
  s += calc.sin(i * 3.9 + 0.7) * 0.3
  s += calc.sin(i * 8.3 + 1.9) * 0.18
  s += calc.sin(i * 15.1 + 2.6) * 0.1
  s * a
}

#context canvas({
  draw.rect(P(0, 0), P(W, 548), fill: white, stroke: none)

  let ax0 = 34
  let ax1 = 678
  let ay0 = 10
  let ay1 = 456
  rect(ax0, ay0, ax1, ay1, stroke: st(ink, 1.4pt))
  let X(two) = ax0 + (ax1 - ax0) * (two - 20) / 50

  for v in (20, 30, 40, 50, 60, 70) {
    ln((X(v), ay1), (X(v), ay1 + 8), stroke: st(ink, 1.3pt))
    txt(X(v), ay1 + 28, str(v), size: 17pt)
  }
  txt(18, (ay0 + ay1) / 2, [强度（任意单位）], size: 20pt, angle: 90deg)
  txt((ax0 + ax1) / 2, ay1 + 68, [Scattering angle ((2$θ$)°], size: 21pt)

  // 晶面峰（峰位、相对高度、宽度）
  let peaks = ((24.2, 0.22, 0.55), (28.7, 1.0, 0.45), (30.4, 0.28, 0.5), (31.5, 0.62, 0.55), (32.6, 0.5, 0.5),
    (35.8, 0.42, 0.7), (41.7, 0.3, 0.75), (45.8, 0.18, 0.7), (49.2, 0.15, 0.6), (51.0, 0.3, 0.8),
    (53.7, 0.14, 0.6), (56.6, 0.15, 0.7), (61.0, 0.08, 0.8), (63.5, 0.08, 0.7), (67.2, 0.06, 0.8))

  // 红色曲线（400°C 90 min），基线 y=282
  let pts-red = ()
  for k in range(601) {
    let two = 20 + k / 600 * 50
    let yv = 0.02
    for (p, h, w) in peaks {
      let d = (two - p) / w
      yv += h * calc.exp(-d * d)
    }
    let y = 282 - yv * 195 - noise(k * 0.9, a: 9)
    pts-red.push((X(two), y))
  }
  draw.line(..pts-red.map(p => P(p.at(0), p.at(1))), stroke: st(red, 1.8pt))

  // 黑色曲线（as-dep）：宽鼓包 + 低基线
  let pts-blk = ()
  for k in range(601) {
    let two = 20 + k / 600 * 50
    let yv = 0.10 * calc.exp(-calc.pow((two - 30.6) / 2.2, 2)) + 0.05 * calc.exp(-calc.pow((two - 24.5) / 1.8, 2)) + 0.015 * calc.exp(-calc.pow((two - 52) / 4, 2)) + 0.04
    let y = 438 - yv * 190 - noise(k * 0.9 + 13, a: 9)
    pts-blk.push((X(two), y))
  }
  draw.line(..pts-blk.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.8pt))

  // 晶面标注（竖排文字）
  let vlab(two, ytop, body) = {
    txt(X(two), ytop, body, size: 8.5pt, angle: 90deg)
  }
  vlab(24.2, 248, [(110) 单斜])
  vlab(28.7, 96, [(-111) 单斜])
  vlab(31.7, 148, [(110) 单斜])
  vlab(35.8, 232, [(200) 单斜])
  vlab(41.8, 262, [(102) 单斜])
  vlab(46.0, 282, [(202) 单斜])
  vlab(51.0, 268, [(220) 单斜])

  // 图例
  draw.line(P(428, 22), P(486, 22), stroke: st(red, 1.8pt))
  txt(494, 22, [400°C 90 分钟], size: 14pt, anchor: "west")
  draw.line(P(428, 50), P(486, 50), stroke: st(ink, 1.8pt))
  txt(494, 50, [沉积态], size: 14pt, anchor: "west")
})
