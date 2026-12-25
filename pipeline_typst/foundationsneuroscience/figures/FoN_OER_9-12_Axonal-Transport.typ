// ============================================================
//  图：轴突运输机制（FoN_OER_9-12_Axonal-Transport，1281x501）
//  顺行运输：成分自胞体沿微管移向轴突末梢（如含神经肽的囊泡）；
//  逆行运输：成分自末梢运回胞体，以便降解或回收。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 501 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 树突分支：两级贝塞尔（主干 + 末梢分叉），首尾点由调用处给出
#let dendrite(u, pts, stroke: 2.4pt) = {
  let P(x, y) = (x * u, -y * u)
  draw.bezier(P(pts.at(0).at(0), pts.at(0).at(1)), P(pts.at(3).at(0), pts.at(3).at(1)),
              P(pts.at(1).at(0), pts.at(1).at(1)), P(pts.at(2).at(0), pts.at(2).at(1)), stroke: stroke + INK)
}
// 轴突末梢分支末端的小膨体（终扣）
#let bouton(u, x, y, r: 7) = {
  draw.circle(P(x, y), radius: r * u, fill: white, stroke: 2pt + INK)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 501), fill: white, stroke: none)

  // ---------- 顶部的两条运输方向箭头 ----------
  T(P(760, 50), [逆行转运], size: 10.5pt)
  draw.line(P(1175, 80), P(360, 80), stroke: 2.2pt + INK, mark: (end: ">", fill: INK, scale: 0.65))
  T(P(760, 168), [顺行转运], size: 10.5pt)
  draw.line(P(360, 207), P(1175, 207), stroke: 2.2pt + INK, mark: (end: ">", fill: INK, scale: 0.65))

  // ---------- 树突分支（自胞体向左上方/左下方展开）----------
  dendrite(u, ((192, 306), (150, 250), (128, 200), (108, 158)))
  dendrite(u, ((108, 158), (92, 120), (70, 100), (52, 86)))
  dendrite(u, ((108, 158), (136, 132), (160, 124), (184, 114)))
  dendrite(u, ((104, 172), (76, 154), (52, 150), (34, 140)))
  dendrite(u, ((188, 318), (140, 290), (96, 270), (60, 252)))
  dendrite(u, ((60, 252), (42, 226), (34, 204), (30, 186)))
  dendrite(u, ((60, 252), (48, 278), (38, 296), (26, 310)))
  dendrite(u, ((186, 336), (140, 344), (92, 346), (48, 340)))
  dendrite(u, ((48, 340), (34, 362), (24, 378), (18, 394)))
  dendrite(u, ((192, 350), (146, 382), (104, 404), (72, 426)))
  dendrite(u, ((72, 426), (58, 446), (46, 462), (36, 472)))
  dendrite(u, ((72, 426), (96, 444), (116, 458), (132, 468)))
  dendrite(u, ((200, 358), (168, 402), (142, 432), (120, 462)))
  dendrite(u, ((120, 462), (108, 480), (98, 490), (88, 496)))
  dendrite(u, ((120, 462), (146, 476), (172, 486), (196, 490)))

  // ---------- 胞体与细胞核 ----------
  draw.circle(P(224, 325), radius: (46 * u, 36 * u), fill: white, stroke: 2.2pt + INK)
  draw.circle(P(224, 325), radius: (22 * u, 16 * u), fill: white, stroke: 1.6pt + INK)

  // ---------- 轴突与髓鞘（10 节，节间留出郎飞结间隙）----------
  draw.bezier(P(268, 325), P(300, 325), P(282, 325), P(292, 325), stroke: 2.4pt + INK)
  draw.line(P(292, 325), P(1140, 325), stroke: 2.4pt + INK)
  for i in range(10) {
    let x0 = 297 + i * 85.3
    draw.rect(P(x0, 308), P(x0 + 62, 341), radius: 0.14,
              fill: rgb("#a6a8ab"), stroke: none)
  }

  // ---------- 轴突末梢分支与终扣 ----------
  draw.bezier(P(1138, 325), P(1180, 325), P(1152, 325), P(1168, 325), stroke: 2.4pt + INK)
  draw.bezier(P(1176, 325), P(1218, 270), P(1192, 322), P(1206, 296), stroke: 2pt + INK)
  draw.bezier(P(1176, 325), P(1236, 300), P(1200, 320), P(1222, 310), stroke: 2pt + INK)
  draw.bezier(P(1176, 325), P(1244, 336), P(1200, 328), P(1226, 332), stroke: 2pt + INK)
  draw.bezier(P(1176, 325), P(1230, 380), P(1200, 342), P(1218, 364), stroke: 2pt + INK)
  draw.bezier(P(1176, 325), P(1194, 418), P(1184, 350), P(1190, 386), stroke: 2pt + INK)
  for (bx, by) in ((1222, 264), (1240, 300), (1248, 337), (1234, 384), (1196, 422)) {
    bouton(u, bx, by, r: 8)
  }
})
