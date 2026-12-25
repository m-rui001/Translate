// 图 3.4(a) —— ELISA 密度测量值的直方图（原图 480×480，base R 风格）
// 浅灰柱 + 黑色描边；x 轴 DNase$密度，y 轴 频数。
#import "/figures/_vec_common.typ": *
#let W = 480
#let H = 480
#let u = 7.5 / W
#let greyfill = rgb("#D9D9D9")

// 分箱（宽度 0.1，起点 0.05）的频数
#let h = (17, 18, 20, 13, 10, 6, 9, 15, 10, 7, 3, 11, 13, 6, 4, 3, 12, 3, 1, 1)

#fig(W, H, u, P => {
  let bx0 = 130
  let y0 = 317
  let by0 = 130
  let sy = 8.7 // 每频数像素（20 → 174）
  let sx = 26.0 // 每 0.1 宽度像素
  // 左/下轴
  seg(P, bx0, y0, 420, y0, sw: 0.9pt)
  seg(P, bx0, y0, bx0, 120, sw: 0.9pt)
  // 柱
  for k in range(h.len()) {
    let xa = 145 + k * sx
    box(P, xa, y0 - h.at(k) * sy, xa + sx, y0, fill: greyfill, paint: black, sw: 0.8pt)
  }
  // y 轴刻度 0,10,20（竖排）
  for (v, lab) in ((0, "0"), (10, "10"), (20, "20")) {
    seg(P, bx0, y0 - v * sy, bx0 - 8, y0 - v * sy, sw: 0.8pt)
    t(P, bx0 - 13, y0 - v * sy, lab, size: 10pt, anchor: "center", rot: 90deg)
  }
  // x 轴刻度 0.0,0.5,1.0,1.5,2.0
  for (v, lab) in ((0.0, "0.0"), (0.5, "0.5"), (1.0, "1.0"), (1.5, "1.5"), (2.0, "2.0")) {
    let xx = 145 + (v - 0.05) / 0.1 * sx
    seg(P, xx, y0, xx, y0 + 8, sw: 0.8pt)
    t(P, xx, y0 + 20, lab, size: 10pt, anchor: "center")
  }
  t(P, 300, 455, "DNase$密度", size: 11pt, anchor: "center")
  t(P, 45, 230, "频数", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
