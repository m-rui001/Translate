// 图 4.x —— 差分值的拉普拉斯分布示意（原图 480×384，R base 风格）
// 白底，无网格；x=diffs（0–10），y=密度（0–0.10）；绿色竖线表示若干离散差分取值。
#import "/figures/_vec_common.typ": *
#let W = 480
#let H = 384
#let u = 8 / W

#fig(W, H, u, P => {
  let px0 = 72
  let px1 = 430
  let py0 = 28
  let py1 = 330
  let x(v) = px0 + v / 10.5 * (px1 - px0)
  let y(v) = py1 - v / 0.105 * (py1 - py0)
  // 坐标轴
  seg(P, px0, py1, px1, py1, paint: black, sw: 1pt)
  seg(P, px0, py1, px0, py0, paint: black, sw: 1pt)
  // 绿色竖线（若干差分位置）
  for v in (0.0, 1.15, 5.0, 5.35, 5.8, 6.05, 6.7, 7.0) {
    seg(P, x(v), y(0), x(v), y(0.088), paint: rgb("#2E8B2E"), sw: 1.8pt)
  }
  for v in (0, 5, 10) { t(P, x(v), py1 + 16, str(v), size: 9.5pt, anchor: "center") }
  for v in (0.000, 0.025, 0.050, 0.075, 0.100) {
    t(P, px0 - 8, y(v), if v == 0 { "0.000" } else if v == 0.025 { "0.025" } else if v == 0.05 { "0.050" } else if v == 0.075 { "0.075" } else { "0.100" }, size: 8.5pt, anchor: "end")
  }
  t(P, 250, 366, "diffs", size: 11pt, anchor: "center")
}, size: 8pt)
