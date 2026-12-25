// =====================================================================
//  图 ch17_fig07 —— 再认记忆测试的正确识别率（Test 1 / Test 2）
//  y 轴 Correct identifications [%]（0–100）；命中 hits（上三角）约 90%，
//  漏报 misses（下三角）约 45–65%；虚线为 chance performance（25%）
//  原图：figures/ch17_fig07.png（685×606）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 606, wcm: 12.0)
#let (P, rect, txt, ln, u) = (kit.P, kit.rect, kit.txt, kit.ln, kit.u)
#set page(width: 12.0cm, height: 606 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

// 三角形标记（上/下），带竖直误差线
#let tri-marker(x, y, up: true, half: 12, h: 20, col: ink) = {
  if up {
    draw.line(P(x - half, y + h / 2), P(x, y - h / 2), P(x + half, y + h / 2), close: true, fill: white, stroke: st(col, 1.6pt))
  } else {
    draw.line(P(x - half, y - h / 2), P(x, y + h / 2), P(x + half, y - h / 2), close: true, fill: white, stroke: st(col, 1.6pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(685, 606), fill: white, stroke: none)

  let x0 = 130
  let x1 = 610
  let y0 = 28
  let y1 = 540
  let Y(v) = y1 - v / 100 * (y1 - y0)

  draw.line(P(x0, y0), P(x0, y1), stroke: st(ink, 0.9pt))
  draw.line(P(x0, y1), P(x1, y1), stroke: st(ink, 0.9pt))
  for v in (0, 20, 40, 60, 80, 100) {
    let y = Y(v)
    draw.line(P(x0, y), P(x0 - 6, y), stroke: st(ink, 0.8pt))
    txt(x0 - 10, y, [#v], size: 11pt, anchor: "east")
  }
  txt(52, 280, [正确识别率 [%]], size: 13pt, angle: 90deg)

  // 虚线的 chance performance（25%）
  draw.line(P(x0, Y(25)), P(x1, Y(25)), stroke: st(rgb("#555555"), 1.2pt, dash: (10pt, 6pt)))
  txt(430, Y(25) - 14, [随机水平], size: 12pt, fill: rgb("#555555"))

  // x 轴类别
  let xc1 = x0 + 0.27 * (x1 - x0)
  let xc2 = x0 + 0.75 * (x1 - x0)
  txt(xc1, y1 + 26, [测试 1], size: 13pt)
  txt(xc2, y1 + 26, [测试 2], size: 13pt)

  // ============ Test 1 ============
  // hits 约 90%，误差线 84–97
  draw.line(P(xc1 - 22, Y(84)), P(xc1 - 22, Y(97)), stroke: st(ink, 1.6pt))
  draw.line(P(xc1 - 30, Y(84)), P(xc1 - 14, Y(84)), stroke: st(ink, 1.6pt))
  draw.line(P(xc1 - 30, Y(97)), P(xc1 - 14, Y(97)), stroke: st(ink, 1.6pt))
  tri-marker(xc1 - 22, Y(90), up: true)
  // misses 约 65%，误差线 58–75
  draw.line(P(xc1 - 22, Y(58)), P(xc1 - 22, Y(75)), stroke: st(ink, 1.6pt))
  draw.line(P(xc1 - 30, Y(58)), P(xc1 - 14, Y(58)), stroke: st(ink, 1.6pt))
  draw.line(P(xc1 - 30, Y(75)), P(xc1 - 14, Y(75)), stroke: st(ink, 1.6pt))
  tri-marker(xc1 - 22, Y(65), up: false)

  // ============ Test 2 ============
  // hits 约 90%
  draw.line(P(xc2 - 22, Y(86)), P(xc2 - 22, Y(97)), stroke: st(ink, 1.6pt))
  draw.line(P(xc2 - 30, Y(86)), P(xc2 - 14, Y(86)), stroke: st(ink, 1.6pt))
  draw.line(P(xc2 - 30, Y(97)), P(xc2 - 14, Y(97)), stroke: st(ink, 1.6pt))
  tri-marker(xc2 - 22, Y(91), up: true)
  // misses 约 52% / 45%
  draw.line(P(xc2 - 22, Y(44)), P(xc2 - 22, Y(62)), stroke: st(ink, 1.6pt))
  draw.line(P(xc2 - 30, Y(44)), P(xc2 - 14, Y(44)), stroke: st(ink, 1.6pt))
  draw.line(P(xc2 - 30, Y(62)), P(xc2 - 14, Y(62)), stroke: st(ink, 1.6pt))
  tri-marker(xc2 - 22, Y(52), up: false)

  // 图例
  tri-marker(xc1 - 22, Y(100) - 46, up: true)
  txt(xc1 + 4, Y(100) - 46, [命中], size: 12pt, anchor: "west")
  tri-marker(xc2 + 20, Y(100) - 46, up: false)
  txt(xc2 + 46, Y(100) - 46, [漏报], size: 12pt, anchor: "west")
})