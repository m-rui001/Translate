#import "../_vec_common.typ": *
// 三变量成对关系矩阵：meanNucInt / meanActIntInNuc / meanActIntInCell
#fig(960, 960, 11.5 / 960, P => {
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  let names = ("meanNucInt", "meanActIntInNuc", "meanActIntInCell")
  let x0 = 60
  let y0 = 40
  let s = 300
  // 每个面板灰底 + 白网格
  for r in range(3) {
    for c in range(3) {
      let xa = x0 + c * s
      let ya = y0 + r * s
      gpanel(P, xa, ya, xa + s, ya + s, xg: (xa + 50, xa + 100, xa + 150, xa + 200, xa + 250), yg: (ya + 50, ya + 100, ya + 150, ya + 200, ya + 250))
      if r == 0 {
        let w = names.at(c).len() * 5.4 + 20
        draw.rect(P(xa + s / 2 - w / 2, ya - 30), P(xa + s / 2 + w / 2, ya - 4), fill: rgb("#d9d9d9"), stroke: none)
        t(P, xa + s / 2, ya - 22, names.at(c), size: 7.5pt, anchor: "center")
      }
      if c == 2 {
        let w = names.at(r).len() * 5.4 + 20
        draw.rect(P(xa + s - 30, ya + s / 2 - w / 2), P(xa + s - 4, ya + s / 2 + w / 2), fill: rgb("#d9d9d9"), stroke: none)
        t(P, xa + s - 17, ya + s / 2, names.at(r), size: 7.5pt, anchor: "center", rot: -90deg)
      }
    }
  }
  // 对角：密度曲线
  let dens = ((0.35, 0.72, 0.12, 0.04), (0.15, 0.95, 0.2, 0.1), (0.18, 0.62, 0.09, 0.04))
  for (i, (a, b, m, sd)) in dens.enumerate() {
    let xa = x0 + i * s
    let ya = y0 + i * s
    let pts = ()
    for k in range(41) {
      let q = k / 40
      let x = xa + 40 + 220 * q
      let y = ya + 220 - 140 * calc.exp(-((q - b) * (q - b)) / (2 * sd * sd)) - a * 60 * calc.exp(-((q - 0.1) * (q - 0.1)) / 0.01)
      pts.push(P(x, calc.max(ya + 30, y)))
    }
    draw.line(..pts, stroke: (paint: rgb("#222222"), thickness: 1.6pt))
  }
  // 下三角：散点
  let corrs = ((1, 0, 0.627), (0, 2, 0.751), (1, 2, 0.358))
  let sc = ((1, 0), (2, 0), (2, 1))
  for (k, (cc, rr)) in sc.enumerate() {
    let xa = x0 + cc * s
    let ya = y0 + rr * s
    for m in range(95) {
      let u = 0.5 + 0.22 * calc.sin(m * 0.71) * calc.sin(m * 0.17)
      let v = 0.5 + 0.32 * (u - 0.5) + 0.14 * calc.cos(m * 0.53) * calc.sin(m * 0.29)
      draw.circle(P(xa + 55 + 200 * calc.max(0.05, calc.min(0.95, u)), ya + 240 - 190 * calc.max(0.05, calc.min(0.95, v))),
        radius: 3.6pt, fill: black, stroke: none)
    }
    if k == 0 { t(P, xa + 110, ya + 130, [Corr:], size: 9pt, anchor: "center"); t(P, xa + 110, ya + 160, "0.627***", size: 9pt, anchor: "center") }
    if k == 1 { t(P, xa + 110, ya + 130, [Corr:], size: 9pt, anchor: "center"); t(P, xa + 110, ya + 160, "0.751***", size: 9pt, anchor: "center") }
    if k == 2 { t(P, xa + 110, ya + 130, [Corr:], size: 9pt, anchor: "center"); t(P, xa + 110, ya + 160, "0.358*", size: 9pt, anchor: "center") }
  }
  // 上三角：相关系数文字
  for (cc, rr, val) in ((1, 0, "0.627***"), (2, 0, "0.358*"), (2, 1, "0.751***")) {
    let xa = x0 + cc * s
    let ya = y0 + rr * s
    t(P, xa + 150, ya + 140, [Corr:], size: 10pt, anchor: "center")
    t(P, xa + 150, ya + 170, val, size: 10pt, anchor: "center")
  }
})
