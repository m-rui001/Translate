// 图 2.7 —— simulstat 的模拟直方图（原图 640×560，base R 风格）
// 淡紫白色柱（#DEDEF2）+ 黑色描边；红线为观测值 S1=70.1，两条虚线为 0.95 / 0.99 分位数。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 560
#let u = 8 / W
#let lav = rgb("#DEDEF2")

// 分箱中心 8..66 的频数（步长 1，按原图高度近似量取）
#let h = (1, 2, 4, 7, 12, 18, 27, 38, 52, 65, 74, 80, 83, 85, 84, 88, 90, 100, 86, 76, 74, 67, 60, 58, 53, 43, 39, 31, 29, 25, 23, 17, 19, 16, 16, 14, 13, 15, 10, 8, 7, 9, 6, 5, 8, 5, 5, 4, 3, 4, 3, 2, 2, 1, 2, 1, 1, 1, 1, 1)

#fig(W, H, u, P => {
  let x0 = 131 // y 轴
  let y0 = 386.5 // y=0 基线
  let sy = 2.435 // 每频数单位像素
  // 映射：x 0..70.1 对应 131..529
  let xp(v) = 131 + v * (398 / 70.1)
  seg(P, x0, y0, 529, y0, sw: 0.9pt)
  seg(P, x0, y0, x0, 143, sw: 0.9pt)
  // 每 1 单位的窄柱
  for k in range(h.len()) {
    let v = 8 + k
    let xa = xp(v) - 2.9
    let xb = xp(v) + 2.9
    box(P, xa, y0 - h.at(k) * sy, xb, y0, fill: lav, paint: black, sw: 0.55pt)
  }
  // y 轴刻度：0,20,40,60,80,100（只标 0,20,60,100，与原图一致）
  for (v, lab) in ((0, "0"), (20, "20"), (40, ""), (60, "60"), (80, ""), (100, "100")) {
    seg(P, x0, y0 - v * sy, x0 - 9, y0 - v * sy, sw: 0.8pt)
    if lab != "" { t(P, x0 - 14, y0 - v * sy, lab, size: 9pt, anchor: "center", rot: 90deg) }
  }
  // x 轴刻度 0,20,40,60
  for v in (0, 20, 40, 60) {
    bx-tick(P, xp(v), y0, str(v), size: 9pt, tick: 9)
  }
  // 三条竖直参考线：绿虚线（0.95 分位≈44.7）、蓝虚线（0.99 分位≈51.9）、红实线（观测 70.1）
  seg(P, xp(44.7), 145, xp(44.7), y0, paint: rgb("#1E9E4A"), sw: 1.5pt, dash: (4pt, 3pt))
  seg(P, xp(51.9), 145, xp(51.9), y0, paint: rgb("#2B4CC4"), sw: 1.5pt, dash: (4pt, 3pt))
  seg(P, 529, 145, 529, y0, paint: rgb("#E02020"), sw: 1.6pt)
  t(P, 340, 530, "simulstat", size: 10pt, anchor: "center")
  t(P, 48, 260, "频数", size: 10pt, anchor: "center", rot: 90deg)
  t(P, 340, 40, "直方图 of simulstat", size: 11pt, anchor: "center")
}, size: 8pt)
