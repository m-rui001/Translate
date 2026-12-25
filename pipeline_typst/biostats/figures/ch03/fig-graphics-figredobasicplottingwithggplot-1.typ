// 图 3.6 —— 用 ggplot2 重新绘制的 ELISA 浓度-密度图（原图 560×480，ggplot 风格）
// 灰色面板 + 黑色实心点；x conc（0–12），y 密度（0.0–2.0）。
#import "/figures/_vec_common.typ": *
#let W = 560
#let H = 480
#let u = 8 / W
#let groups = (
  (0.05, (0.02, 0.035, 0.05, 0.06, 0.08, 0.10)),
  (0.25, (0.11, 0.12, 0.135, 0.15, 0.17)),
  (0.50, (0.27, 0.29, 0.31, 0.33, 0.36)),
  (1.00, (0.38, 0.41, 0.43, 0.45, 0.48)),
  (2.00, (0.59, 0.62, 0.66, 0.69, 0.73)),
  (3.00, (0.97, 1.00, 1.03, 1.06, 1.09)),
  (6.25, (1.32, 1.37, 1.41, 1.45, 1.50)),
  (12.5, (1.65, 1.72, 1.78, 1.85, 1.95)),
)
#fig(W, H, u, P => {
  let px0 = 52
  let px1 = 535
  let py0 = 18
  let py1 = 420
  let x(v) = 68 + v * 37.0 // conc 0..12.5
  let y(v) = 400 - v * 185.0
  gpanel(P, px0, py0, px1, py1, xg: (x(0), x(4), x(8), x(12)), yg: (y(0.0), y(0.5), y(1.0), y(1.5), y(2.0)))
  for (conc, ys) in groups {
    for yy in ys {
      cr(P, x(conc), y(yy), 4.6 * u, fill: black)
    }
  }
  for (v, lab) in ((0, "0"), (4, "4"), (8, "8"), (12, "12")) {
    t(P, x(v), py1 + 18, lab, size: 9pt, anchor: "center")
  }
  for i in range(5) {
    let v = i * 0.5
    t(P, px0 - 8, y(v), if i == 0 { "0.0" } else { str(v) }, size: 9pt, anchor: "end")
  }
  t(P, 295, 458, "conc", size: 11pt, anchor: "center")
  t(P, 22, 220, "密度", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
