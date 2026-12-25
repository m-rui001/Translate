// 图 3.42 —— 各周销售量与折扣（百分比变化）
// 原图：figures/3.42.png（747×762）
#import "hug13_kit.typ": *

#fig(747, 762, wcm: 10.5, (u, P) => {
  let X(w) = 140 + (w - 1) * 48.5
  let Y(v) = 600 - v / 80 * 580
  let redc = rgb("#e02020")
  let cyanc = rgb("#20e0e0")
  // 折扣：青色曲线与散点（第 1—13 周）
  let disc = ((1,35.5),(2,35.0),(3,34.0),(4,30.0),(5,29.5),(6,30.5),(7,28.5),(8,28.0),(9,29.5),(10,29.0),(11,28.0),(12,33.5),(13,37.5),(14,38.0))
  line(u, disc.map(p => (X(p.at(0)), Y(p.at(1)))), color: cyanc, w: 2.0pt)
  for p in disc {
    mark(u, "plus", X(p.at(0)), Y(p.at(1)), s: 8, color: cyanc, w: 2.2pt)
  }
  // 销售量：红色曲线与散点
  let sales = ((1,3.5),(2,2.3),(3,2.0),(4,1.8),(5,1.5),(6,1.3),(7,1.4),(8,1.2),(9,1.3),(10,1.4),(11,1.8),(12,2.0),(13,3.2),(14,79.5))
  line(u, sales.map(p => (X(p.at(0)), Y(p.at(1)))), color: redc, w: 2.0pt)
  for p in sales {
    mark(u, "plus", X(p.at(0)), Y(p.at(1)), s: 8, color: redc, w: 2.2pt)
  }
  line(u, ((135, 25), (135, 600)), color: ink, w: 1.8pt)
  line(u, ((135, 600), (735, 600)), color: ink, w: 1.8pt)
  for w in (2, 4, 6, 8, 10, 12, 14) {
    line(u, ((X(w), 600), (X(w), 610)), color: ink, w: 1.3pt)
    txt(u, X(w), 638, str(w), size: 8.5pt)
  }
  for v in (0, 20, 40, 60, 80) {
    line(u, ((135, Y(v)), (147, Y(v))), color: ink, w: 1.3pt)
    txt(u, 122, Y(v), str(v), size: 8.5pt, anchor: "east")
  }
  txt(u, 420, 678, [周], size: 11pt)
  txt(u, 50, 330, [销量（百分比）], size: 9.33pt, rot: -90deg)
  // 图例
  swatch(u, 145, 55, 24, fill: redc, color: ink, w: 1.9pt)
  txt(u, 200, 73, [销售额], size: 10.17pt, anchor: "west")
  swatch(u, 145, 112, 24, fill: cyanc, color: ink, w: 1.9pt)
  txt(u, 200, 130, [折扣], size: 10.17pt, anchor: "west")
})
