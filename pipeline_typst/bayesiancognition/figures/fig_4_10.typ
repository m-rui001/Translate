// 图 4.10 —— 空间视差与视-听刺激融合中的因果推断（原图 1040×368）
#import "_kit.typ": *
#let W = 1040
#let H = 368
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle, pl) = (K.rect, K.txt, K.ln, K.circle, K.pl)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let xa = 86; let xb = 716
    // (a)
    txt(20, 44, [(一只)], size: 9pt)
    ln((xa, 306), (xb, 306), stroke: st(ink, 0.9pt)); ln((xa, 62), (xa, 306), stroke: st(ink, 0.9pt))
    let x(v) = xa + (v + 15) / 30 * (xb - xa)
    let y(v) = 306 - v / 100 * 230
    for v in (-15, -10, -5, 0, 5, 10, 15) { ln((x(v), 306), (x(v), 300), stroke: st(ink, 0.7pt)); txt(x(v), 322, str(v), size: 8pt) }
    for v in (20, 40, 60, 80) { ln((xa, y(v)), (xa + 5, y(v)), stroke: st(ink, 0.7pt)); txt(xa - 8, y(v), str(v), size: 8pt, anchor: "east") }
    txt(400, 352, [Spatial disparity [deg]], size: 9pt)
    txt(26, 184, [Report 的 unity [%]], size: 9pt, angle: -90deg)
    let data1 = ((-15, 48), (-10, 68), (-5, 80), (0, 88), (5, 80), (10, 68), (15, 48))
    let data2 = ((-15, 32), (-10, 50), (-5, 74), (0, 88), (5, 74), (10, 50), (15, 32))
    draw.line(..data1.map(q => (K.P)(x(q.at(0)), y(q.at(1)))), stroke: st(ink, 1.0pt))
    draw.line(..data2.map(q => (K.P)(x(q.at(0)), y(q.at(1)))), stroke: st(rgb("#e02020"), 1.0pt))
    for q in data1 { ln((x(q.at(0)), y(q.at(1)) - 8), (x(q.at(0)), y(q.at(1)) + 8), stroke: st(ink, 0.8pt)) }
    // (b)
    txt(390, 44, [(b)], size: 9pt)
    ln((420, 300), (680, 300), stroke: st(ink, 0.9pt)); ln((420, 62), (420, 300), stroke: st(ink, 0.9pt))
    let xb2(v) = 420 + (v + 15) / 30 * 260
    let yb2(v) = 300 - (v + 90) / 190 * 240
    for v in (-15, -10, -5, 0, 5, 10, 15) { txt(xb2(v), 318, str(v), size: 8pt) }
    for v in (-80, -40, 0, 40, 80) { txt(412, yb2(v), str(v), size: 8pt, anchor: "east") }
    txt(560, 348, [Spatial disparity [deg]], size: 9pt)
    txt(366, 184, [偏差 [%]], size: 9pt, angle: -90deg)
    txt(540, 96, [共同原因], size: 8.5pt); txt(540, 160, [独立原因], size: 8.5pt)
    let cc1 = ((-15, 70), (-10, 72), (-5, 74), (0, 75), (5, 74), (10, 72), (15, 70))
    let cc2 = ((-15, 62), (-10, 62), (-5, 62), (0, 62), (5, 62), (10, 62), (15, 62))
    draw.line(..cc1.map(q => (K.P)(xb2(q.at(0)), yb2(q.at(1)))), stroke: st(ink, 0.9pt))
    draw.line(..cc2.map(q => (K.P)(xb2(q.at(0)), yb2(q.at(1)))), stroke: st(rgb("#e02020"), 0.9pt))
    for q in cc1 { ln((xb2(q.at(0)), yb2(q.at(1)) - 5), (xb2(q.at(0)), yb2(q.at(1)) + 5), stroke: st(ink, 0.7pt)) }
    let ic1 = ((-15, -6), (-10, -12), (-5, -45), (0, -70), (5, -40), (10, -15), (15, -5))
    let ic2 = ((-15, -5), (-10, -6), (-5, -20), (0, -45), (5, -12), (10, -8), (15, -10))
    draw.line(..ic1.map(q => (K.P)(xb2(q.at(0)), yb2(q.at(1)))), stroke: st(ink, 0.9pt))
    draw.line(..ic2.map(q => (K.P)(xb2(q.at(0)), yb2(q.at(1)))), stroke: st(rgb("#e02020"), 0.9pt))
    // (c)
    txt(728, 44, [(c)], size: 9pt)
    ln((760, 300), (1032, 300), stroke: st(ink, 0.9pt))
    for v in (-5, 0, 5) { let xx = 900 + v * 24; ln((xx, 300), (xx, 294), stroke: st(ink, 0.7pt)); txt(xx, 316, str(v), size: 8pt) }
    // 粉色区
    rect(950, 120, 1032, 300, fill: rgb("#f8d0d4"), stroke: none)
    ln((900, 110), (900, 300), stroke: (paint: ink, thickness: 0.7pt, dash: (2pt, 2pt)))
    circle(780, 220, 4, fill: ink); circle(820, 170, 4, fill: ink); circle(900, 130, 4, fill: ink)
    circle(840, 246, 4, fill: ink); circle(900, 150, 4, fill: ink); circle(960, 186, 4, fill: ink)
    for i in range(11) { circle(958, 132 + i * 12, 4.5, fill: rgb("#2a8fd0"), stroke: none) }
    txt(806, 288, [二原因], size: 8pt); txt(990, 288, [一原因], size: 8pt, fill: rgb("#c03030"))
    txt(900, 92, [均值], size: 8pt); txt(806, 252, [收益 < 0], size: 8pt); txt(988, 252, [收益 > 0], size: 8pt)
    txt(800, 60, [感知的视觉刺激], size: 8pt)
    txt(1000, 60, [感知的听觉刺激], size: 8pt)
    txt(900, 338, [位置 [deg]], size: 9pt)
  })
}
