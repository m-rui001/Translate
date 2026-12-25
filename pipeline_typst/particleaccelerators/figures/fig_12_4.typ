// =====================================================================
// 图 12.5  沿束流线不同光学元件处的横向水平束流密度分布 g(x)
// 原图：fig_12_4.png（886×675 px）
// 图例：Q4、OH、Q5、Q6、Q7、QX、BEND；在 x≈0.012, 0.016, 0.027 m 处有尖峰。
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(886, 675, wcm: 14.5)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Courier New", "DejaVu Sans Mono"), size: 7pt, lang: "en")

#context canvas({
  rect(0, 0, 886, 675, fill: white, stroke: none)
  let x0 = 72
  let x1 = 882
  let y0 = 12
  let y1 = 625
  let X(x) = x0 + x / 0.065 * (x1 - x0)
  let Y(g) = y1 - g * (y1 - y0)

  // 各元件处的分布（尖峰 + 平台）
  let make(spikes, base) = {
    let pts = ((0, 0.0), (0.001, 0.3), (0.004, base))
    let prev = 0.004
    for (sx, sa) in spikes {
      pts.push((sx - 0.0012, base))
      pts.push((sx - 0.0004, 0.45))
      pts.push((sx, sa))
      pts.push((sx + 0.0005, 0.45))
      pts.push((sx + 0.0012, base))
    }
    pts.push((0.065, base * 0.5))
    pts
  }
  let curves = (
    (make(((0.0115, 1.05), (0.026, 0.92)), 0.12), [Q4]),
    (make(((0.012, 1.02), (0.027, 0.75)), 0.16), [OH]),
    (make(((0.0125, 0.98), (0.0275, 0.80)), 0.20), [Q5]),
    (make(((0.013, 0.85), (0.028, 0.70)), 0.24), [Q6]),
    (make(((0.013, 0.70), (0.028, 0.62)), 0.30), [Q7]),
    (make(((0.0135, 0.62), (0.0285, 0.55)), 0.36), [QX]),
    (make(((0.014, 0.52), (0.029, 0.48)), 0.42), [偏转磁铁]),
  )
  for (c, lab) in curves {
    curve(c.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(ink, 0.8pt))
    let ly = Y(c.last().at(1)) + 6
    txt(X(0.047), ly, lab, size: 7.5pt, anchor: "left")
  }
  // 轴框与刻度
  rect(x0, y0, x1, y1, fill: none, stroke: 1pt)
  for i in range(0, 7) {
    let x = i * 0.01
    ln((X(x), y1), (X(x), y1 - 10), stroke: 0.9pt)
    txt(X(x), y1 + 25, calc.round(x, digits: 2), size: 9pt)
  }
  for i in range(0, 6) {
    let g = i * 0.2
    ln((x0, Y(g)), (x0 + 9, Y(g)), stroke: 0.9pt)
    txt(x0 - 10, Y(g), calc.round(g, digits: 1), size: 9pt, anchor: "right")
  }
  txt(450, 662, [x (m)], size: 11pt)
  txt(26, 320, [g(x)], size: 11pt, angle: -90deg)
  txt(560, 80, [g(x)], size: 9pt, anchor: "left")
})
