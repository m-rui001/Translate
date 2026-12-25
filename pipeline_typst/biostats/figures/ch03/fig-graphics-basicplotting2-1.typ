// 图 3.3 —— 同一 ELISA 数据：更清晰的轴标签与带误差棒的蓝色实心方块（原图 640×720，base R 风格）
// 蓝色方块为各浓度均值，蓝色竖线为均值标准误。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 720
#let u = 8.5 / W
#let blue = rgb("#1F2DB5")

// (浓度, 均值, 标准误)
#let stats = (
  (0.05, 0.06, 0.025), (0.25, 0.13, 0.022), (0.50, 0.31, 0.032), (1.00, 0.43, 0.033),
  (2.00, 0.66, 0.045), (3.00, 1.03, 0.040), (6.25, 1.40, 0.062), (12.5, 1.78, 0.105),
)

#fig(W, H, u, P => {
  let bx0 = 130
  let bx1 = 573
  let by0 = 130
  let by1 = 557
  let x(v) = 145 + v * 35.0
  let y(v) = 545 - v * 205.0
  bpanel(P, bx0, by0, bx1, by1, sw: 1.2pt)
  for (conc, mean, se) in stats {
    let xx = x(conc)
    let yy = y(mean)
    let y1 = y(mean - se)
    let y2 = y(mean + se)
    seg(P, xx, y1, xx, y2, paint: blue, sw: 2pt)
    seg(P, xx - 5, y1, xx + 5, y1, paint: blue, sw: 2pt)
    seg(P, xx - 5, y2, xx + 5, y2, paint: blue, sw: 2pt)
    box(P, xx - 6, yy - 6, xx + 6, yy + 6, fill: blue, paint: blue, sw: 0.6pt)
  }
  for v in (0, 2, 4, 6, 8, 10, 12) {
    seg(P, x(v), by1, x(v), by1 + 9, sw: 0.9pt)
    t(P, x(v), by1 + 20, str(v), size: 10pt, anchor: "center")
  }
  for i in range(5) {
    let v = i * 0.5
    seg(P, bx0, y(v), bx0 - 9, y(v), sw: 0.9pt)
    t(P, bx0 - 14, y(v), if i == 0 { "0.0" } else { str(v) }, size: 10pt, anchor: "center", rot: 90deg)
  }
  t(P, 360, 690, "DNase concentration (ng/ml)", size: 11pt, anchor: "center")
  t(P, 42, 330, "Optical 密度", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
