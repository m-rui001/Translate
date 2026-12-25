// 图 3.27 —— 2—6 人小组的个体产出/估计差异分布（核密度曲线）
// 原图：figures/3.27.png（764×797）
#import "hug13_kit.typ": *

#fig(764, 797, wcm: 11.0, (u, P) => {
  let X(v) = 75 + (v + 80) / 110 * 655
  let Y(v) = 730 - v / 0.036 * 650
  // 零参考竖线
  line(u, ((X(0), 40), (X(0), 730)), color: rgb("#888888"), w: 1.6pt)
  // 五条密度曲线（由多个高斯峰叠加）
  let gauss(x, mu, sig) = calc.exp(-0.5 * calc.pow((x - mu) / sig, 2))
  let dens(x, peaks) = {
    let s = 0.0
    for p in peaks { s = s + p.at(1) * gauss(x, p.at(0), p.at(2)) }
    s
  }
  let curves = (
    (rgb("#ff0000"), (( -38, 0.024, 14), (-20, 0.012, 12))),
    (rgb("#e8e000"), ((-30, 0.018, 16), (-8, 0.008, 10))),
    (rgb("#00d000"), ((-22, 0.012, 15), (2, 0.008, 10))),
    (cyan, ((-14, 0.008, 15), (8, 0.006, 10))),
    (rgb("#d000d0"), ((-6, 0.005, 15), (14, 0.004, 10))),
  )
  for c in curves {
    let peaks = c.at(1)
    // 归一化峰值到约 0.032
    let pts = ()
    let mx = 0.0
    for i in range(161) {
      let x = -80 + i * 110 / 160
      let v = dens(x, peaks)
      if v > mx { mx = v }
    }
    for i in range(161) {
      let x = -80 + i * 110 / 160
      let v = dens(x, peaks) / mx * 0.032
      pts.push((X(x), Y(v)))
    }
    line(u, pts, color: c.at(0), w: 1.9pt)
  }
  line(u, ((75, 30), (75, 730)), color: ink, w: 1.8pt)
  line(u, ((75, 730), (740, 730)), color: ink, w: 1.8pt)
  for v in (-80, -60, -40, -20, 0, 20) {
    line(u, ((X(v), 730), (X(v), 718)), color: ink, w: 1.3pt)
    txt(u, X(v), 762, str(v), size: 9.75pt)
  }
  for v in (0.0, 0.01, 0.02, 0.03) {
    line(u, ((75, Y(v)), (87, Y(v))), color: ink, w: 1.3pt)
    txt(u, 62, Y(v), str(v), size: 8.5pt, anchor: "east")
  }
  txt(u, 420, 790, [个体（密度）], size: 11pt)
  txt(u, 42, 380, [差值], size: 11pt, rot: -90deg)
  // 图例
  let lg = (("2 人", rgb("#ff0000")), ("3 人", rgb("#e8e000")), ("4 人", rgb("#00d000")), ("5 人", cyan), ("6 人", rgb("#d000d0")))
  for i in range(lg.len()) {
    let col-i = calc.rem(i, 3)
    let row-i = calc.quo(i, 3)
    swatch(u, 470 + col-i * 95, 45 + row-i * 55, 26, fill: lg.at(i).at(1), color: ink, w: 1.9pt)
    txt(u, 470 + col-i * 95 + 75, 63 + row-i * 55, lg.at(i).at(0), size: 9.75pt, anchor: "west")
  }
})
