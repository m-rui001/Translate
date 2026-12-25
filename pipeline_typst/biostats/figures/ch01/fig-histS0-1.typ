// 图 1.10 —— 原假设下统计量 S0 的模拟抽样分布直方图（原图 640×720，base R 风格）
// 淡紫色（lavender）柱 + 黑色描边；x 轴 S0（0–15），y 轴 频数（0–300）。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 720
#let u = 8.5 / W
#let lav = rgb("#E6E6FA")

// 25 个分箱的频数（按原图量取，bin 宽约 0.8）
#let h = (144, 308, 166, 109, 46, 96, 23, 41, 7, 14, 2.5, 3.5, 1.8, 1.2, 1.0, 0.7, 0.8, 0.6, 0.5, 0.3, 0.2, 0.1, 0.05, 0.02, 0.01)

#fig(W, H, u, P => {
  let x0 = 131 // y 轴
  let y0 = 540 // y=0 基线
  let ymax = 300
  let sy = (y0 - 148) / ymax
  let xstart = 148 // 第一个柱左缘
  let dx = 21.1 // 每箱像素宽
  // 坐标轴
  seg(P, x0, y0, 600, y0, sw: 0.9pt)
  seg(P, x0, y0, x0, 140, sw: 0.9pt)
  // 柱
  for k in range(h.len()) {
    let xa = xstart + dx * k
    let top = y0 - h.at(k) * sy
    box(P, xa, top, xa + dx, y0, fill: lav, paint: black, sw: 0.8pt)
  }
  // y 轴刻度：每 50 一格，标签仅显示 0,50,100,200,300（与原图一致）
  for i in range(7) {
    let v = i * 50
    let lab = if v == 50 or v == 100 or v == 200 or v == 300 or v == 0 { str(v) } else { "" }
    seg(P, x0, y0 - v * sy, x0 - 9, y0 - v * sy, sw: 0.8pt)
    if lab != "" { t(P, x0 - 13, y0 - v * sy, lab, size: 9pt, anchor: "center", rot: 90deg) }
  }
  // x 轴刻度：0,5,10,15
  for v in (0, 5, 10, 15) {
    let xp = xstart + dx * (v + 0.45)
    bx-tick(P, xp, y0, str(v), size: 9pt, tick: 9)
  }
  // 轴标题
  t(P, 360, 690, "S0", size: 10pt, anchor: "center")
  t(P, 62, 340, "频数", size: 10pt, anchor: "center", rot: 90deg)
}, size: 8pt)
