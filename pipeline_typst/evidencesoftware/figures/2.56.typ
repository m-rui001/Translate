// 图 2.56 —— 确定所需变更与设计与实现的时间分布（双对数直方图）
// 原图：figures/2.56.png（748×731）
// 说明：横轴为所需时间（小时，对数刻度），纵轴为频数（1—100，对数刻度）；
// 红色=确定所需变更，青色=设计与实现。
#import "hug13_kit.typ": *

#fig(748, 731, wcm: 10.5, (u, P) => {
  let redc = rgb("#ff2020")
  let cyanc = rgb("#00ffff")
  let Y(v) = 632 - 292 * calc.log(v, base: 10)
  // 横轴刻度表（对数分布）
  let xt = ((0.1, 150), (0.2, 225), (0.5, 345), (1, 425), (2, 515), (4, 605))
  let X(v) = {
    // 分段线性映射
    if v <= 0.1 { 150 }
    else if v <= 0.2 { 150 + (v - 0.1) / 0.1 * 75 }
    else if v <= 0.5 { 225 + (v - 0.2) / 0.3 * 120 }
    else if v <= 1 { 345 + (v - 0.5) / 0.5 * 80 }
    else if v <= 2 { 425 + (v - 1) / 1 * 90 }
    else { 515 + (v - 2) / 2 * 90 }
  }
  // 坐标轴
  line(u, ((138, 25), (138, 645)), color: ink, w: 1.5pt)
  line(u, ((138, 645), (735, 645)), color: ink, w: 1.5pt)
  for (v, x) in xt {
    line(u, ((x, 645), (x, 653)), color: ink, w: 1.3pt)
    txt(u, x, 676, str(v), size: 8.5pt)
  }
  for v in (1, 2, 5, 10, 20, 50, 100) {
    let yy = Y(v)
    line(u, ((138, yy), (147, yy)), color: ink, w: 1.3pt)
    txt(u, 125, yy, str(v), size: 8.5pt, anchor: "east")
  }
  // 柱（x 位置，红高，青高）
  let bars = (
    (0.1, 150, 180), (0.2, 90, 85), (0.3, 24, 20), (0.4, 2.2, 13),
    (0.5, 40, 15), (0.6, 5.2, 7.5), (0.7, 2.0, 2.0), (0.8, 9.5, 2.0),
    (0.9, 3.0, 2.0), (1.0, 11, 10), (1.05, 1.0, 2.0), (1.2, 1.0, 1.0),
    (1.3, 1.0, 1.0), (1.5, 1.0, 4.0), (1.6, 1.0, 1.0), (2.0, 2.0, 32),
    (3.0, 1.0, 1.0), (4.0, 4.0, 1.0), (4.2, 1.0, 1.0), (4.8, 1.0, 1.0),
  )
  for b in bars {
    let x = X(b.at(0))
    let xr = if x < 300 { x + 7 } else { x + 12 }
    // 红柱在左，青柱在右
    rect(u, x - 3, Y(b.at(1)), x, 645, fill: redc, color: redc, w: 0pt)
    rect(u, xr - 3, Y(b.at(2)), xr, 645, fill: cyanc, color: cyanc, w: 0pt)
  }
  // 图例
  swatch(u, 310, 45, 26, fill: redc, color: ink, w: 1.6pt)
  txt(u, 390, 66, [确定所需变更], size: 9.75pt, anchor: "west")
  swatch(u, 310, 80, 26, fill: cyanc, color: ink, w: 1.6pt)
  txt(u, 390, 101, [设计与实现], size: 9.75pt, anchor: "west")
  txt(u, 420, 715, [所需时间（小时）], size: 9.75pt)
  txt(u, 60, 400, [频数], size: 11pt, rot: -90deg)
})
