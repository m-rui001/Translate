// =====================================================================
// 图 8.21 —— 珠饰/植物种子状小件显微照片（a、b、c）
// 原图：figures/fig_8.21.jpg（1053×382）
// 说明：a. 浅灰白色近球体（表面有暗色裂缝与凹坑），附 1 mm 比例尺；
//       b. 深灰近球体（有中缝/裂线与小孔），附 0.5 mm 比例尺；
//       c. 黑底上密集成簇的桶形小粒（中部有纵缝，表面粗糙），附 1 mm
//          比例尺。均为灰阶显微照片的矢量示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1053
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let ink = rgb("#222222")
#let grd = rgb("#5a5a5a")
#let grm = rgb("#8e8e8e")
#let grl = rgb("#c2c2c2")

// 斑驳球体：径向渐变用多层同心圆 + 斑点模拟
#let sphere(cx, cy, r, dark: false) = {
  let base = if dark { rgb("#3a3a3a") } else { rgb("#b0aea8") }
  draw.circle(P(cx, cy), radius: r * u, fill: base, stroke: (paint: rgb("#3a3a3a"), thickness: 0.8pt))
  // 边缘暗圈
  draw.circle(P(cx, cy), radius: r * u, fill: none, stroke: (paint: rgb("#2e2e2e"), thickness: 3pt))
  // 高光（左上）
  draw.circle(P(cx - r * 0.25, cy - r * 0.25), radius: r * 0.5 * u, fill: if dark { rgb("#5e5e5e") } else { rgb("#d4d2cc") }, stroke: none)
  draw.circle(P(cx - r * 0.32, cy - r * 0.32), radius: r * 0.22 * u, fill: if dark { rgb("#7a7a7a") } else { rgb("#e8e6e0") }, stroke: none)
  // 表面斑点/颗粒
  let n = if dark { 20 } else { 45 }
  for i in range(n) {
    let fx = calc.fract(i * 0.6180339 + 0.13)
    let fy = calc.fract(i * 0.7548776 + 0.37)
    let a = (fx * 2 - 1) * r * 0.86
    let b = (fy * 2 - 1) * r * 0.86
    if a * a + b * b < (r * 0.86) * (r * 0.86) {
      draw.circle(P(cx + a, cy + b), radius: (1 + 2.4 * calc.fract(i * 0.41)) * u,
        fill: if dark { rgb("#2a2a2a") } else { rgb("#7a7872") }, stroke: none)
    }
  }
}
// 桶形小粒（c 图）：椭圆体 + 中央纵缝 + 表面粗糙
#let barrel(cx, cy, rx, ry, rot: 0deg) = {
  let pts = ()
  for k in range(18) {
    let a = k * 20deg
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: rgb("#7e7e7e"), stroke: (paint: rgb("#1e1e1e"), thickness: 1.2pt))
  // 左上高光
  draw.line(P(cx - rx * 0.5, cy - ry * 0.2), P(cx - rx * 0.1, cy - ry * 0.62), P(cx + rx * 0.4, cy - ry * 0.4),
    P(cx + rx * 0.1, cy - ry * 0.1), close: true, fill: rgb("#b0b0b0"), stroke: none)
  // 右下暗面
  draw.line(P(cx - rx * 0.3, cy + ry * 0.5), P(cx + rx * 0.5, cy + ry * 0.2), P(cx + rx * 0.56, cy + ry * 0.5),
    P(cx + rx * 0.1, cy + ry * 0.72), close: true, fill: rgb("#3e3e3e"), stroke: none)
  // 中央纵缝（黑 + 亮唇）
  draw.line(P(cx, cy - ry * 0.88), P(cx - 2, cy), P(cx, cy + ry * 0.88), stroke: (paint: rgb("#141414"), thickness: 3.4pt))
  draw.line(P(cx - 5, cy - ry * 0.8), P(cx - 6, cy), P(cx - 5, cy + ry * 0.8), stroke: (paint: rgb("#d8d8d8"), thickness: 1.6pt))
  // 颗粒
  for i in range(14) {
    let fx = calc.fract(i * 0.6180339 + 0.21)
    let fy = calc.fract(i * 0.7548776 + 0.48)
    draw.circle(P(cx + (fx - 0.5) * rx * 1.3, cy + (fy - 0.5) * ry * 1.3),
      radius: (1 + 1.6 * calc.fract(i * 0.37)) * u, fill: if calc.even(i) { rgb("#b8b8b8") } else { rgb("#3a3a3a") }, stroke: none)
  }
}
// 比例尺（黑线带端刻）
#let sbar(x0, x1, y, s: "1 mm") = {
  draw.line(P(x0, y), P(x1, y), stroke: (paint: ink, thickness: 2.4pt))
  draw.line(P(x0, y - 7), P(x0, y + 7), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(x1, y - 7), P(x1, y + 7), stroke: (paint: ink, thickness: 1.6pt))
  draw.content(P((x0 + x1) / 2, y - 16), text(size: 10pt)[#s], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= a. 浅灰球体（1 mm） =================
  sphere(100, 190, 90, dark: false)
  // 球面暗色裂缝/凹坑（a 图左上较大暗斑与裂纹）
  draw.line(P(46, 150), P(76, 126), P(110, 118), P(140, 136), P(150, 168), P(128, 190), P(92, 196),
    P(62, 180), close: true, fill: rgb("#5a5852"), stroke: none)
  draw.line(P(58, 240), P(86, 262), P(122, 256), P(142, 236), stroke: (paint: rgb("#3e3c38"), thickness: 3pt))
  draw.line(P(100, 230), P(98, 272), stroke: (paint: rgb("#3e3c38"), thickness: 2pt))
  draw.content(P(34, 340), text(size: 11pt)[a.], anchor: "center")
  sbar(160, 208, 336, s: "1 mm")

  // ================= b. 深灰球体（0.5 mm） =================
  sphere(290, 196, 58, dark: true)
  // 中缝裂线（深色）
  draw.line(P(290, 140), P(284, 196), P(290, 252), stroke: (paint: rgb("#141414"), thickness: 3pt))
  draw.line(P(266, 164), P(300, 160), P(330, 170), stroke: (paint: rgb("#161616"), thickness: 2pt))
  draw.line(P(262, 210), P(294, 216), P(326, 206), stroke: (paint: rgb("#161616"), thickness: 2pt))
  // 小亮斑
  draw.circle(P(304, 180), radius: 4 * u, fill: rgb("#e0e0e0"), stroke: none)
  draw.content(P(216, 340), text(size: 11pt)[b.], anchor: "center")
  sbar(272, 322, 338, s: "0.5 mm")

  // ================= c. 密集桶形小粒（深色背景） =================
  draw.rect(P(404, 12), P(1040, 372), fill: rgb("#1a1a1a"), stroke: none)
  // 多枚桶形小粒，大小不一、略旋转（用 cx,cy,rx,ry 列表）
  let items = (
    (470, 110, 40, 54), (545, 70, 46, 50), (630, 86, 36, 46), (700, 64, 52, 46),
    (790, 88, 42, 50), (870, 70, 46, 52), (950, 96, 38, 48), (1010, 110, 32, 44),
    (444, 200, 44, 52), (520, 176, 50, 46), (598, 190, 44, 56), (672, 166, 46, 44),
    (752, 180, 54, 48), (832, 170, 44, 52), (906, 186, 40, 50), (976, 196, 44, 46),
    (440, 300, 40, 48), (508, 296, 46, 42), (580, 306, 42, 50), (654, 292, 48, 44),
    (728, 306, 46, 50), (800, 294, 42, 48), (876, 306, 46, 44), (944, 300, 40, 46),
    (1004, 304, 34, 42),
  )
  for it in items { barrel(it.at(0), it.at(1), it.at(2), it.at(3)) }
  // 前景较大的一枚（左下）
  barrel(470, 336, 46, 40)
  draw.content(P(422, 354), text(size: 11pt, fill: rgb("#e8e8e8"))[约], anchor: "center")
  // 1 mm 比例尺（右下，白底黑线）
  draw.rect(P(964, 314), P(1034, 352), fill: white, stroke: none)
  draw.line(P(972, 338), P(1026, 338), stroke: (paint: ink, thickness: 2.4pt))
  draw.line(P(972, 330), P(972, 346), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(1026, 330), P(1026, 346), stroke: (paint: ink, thickness: 1.6pt))
  draw.content(P(998, 324), text(size: 10pt)[1 mm], anchor: "center")
})
