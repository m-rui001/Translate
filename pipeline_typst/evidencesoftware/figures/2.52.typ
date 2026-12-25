// 图 2.52 —— 干扰项数量对搜索与响应时间的影响（上下两组面板）
// 原图：figures/2.52.png（747×761）
// 说明：上排方框内为 X/O 与 Q/O 搜索阵列；下排为 4/2/0 个干扰项下的响应时间折线。
#import "hug13_kit.typ": *

#fig(747, 761, wcm: 11.0, (u, P) => {
  // 上排两个搜索框
  rect(u, 78, 15, 374, 360, fill: none, color: rgb("#888888"), w: 1.4pt)
  rect(u, 441, 20, 732, 365, fill: none, color: rgb("#888888"), w: 1.4pt)
  let letters = (
    (138, 95, "X"), (278, 113, "X"), (250, 207, "X"), (167, 253, "X"),
    (472, 86, "Q"), (678, 107, "Q"), (624, 197, "Q"), (571, 216, "Q"),
  )
  for l in letters {
    txt(u, l.at(0), l.at(1), l.at(2), size: 11pt)
  }
  let rings = (
    (168, 150), (307, 153), (222, 285),
    (562, 125), (636, 114), (518, 222),
  )
  for r in rings {
    circle(u, r.at(0), r.at(1), 10, fill: none, color: ink, w: 2.0pt)
  }

  // 下排两幅折线图
  let chart(ox, x1, ybot, xticks, red-d, grn-d, blu-d) = {
    let X(v) = ox + (v - 1) / 7 * (x1 - ox)
    let Y(v) = ybot - 15 - (v - 500) * 0.11
    line(u, ((ox, 385), (ox, ybot)), color: ink, w: 1.5pt)
    line(u, ((ox, ybot), (x1, ybot)), color: ink, w: 1.5pt)
    for v in (1, 2, 3, 4, 5, 6, 7, 8) {
      line(u, ((X(v), ybot), (X(v), ybot - 8)), color: ink, w: 1.2pt)
      txt(u, X(v), ybot + 24, str(v), size: 8.5pt)
    }
    for v in (500, 1000, 1500, 2000, 2500, 3000, 3500) {
      line(u, ((ox, Y(v)), (ox - 8, Y(v))), color: ink, w: 1.2pt)
      txt(u, ox - 12, Y(v), str(v), size: 8.5pt, anchor: "east")
    }
    let draw-d(d, col) = {
      line(u, d.map(p => (X(p.at(0)), Y(p.at(1)))), color: col, w: 1.6pt)
    }
    draw-d(red-d, red)
    draw-d(grn-d, rgb("#00e000"))
    draw-d(blu-d, blue)
    // 图例
    let lg = (("4 个干扰项", red), ("2 个干扰项", rgb("#00e000")), ("0 个干扰项", blue))
    for i in range(lg.len()) {
      let yy = 405 + i * 38
      swatch(u, ox + 12, yy, 27, fill: lg.at(i).at(1), color: ink, w: 1.8pt)
      txt(u, ox + 95, yy + 14, lg.at(i).at(0), size: 9.33pt, anchor: "west")
    }
  }
  chart(82, 362, 748,
    (),
    ((1, 650), (2, 780), (3, 860), (4, 1010), (5, 1320), (6, 1690), (7, 1885), (8, 2080)),
    ((1, 500), (2, 615), (3, 700), (4, 820), (5, 1130), (6, 1700), (7, 1760), (8, 1800)),
    ((1, 400), (2, 490), (3, 540), (4, 660), (5, 880), (6, 1250), (7, 1360), (8, 1640)))
  chart(445, 720, 748,
    (),
    ((1, 1650), (2, 1980), (3, 2230), (4, 2680), (5, 3200), (6, 3550), (7, 3750), (8, 3950)),
    ((1, 1050), (2, 1450), (3, 1700), (4, 2000), (5, 2350), (6, 2620), (7, 2880), (8, 3050)),
    ((1, 550), (2, 650), (3, 760), (4, 960), (5, 1500), (6, 1820), (7, 2050), (8, 2300)))
  // 左侧纵轴标题
  txt(u, 38, 560, [响应时间], size: 10.17pt, rot: -90deg)
})
