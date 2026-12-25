// 图 3.34 —— 工作量与 ESLOC（按项目类别，双对数散点）
// 原图：figures/3.34.png（747×786）
#import "hug13_kit.typ": *

#fig(747, 786, wcm: 10.5, (u, P) => {
  let X(v) = 140 + calc.log(v / 10, base: 10) * 190
  let Y(v) = 640 - calc.log(v / 1, base: 10) * 185
  let X2(v) = 140 + calc.log(v, base: 10) * 190
  let X(v) = 140 + calc.log(v / 10, base: 10) * 185
  // 四类项目：军事地面（红）、军事移动（绿）、军标航空电子（青）、无人航天（紫）
  let groups = (
    (red, 1.0, 11.0, 0.7, 1.6),
    (rgb("#00c000"), 0.8, 9.0, 3.0, 2.8),
    (cyan, 0.9, 10.5, 2.2, 4.6),
    (rgb("#8000e0"), 0.8, 7.0, 7.5, 6.2),
  )
  for gi in range(groups.len()) {
    let g = groups.at(gi)
    for i in range(38) {
      let lx = g.at(1) + 1.3 * calc.abs(calc.sin(i * 1.73 + gi)) + 0.15 * calc.cos(i * 0.7)
      let ly = g.at(2) + 0.72 * (lx - g.at(1)) + 0.25 * calc.sin(i * 2.31 + gi * 1.3)
      let xv = calc.pow(10, lx) * 10
      let yv = calc.pow(10, ly)
      if yv > 0.9 and yv < 190 and xv > 9 and xv < 3300 {
        let px = 140 + lx * 185
        let py = 640 - ly * 185
        mark(u, "plus", px, py, s: 7, color: g.at(0), w: 1.8pt)
      }
    }
    // 每类的上/下回归线
    let x1 = calc.pow(10, g.at(1) - 0.35)
    let x2 = calc.pow(10, g.at(3))
    let y1 = calc.pow(10, g.at(2) - 0.35 * 0.72) * 10
    let y2 = calc.pow(10, g.at(4)) * 10
    // 注：使用像素计算，pixel y = 640 - log10(y) * 185（y 为 ESLOC）
    let p1x = 140 + (g.at(1) - 0.35) * 185
    let p2x = 140 + g.at(3) * 185
    let p1a = 640 - (g.at(2) - 0.35 * 0.72) * 185
    let p2a = 640 - g.at(4) * 185
    let p1b = 640 - (g.at(2) + 0.15) * 185
    let p2b = 640 - (g.at(4) + 0.95) * 185
    line(u, ((p1x, p1a), (p2x, p2a)), color: g.at(0), w: 1.8pt)
    line(u, ((p1x + 8, p1b), (p2x - 8, p2b)), color: g.at(0), w: 1.8pt)
  }
  line(u, ((125, 25), (125, 640)), color: ink, w: 1.8pt)
  line(u, ((125, 640), (700, 640)), color: ink, w: 1.8pt)
  // 横轴 10—2000 对数刻度
  let xt = ((10, 140), (20, 190), (50, 260), (100, 315), (200, 370), (500, 445), (1000, 505), (2000, 570))
  for (v, px) in xt {
    line(u, ((px, 640), (px, 650)), color: ink, w: 1.3pt)
    txt(u, px, 678, str(v), size: 8.5pt)
  }
  for v in (1, 2, 5, 10, 20, 50, 100) {
    let py = 640 - calc.log(v, base: 10) * 185
    line(u, ((125, py), (137, py)), color: ink, w: 1.3pt)
    txt(u, 112, py, str(v), size: 8.5pt, anchor: "east")
  }
  txt(u, 410, 730, [工作量（月）], size: 11pt)
  txt(u, 50, 330, [ESLOC（千行）], size: 9.75pt, rot: -90deg)
  // 图例
  let lg = (("军事地面", red), ("军事移动", rgb("#00c000")), ("军标航空电子", cyan), ("无人航天", rgb("#8000e0")))
  for i in range(lg.len()) {
    let yy = 355 + i * 40
    swatch(u, 420, yy, 25, fill: lg.at(i).at(1), color: ink, w: 1.8pt)
    txt(u, 490, yy + 16, lg.at(i).at(0), size: 9.75pt, anchor: "west")
  }
})
