// 图 2.51 —— 2 号染色体 500 kb 区域在三个人群中的 LD 与重组率精细模式
// 原图 939×494
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 939
#let H = 494
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let rd = rgb("#d92b2b")
  let bll = rgb("#3b4fb8")
  let grey = rgb("#8a8a8a")
  // 三个三角 LD 面板
  let tri(ox, oy, size, title) = {
    // 背景
    rect(ox, oy, ox + size, oy + size, fill: grey, stroke: none)
    // 白三角
    pl(((ox, oy + size), (ox + size, oy + size), (ox + size / 2, oy)), fill: white, stroke: st(ink, 0.6pt), close: true)
    // 随机红/蓝小方格
    for i in range(430) {
      let u1 = calc.rem(i * 73, 997) / 997.0
      let u2 = calc.rem(i * 191, 991) / 991.0
      // 三角内点：x∈[0,1], y>=x -> 取 y' = sqrt(u1) etc.
      let xx = calc.abs(u1 - 0.5) * 2
      let yy = u2
      if yy > xx { continue }
      let px = ox + size / 2 + (u1 - 0.5) * size
      let py = oy + size - yy * size
      // 越高（yy 小）越红
      let isred = calc.rem(i * 31, 100) > 30 * (calc.sin(i * 1.7) + 1.5)
      let isblue = calc.rem(i * 53, 17) == 0
      circle(px, py, 1.4, fill: if isred { rd } else if isblue { bll } else { white }, stroke: none)
    }
    txt(ox, oy - 8, title, size: 8pt, anchor: "west", weight: "bold")
  }
  tri(30, 50, 260, "A. Yoruba")
  tri(30, 320, 160, "B. CEU (Europeans)")
  tri(340, 40, 230, "C. Chinese and Japanese")
  // D 重组率
  txt(560, 40, "D. Estimated recombination rates", size: 8pt, anchor: "west", weight: "bold")
  let ox = 590
  let oy = 250
  let w = 320
  let hgt = 150
  ln((ox, oy), (ox + w, oy), stroke: st(ink, 0.8pt))
  ln((ox, oy), (ox, oy - hgt), stroke: st(ink, 0.8pt))
  for (i, lab) in (0, 100, 200, 300, 400).enumerate() {
    let x = ox + i / 500 * w
    ln((x, oy), (x, oy + 4), stroke: st(ink, 0.6pt))
    txt(x, oy + 14, str(lab), size: 6.5pt)
  }
  for (i, lab) in (0, 20, 40, 60).enumerate() {
    let y = oy - i / 60 * hgt
    ln((ox, y), (ox - 4, y), stroke: st(ink, 0.6pt))
    txt(ox - 8, y, str(lab), size: 6.5pt, anchor: "east")
  }
  txt(40, 0, "", size: 1pt)
  txt(430, 200, "Recombination rate", size: 7pt, angle: 90deg)
  txt(700, 228, "Position (kb)", size: 7pt)
  // 峰值曲线
  let peaks = ((10, 12), (30, 8), (55, 6), (85, 5), (120, 4), (140, 6), (160, 3), (175, 5), (205, 38), (225, 12), (235, 5), (245, 16), (255, 4), (270, 6), (285, 3), (300, 8), (315, 4), (340, 11), (360, 3), (385, 7), (395, 6), (410, 28), (430, 58), (445, 10), (465, 15), (480, 2))
  let pts = ()
  for (i, (x, v)) in peaks.enumerate() {
    pts.push((ox + x / 500 * w, oy - v / 60 * hgt))
  }
  pl(pts, stroke: st(ink, 1.2pt))
})
