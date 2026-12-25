// 图 2.30 —— 四项遗忘研究的归一化节省率随时间变化（带误差棒）
// 原图：figures/2.30.png（742×742）
// 说明：Ebbinghaus（红）、Mack（绿）、Seitz（青）、Drost（紫）；
// 横轴为对数时间（秒，千），纵轴为归一化节省率。
#import "hug13_kit.typ": *

#fig(742, 800, wcm: 12.0, (u, P) => {
  let X = logmap(1, 1500, 140, 700)
  let Y = lin(0, 1.0, 662, 47)
  let data = (
    (red, ((1, 0.98, 0.02), (4, 0.70, 0.04), (30, 0.49, 0.045), (60, 0.58, 0.02), (200, 0.46, 0.015), (500, 0.44, 0.02), (1000, 0.38, 0.02))),
    (rgb("#00ff00"), ((1, 0.98, 0.02), (4, 0.79, 0.03), (30, 0.54, 0.05), (60, 0.57, 0.035), (200, 0.65, 0.035), (500, 0.57, 0.035), (1000, 0.48, 0.03))),
    (rgb("#00e5e5"), ((1, 0.99, 0.02), (4, 0.80, 0.03), (30, 0.58, 0.06), (60, 0.60, 0.03), (200, 0.63, 0.05), (500, 0.46, 0.045), (1000, 0.45, 0.04))),
    (rgb("#7a00cc"), ((1, 0.99, 0.015), (4, 0.77, 0.03), (30, 0.60, 0.03), (60, 0.66, 0.03), (200, 0.48, 0.03), (500, 0.36, 0.04), (1000, 0.09, 0.055))),
  )
  for item in data {
    let col = item.at(0)
    let d = item.at(1)
    // 误差棒
    for p in d {
      let px = X(p.at(0))
      let py = Y(p.at(1))
      let e = p.at(2)
      line(u, ((px, Y(p.at(1) - e)), (px, Y(p.at(1) + e))), color: col, w: 1.5pt)
      line(u, ((px - 12, Y(p.at(1) - e)), (px + 12, Y(p.at(1) - e))), color: col, w: 1.5pt)
      line(u, ((px - 12, Y(p.at(1) + e)), (px + 12, Y(p.at(1) + e))), color: col, w: 1.5pt)
    }
    line(u, d.map(p => (X(p.at(0)), Y(p.at(1)))), color: col, w: 1.5pt)
  }

  xaxis(u, 140, 700, 662, X, ticks: (1, 5, 50, 500), fs: 9.75pt, tick: 9)
  yaxis(u, 140, 47, 662, Y, ticks: (0, 0.2, 0.4, 0.6, 0.8, 1.0),
    labels: ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0"), fs: 19pt, tick: 9)
  txt(u, 430, 760, [秒（千）], size: 11pt)
  txt(u, 50, 340, [归一化节省], size: 11pt, rot: -90deg)

  // 右上图例
  let lg = (("Ebbinghaus", red), ("Mack", rgb("#00ff00")), ("Seitz", rgb("#00e5e5")), ("Drost", rgb("#7a00cc")))
  for i in range(lg.len()) {
    let yy = 56 + i * 36
    swatch(u, 490, yy, 24, fill: lg.at(i).at(1), color: ink, w: 2.0pt)
    txt(u, 546, yy + 12, lg.at(i).at(0), size: 8.5pt, anchor: "west")
  }
})
