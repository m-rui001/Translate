// =====================================================================
//  图 ch06_fig02 —— 电流密度–电压半对数曲线：隧穿电流（蓝）与欧姆电流（红）
//  原图：figures/ch06_fig02.png（685×292），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 292, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 292 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let red = rgb("#e02020")
#let blue = rgb("#1f3f9f")

#context canvas({
  draw.rect(P(0, 0), P(W, 292), fill: white, stroke: none)

  let ax0 = 86
  let ax1 = 678
  let ay0 = 8
  let ay1 = 232
  rect(ax0, ay0, ax1, ay1, stroke: st(ink, 1.6pt))
  let X(v) = ax0 + (ax1 - ax0) * v / 0.4
  let Y(l) = ay1 - (ay1 - ay0) * (l - 4) / 7
  for v in (0.0, 0.1, 0.2, 0.3, 0.4) {
    ln((X(v), ay1), (X(v), ay1 + 7), stroke: st(ink, 1.4pt))
    txt(X(v), ay1 + 28, str(v), size: 13pt)
  }
  for e in (4, 5, 6, 7, 8, 9, 10, 11) {
    ln((ax0, Y(e)), (ax0 + 6, Y(e)), stroke: st(ink, 1.4pt))
    txt(ax0 - 4, Y(e), text(size: 11pt)[10#super[#(e)]], anchor: "east")
  }
  txt(22, (ay0 + ay1) / 2, [电流密度（A/m²）], size: 14pt, angle: 90deg)
  txt((ax0 + ax1) / 2, ay1 + 54, [电压（V）], size: 15pt)

  // 红：Ohmic current
  let ohmic = ()
  for k in range(81) {
    let v = 0.001 * calc.pow(400, k / 80)   // 0.001 → 0.4 对数分布
    let j = 2e10 * calc.pow(v, 0.62) + 1.5e9 * (1 - calc.exp(-v * 800))
    ohmic.push((X(v), Y(calc.log(j / 2.302585))))
  }
  draw.line(..ohmic.map(p => P(p.at(0), p.at(1))), stroke: st(red, 2.4pt))
  // 蓝：Tunneling current
  let tun = ()
  for k in range(81) {
    let v = 0.001 * calc.pow(400, k / 80)
    let j = 7e8 * calc.pow(v, 0.52) + 3e7 * (1 - calc.exp(-v * 600))
    tun.push((X(v), Y(calc.log(j / 2.302585))))
  }
  draw.line(..tun.map(p => P(p.at(0), p.at(1))), stroke: st(blue, 2.4pt))

  // 图例
  rect(474, 162, 676, 228, stroke: st(ink, 1.6pt), fill: white)
  draw.line(P(482, 180), P(512, 180), stroke: st(blue, 2.2pt))
  txt(522, 180, [隧穿电流], size: 12pt, anchor: "west")
  draw.line(P(482, 210), P(512, 210), stroke: st(red, 2.2pt))
  txt(522, 210, [欧姆电流], size: 12pt, anchor: "west")
})
