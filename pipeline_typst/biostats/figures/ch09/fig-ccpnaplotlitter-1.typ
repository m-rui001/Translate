#import "../_vec_common.typ": *
// 群落 CCA：按凋落物分面（Litter1 / Litter2）的点图
#fig(640, 960, 10.5 / 640, P => {
  let cols = (rgb("#e41a1c"), rgb("#377eb8"), rgb("#4daf4a"), rgb("#984ea3"))
  let facets = (("Litter1", 160, 390), ("Litter2", 410, 630))
  for (name, xa, xb) in facets {
    gpanel(P, xa, 40, xb, 760, xg: (xa + 25, xa + 80, xa + 135), yg: (140, 290, 440, 590, 700))
    t(P, (xa + xb) / 2, 28, name, size: 7pt, anchor: "center")
    for k in range(130) {
      let x = xa + 80 + 45 * calc.sin(k * 0.71) * calc.sin(k * 0.17)
      let y = 530 - 300 * calc.abs(calc.sin(k * 0.37)) - 120 * calc.cos(k * 0.57)
      let yy = calc.max(150, calc.min(740, y))
      draw.line(P(x, yy - 5), P(x - 4, yy + 4), P(x + 4, yy + 4), closed: true, stroke: (paint: rgb("#555555"), thickness: 0.5pt))
    }
    for k in range(90) {
      let x = xa + 80 + 12 * calc.sin(k * 1.3)
      let c = cols.at(calc.rem(k, 4))
      if k < 55 {
        let y2 = 400 + 170 * calc.sin(k * 0.33)
        draw.circle(P(x, y2), radius: 1.8pt, fill: c, stroke: none)
      }
    }
    for (s, dx, dy) in (("383", 30, 470), ("383", 55, 530), ("331", 12, 600), ("370", 45, 650), ("370", 20, 700)) {
      t(P, xa + dx, dy, s, size: 4.6pt)
    }
  }
  t(P, 320, 790, [Axis2 [4% variance]], size: 8pt, anchor: "center")
  t(P, 20, 400, [Axis1 [10% variance]], size: 8pt, anchor: "center", rot: -90deg)
  for (y, s) in ((120, [3]), (265, [2]), (410, [1]), (555, [0]), (700, [-1])) {
    t(P, 24, y, s, size: 6pt, anchor: "end")
  }
  for (x, s) in ((180, [-10]), (245, [-5]), (305, [0]), (335, [5])) { t(P, x, 775, s, size: 6pt, anchor: "center") }
  let lx = 150
  for (i, (c, s)) in ((cols.at(0), [Clostridiales]), (cols.at(1), [Bacteroidales]), (cols.at(2), [Lactobacillales]), (cols.at(3), [Coriobact])).enumerate() {
    draw.circle(P(lx + i * 110, 825), radius: 3pt, fill: c, stroke: none)
    t(P, lx + i * 110 + 8, 828, s, size: 5.6pt)
  }
})
