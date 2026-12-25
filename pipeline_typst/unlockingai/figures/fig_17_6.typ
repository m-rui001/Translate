// =====================================================================
// 图 17.6  2.4 GHz 频段频谱时频图：(a) Wi-Fi 帧（洋红框）；
//          (b) Wi-Fi 帧与 Collision（黄框）标注
// 原图：fig_17_6.png（1032×580 px）。底图为青绿色噪声纹理（用点阵/
// 色带示意），框线与坐标轴按原图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 1032
#let H = 580
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let magenta = rgb("#d020d0")
#let yellow = rgb("#e8e020")

#canvas({
  draw.rect(P(0, 0), P(1032, 580), fill: white, stroke: none)
  let panel(oy, ph, boxes, legend: false, label: none) = {
    let x0 = 100; let pw = 900
    // 底图：青绿噪声（矩形色带 + 伪随机条纹）
    draw.rect(P(x0, oy), P(x0 + pw, oy + ph), fill: rgb("#1f7f86"), stroke: none)
    // 竖向能量柱（Wi-Fi 帧位置的浅绿亮带）
    for b in boxes {
      let (bx1, by1, bx2, by2, col) = b
      let col2 = if col == magenta { rgb("#3ab8a0") } else { rgb("#5ac070") }
      draw.rect(P(bx1, by1), P(bx2, by2), fill: col2, stroke: none)
    }
    // 噪声斑纹（小点）
    for j in range(0, 14) {
      for i in range(0, 46) {
        let rx = x0 + i * 20 + calc.rem(j, 2) * 8
        let ry = oy + 4 + j * (ph - 8) / 14
        let v = calc.rem(i * 37 + j * 91, 17) / 17.0
        if v > 0.72 {
          draw.rect(P(rx, ry), P(rx + 10, ry + ph / 32), fill: rgb("#2f9aa0"), stroke: none)
        } else if v < 0.12 {
          draw.rect(P(rx + 4, ry + 3), P(rx + 12, ry + 3 + ph / 40), fill: rgb("#176a72"), stroke: none)
        }
      }
    }
    // 标注框
    for b in boxes {
      let (bx1, by1, bx2, by2, col) = b
      draw.rect(P(bx1, by1), P(bx2, by2), fill: none, stroke: 2.4pt + col)
    }
    // 坐标框
    draw.rect(P(x0, oy), P(x0 + pw, oy + ph), fill: none, stroke: 1pt + black)
    for t in (0, 50, 100, 150, 200, 250) {
      let xx = x0 + t / 250 * pw
      draw.content(P(xx, oy + ph + 14), text(size: 10pt)[#t], anchor: "center")
    }
    for f in (2.40, 2.41, 2.42) {
      let yy = oy + ph - (f - 2.393) / 0.03 * ph
      draw.content(P(x0 - 12, yy), text(size: 10pt)[#rotate(-90deg)[#f]], anchor: "center")
    }
    draw.content(P(x0 + pw / 2, oy + ph + 38), text(size: 11pt)[time [µs]], anchor: "center")
    draw.content(P(30, oy + ph / 2), text(size: 11pt)[#rotate(-90deg)[frequency \[GHz\]]], anchor: "center")
    if legend {
      draw.line(P(700, oy - 18), P(748, oy - 18), stroke: 2.4pt + yellow)
      draw.content(P(756, oy - 18), text(size: 11pt)[冲突], anchor: "west")
      draw.line(P(860, oy - 18), P(908, oy - 18), stroke: 2.4pt + magenta)
      draw.content(P(916, oy - 18), text(size: 11pt)[Wi-Fi], anchor: "west")
    }
    if label != none {
      draw.content(P(x0 + pw / 2, oy + ph + 58), text(size: 11pt, label), anchor: "center")
    }
  }
  // (a)：一系列 Wi-Fi 帧（洋红框）
  let bn1 = 96; let by1 = 28; let by2 = 232
  let w1 = ((108, 36, 126, by2, magenta), (128, 44, 148, by2 - 6, magenta), (140, 68, 250, by2, magenta), (258, 44, 272, by2, magenta), (284, 70, 406, by2, magenta), (430, 36, 446, by2, magenta), (447, 42, 470, by2, magenta), (478, 62, 560, by2, magenta), (566, 42, 580, by2, magenta), (592, 48, 608, by2, magenta), (620, 70, 684, by2, magenta), (700, 36, 716, by2, magenta), (724, 70, 792, by2, magenta), (804, 42, 822, by2, magenta), (828, 68, 900, by2, magenta), (910, 48, 930, by2, magenta), (944, 92, 972, by2, magenta))
  panel(96, 196, w1, label: [(a)])
  // (b)：Wi-Fi + Collision 框
  let by1b = 348; let by2b = 532
  let w2 = ((112, 362, 138, by2b, magenta), (114, 392, 136, by2b - 10, yellow), (142, 360, 170, by2b, yellow), (176, 360, 310, by2b, magenta), (308, 356, 316, by2b, yellow), (530, 368, 638, by2b, magenta), (660, 368, 762, by2b, magenta), (810, 368, 932, by2b, magenta), (322, 352, 508, by2b, yellow))
  panel(348, 186, w2, legend: true, label: [(b)])
})
