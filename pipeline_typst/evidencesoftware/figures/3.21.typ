// 图 3.21 —— 三类船只在 1942—1945 年的工作量（百万人时）
// 原图：figures/3.21.png（747×740）
#import "hug13_kit.typ": *

#fig(747, 740, wcm: 10.5, (u, P) => {
  let X(year) = 130 + (year - 1942) * 127
  let Y(v) = 630 - (v - 0.4) * 560
  let redc = rgb("#ff2020")
  let grnc = rgb("#00e000")
  let bluc = rgb("#0000d0")
  // 自由轮船（红）：按日期与工作量聚类生成
  for i in range(110) {
    let yr = 1942.15 + (i / 109) * 3.4
    let base = if yr < 1943.0 { 1.15 - 0.55 * (yr - 1942.15) / 0.85 } else if yr < 1944.0 { 0.72 - 0.12 * (yr - 1943) } else { 0.65 - 0.08 * (yr - 1944) }
    let yy = base + 0.09 * calc.sin(i * 2.7) + 0.05 * calc.cos(i * 1.3)
    if yy > 0.52 and yy < 1.42 {
      mark(u, "plus", X(yr), Y(yy), s: 6, color: redc, w: 1.8pt)
    }
  }
  // 油轮（蓝）
  for i in range(26) {
    let yr = 1943.72 + (i / 25) * 0.52
    let base = 0.96 - 0.26 * (yr - 1943.72) / 0.52
    let yy = base + 0.055 * calc.sin(i * 2.3)
    mark(u, "plus", X(yr), Y(yy), s: 6, color: bluc, w: 1.8pt)
  }
  // Colliers（绿）
  for i in range(26) {
    let yr = 1945.15 + (i / 25) * 0.75
    let base = if i < 3 { 1.05 } else { 0.72 + 0.03 * calc.sin(i * 1.9) }
    let yy = base + 0.05 * calc.sin(i * 3.1)
    mark(u, "plus", X(yr), Y(yy), s: 6, color: grnc, w: 1.8pt)
  }
  line(u, ((115, 15), (115, 630)), color: ink, w: 1.8pt)
  line(u, ((115, 630), (735, 630)), color: ink, w: 1.8pt)
  for y in (1943, 1944, 1945) {
    line(u, ((X(y), 630), (X(y), 640)), color: ink, w: 1.3pt)
    txt(u, X(y), 672, str(y), size: 9.75pt)
  }
  for v in (0.6, 0.8, 1.0, 1.2, 1.4) {
    line(u, ((115, Y(v)), (127, Y(v))), color: ink, w: 1.3pt)
    txt(u, 102, Y(v), str(v), size: 8.5pt, anchor: "east")
  }
  txt(u, 420, 712, [交付日期], size: 11pt)
  txt(u, 50, 330, [工作量（百万人时）], size: 8.5pt, rot: -90deg)
  let lg = (("自由轮船", redc), ("Colliers", grnc), ("油轮", bluc))
  for i in range(lg.len()) {
    let yy = 55 + i * 46
    swatch(u, 340, yy, 25, fill: lg.at(i).at(1), color: ink, w: 1.8pt)
    txt(u, 420, yy + 16, lg.at(i).at(0), size: 11pt, anchor: "west")
  }
})
