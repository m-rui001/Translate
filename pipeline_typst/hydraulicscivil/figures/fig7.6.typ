// =====================================================================
// 图 7.6 —— 斜闸门上的静水压力分布（几何尺寸 4.0 m、3.0 m、L）
// 原图：figures/fig7.6.png（565×358）
// 水深 4.0 m，斜板长 L，板上压力垂直于板面，沿水深线性增长。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 565
#let H = 358
#let k = kit(W, H, wcm: 11.0)
#let (P, arr, txt, u) = (k.P, k.arr, k.txt, k.u)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")

#let wtri(x, y) = {
  draw.line(P(x - 13, y - 12), P(x + 13, y - 12), P(x, y + 4), close: true,
    fill: blue, stroke: st(blue, 0.8pt))
  draw.line(P(x - 9, y + 8), P(x + 9, y + 8), stroke: st(blue, 1.1pt))
  draw.line(P(x - 6, y + 13), P(x + 6, y + 13), stroke: st(blue, 1.1pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 地面与水底
  draw.line(P(95, 297), P(382, 297), stroke: st(ink, 2.6pt))
  let x = 100
  while x < 380 {
    draw.line(P(x, 300), P(x + 22, 322), stroke: st(ink, 2.0pt))
    draw.line(P(x + 22, 300), P(x, 322), stroke: st(ink, 2.0pt))
    x += 28
  }
  // 左侧尺寸界线
  draw.line(P(110, 104), P(110, 297), stroke: st(ink, 1.2pt))
  draw.line(P(102, 112), P(122, 96), stroke: st(ink, 1.8pt))
  draw.line(P(102, 305), P(122, 289), stroke: st(ink, 1.8pt))

  // 水面与闸门
  draw.line(P(110, 104), P(487, 104), stroke: st(blue, 2.0pt))
  wtri(245, 104)
  draw.line(P(387, 297), P(512, 58), stroke: st(ink, 5.0pt))

  // 蓝色压力分布线与箭头（垂直于闸门）
  draw.line(P(300, 160), P(388, 297), stroke: st(blue, 1.8pt))
  let arrows = (((345, 128), (414, 148)), ((322, 190), (383, 213)), ((270, 250), (330, 275)))
  for (a, b) in arrows {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(blue, 3.0pt),
      mark: (end: "triangle", scale: 1.3, fill: blue))
  }

  // 尺寸 4.0 m
  txt(58, 185, [4.0 m], size: 26pt)
  // 尺寸 3.0 m
  draw.line(P(350, 58), P(478, 58), stroke: st(ink, 2.4pt))
  draw.line(P(340, 68), P(360, 48), stroke: st(ink, 2.6pt))
  draw.line(P(468, 68), P(488, 48), stroke: st(ink, 2.6pt))
  txt(415, 32, [3.0 m], size: 26pt)
  // 尺寸 L
  draw.line(P(515, 130), P(407, 315), stroke: st(ink, 2.2pt))
  draw.line(P(503, 122), P(523, 134), stroke: st(ink, 2.4pt))
  draw.line(P(400, 308), P(418, 322), stroke: st(ink, 2.4pt))
  txt(500, 240, [$L$], size: 26pt)
  // 辅助虚线
  draw.line(P(455, 104), P(538, 132), stroke: st(ink, 1.4pt, dash: (2pt, 3pt)))
  draw.line(P(387, 297), P(425, 320), stroke: st(ink, 1.4pt, dash: (2pt, 3pt)))

  // h' 标注与箭头
  draw.line(P(160, 108), P(160, 180), stroke: st(ink, 3.0pt),
    mark: (end: "triangle", scale: 1.4, fill: ink))
  txt(190, 130, [$h'$], size: 24pt)
  // 1' 与法向箭头
  txt(478, 128, [$1'$], size: 24pt)
  draw.line(P(440, 152), P(468, 140), stroke: st(ink, 2.6pt),
    mark: (end: "triangle", scale: 1.2, fill: ink))
})
